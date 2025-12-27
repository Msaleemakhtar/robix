---
name: better-auth-setup
description: "Configure Better-Auth OAuth authentication for educational platforms with user profiling (hardware tier, proficiency level), PKCE flow, session management, and integration with Docusaurus and FastAPI. Use when: (1) Adding user authentication to Docusaurus or educational site, (2) Setting up OAuth with Google/GitHub/email providers, (3) Collecting user profile data for personalization, (4) Implementing secure session management with PKCE, (5) Integrating auth with FastAPI backend for API protection."
---

# Better-Auth Setup

## Overview

Configure Better-Auth for educational platforms with user profiling to enable hardware-tier and proficiency-level personalization.

**Result**: Users sign in → Select hardware tier + proficiency level → Profile stored → ChatKit and RAG use profile for personalized responses.

## Quick Setup (5 Steps)

### Step 1: Install Better-Auth

```bash
# Frontend (Docusaurus)
npm install better-auth

# Backend (FastAPI) - for session verification
pip install pyjwt cryptography
```

### Step 2: Configure Auth Client

**File**: `frontend/src/lib/auth.ts`

```typescript
import { createAuthClient } from 'better-auth/client';

export const authClient = createAuthClient({
  baseURL: process.env.REACT_APP_AUTH_URL || 'http://localhost:8000/auth',

  // OAuth providers
  socialProviders: {
    google: {
      clientId: process.env.REACT_APP_GOOGLE_CLIENT_ID,
      redirectUri: `${window.location.origin}/auth/callback/google`,
    },
    github: {
      clientId: process.env.REACT_APP_GITHUB_CLIENT_ID,
      redirectUri: `${window.location.origin}/auth/callback/github`,
    },
  },

  // PKCE flow for security
  pkce: true,
});
```

### Step 3: Add User Profile Form

**File**: `frontend/src/components/UserProfileSetup.tsx`

```typescript
import React, { useState } from 'react';
import { authClient } from '@site/src/lib/auth';

export default function UserProfileSetup() {
  const [hardwareTier, setHardwareTier] = useState(1);
  const [proficiencyLevel, setProficiencyLevel] = useState('A1');

  const saveProfile = async () => {
    // Save to Better-Auth user metadata
    await authClient.updateUser({
      metadata: {
        hardwareTier,
        proficiencyLevel,
        setupComplete: true,
      },
    });

    // Also save to localStorage for ChatKit widget
    localStorage.setItem('userProfile', JSON.stringify({
      hardwareTier,
      proficiencyLevel,
    }));

    // Redirect to content
    window.location.href = '/docs';
  };

  return (
    <div className="profile-setup">
      <h2>Tell us about yourself</h2>

      <label>
        What hardware do you have access to?
        <select value={hardwareTier} onChange={(e) => setHardwareTier(Number(e.target.value))}>
          <option value={1}>Tier 1: Laptop only (cloud simulation)</option>
          <option value={2}>Tier 2: Laptop + RTX GPU (local simulation)</option>
          <option value={3}>Tier 3: Jetson edge device</option>
          <option value={4}>Tier 4: Physical robot (TurtleBot, Unitree, etc.)</option>
        </select>
      </label>

      <label>
        What's your robotics experience level?
        <select value={proficiencyLevel} onChange={(e) => setProficiencyLevel(e.target.value)}>
          <option value="A1">A1: Absolute beginner (never used ROS)</option>
          <option value="A2">A2: Beginner (basic programming)</option>
          <option value="B1">B1: Intermediate (completed some ROS projects)</option>
          <option value="B2">B2: Upper intermediate (built production systems)</option>
          <option value="C1">C1: Advanced (professional robotics engineer)</option>
          <option value="C2">C2: Expert (contributes to ROS, research)</option>
        </select>
      </label>

      <button onClick={saveProfile}>Start Learning</button>
    </div>
  );
}
```

### Step 4: Protected Routes (Optional)

**File**: `frontend/src/components/ProtectedRoute.tsx`

```typescript
import React, { useEffect, useState } from 'react';
import { authClient } from '@site/src/lib/auth';
import { Navigate } from '@docusaurus/router';

export default function ProtectedRoute({ children }) {
  const [user, setUser] = useState(null);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    authClient.getSession().then((session) => {
      setUser(session?.user || null);
      setLoading(false);
    });
  }, []);

  if (loading) return <div>Loading...</div>;
  if (!user) return <Navigate to="/login" />;

  // Check if profile setup complete
  if (!user.metadata?.setupComplete) {
    return <Navigate to="/setup-profile" />;
  }

  return <>{children}</>;
}
```

### Step 5: Backend Session Verification (FastAPI)

**File**: `backend/auth.py`

```python
from fastapi import Header, HTTPException
import jwt
from typing import Optional

# Better-Auth uses JWT tokens
JWT_SECRET = "your-secret-key"  # Must match Better-Auth config

def verify_session(authorization: Optional[str] = Header(None)) -> dict:
    """Verify Better-Auth session token."""
    if not authorization:
        raise HTTPException(status_code=401, detail="Not authenticated")

    try:
        token = authorization.replace("Bearer ", "")
        payload = jwt.decode(token, JWT_SECRET, algorithms=["HS256"])
        return payload
    except jwt.ExpiredSignatureError:
        raise HTTPException(status_code=401, detail="Session expired")
    except jwt.InvalidTokenError:
        raise HTTPException(status_code=401, detail="Invalid token")

# Use in protected endpoints
from fastapi import Depends

@app.get("/api/user/profile")
async def get_profile(session: dict = Depends(verify_session)):
    user_id = session["sub"]
    # Fetch user profile from database
    return {"userId": user_id, "hardwareTier": 1, "proficiency": "A1"}
```

## Configuration Patterns

### Pattern 1: OAuth Provider Setup

**Google OAuth**:
1. Go to https://console.cloud.google.com/apis/credentials
2. Create OAuth 2.0 Client ID
3. Add redirect URI: `http://localhost:3000/auth/callback/google`
4. Copy Client ID to `.env`

**GitHub OAuth**:
1. Go to https://github.com/settings/developers
2. Create OAuth App
3. Add redirect URI: `http://localhost:3000/auth/callback/github`
4. Copy Client ID to `.env`

### Pattern 2: Email/Password (Alternative to OAuth)

```typescript
// Sign up
await authClient.signUp({
  email: 'student@example.com',
  password: 'SecurePassword123!',
  metadata: { hardwareTier: 1, proficiencyLevel: 'A1' },
});

// Sign in
await authClient.signIn({
  email: 'student@example.com',
  password: 'SecurePassword123!',
});
```

### Pattern 3: Profile Update After Auth

```typescript
// After successful OAuth login
const onLoginSuccess = async () => {
  const session = await authClient.getSession();

  if (!session.user.metadata?.setupComplete) {
    // Redirect to profile setup
    window.location.href = '/setup-profile';
  } else {
    // Load profile to localStorage for ChatKit
    localStorage.setItem('userProfile', JSON.stringify({
      hardwareTier: session.user.metadata.hardwareTier,
      proficiencyLevel: session.user.metadata.proficiencyLevel,
    }));
  }
};
```

## Integration with ChatKit

**ChatKit widget** reads profile from localStorage (set by Better-Auth):

```typescript
// In ChatKitWidget component
useEffect(() => {
  const profile = localStorage.getItem('userProfile');
  if (profile) {
    const { hardwareTier, proficiencyLevel } = JSON.parse(profile);
    setUserContext({ hardwareTier, proficiencyLevel });
  }
}, []);
```

## Database Schema (Neon Postgres)

Better-Auth manages users table automatically. For custom fields, extend:

```sql
-- Better-Auth creates users table
-- Add custom profile table
CREATE TABLE user_profiles (
  user_id UUID PRIMARY KEY REFERENCES users(id),
  hardware_tier INTEGER NOT NULL DEFAULT 1 CHECK (hardware_tier BETWEEN 1 AND 4),
  proficiency_level VARCHAR(2) NOT NULL DEFAULT 'A1',
  software_background TEXT[],  -- e.g., ['Python', 'C++']
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW()
);

-- Index for lookups
CREATE INDEX idx_user_profiles_user_id ON user_profiles(user_id);
```

## Security Principles

1. **PKCE Flow**: Always enable PKCE for OAuth (prevents authorization code interception)
2. **Minimal Permissions**: Only request necessary OAuth scopes (email, profile)
3. **Secure Tokens**: Use httpOnly cookies for session tokens (Better-Auth default)
4. **Profile Extensibility**: Store custom fields in metadata, not in OAuth provider
5. **Fallback Defaults**: Default to Tier 1 + A1 if profile incomplete
6. **Session Expiry**: Configure reasonable session timeout (7-30 days)

## Environment Variables

**Frontend `.env`**:
```bash
REACT_APP_AUTH_URL=http://localhost:8000/auth
REACT_APP_GOOGLE_CLIENT_ID=your-google-client-id
REACT_APP_GITHUB_CLIENT_ID=your-github-client-id
```

**Backend `.env`**:
```bash
JWT_SECRET=your-random-secret-key-min-32-chars
GOOGLE_CLIENT_SECRET=your-google-client-secret
GITHUB_CLIENT_SECRET=your-github-client-secret
DATABASE_URL=postgresql://user:pass@host/db
```

## Common Issues

**Issue**: OAuth redirect fails
**Fix**: Ensure redirect URI matches exactly in OAuth provider settings (including http vs https, port)

**Issue**: Session not persisting
**Fix**: Check that cookies are enabled, domain matches (localhost vs 127.0.0.1)

**Issue**: Profile not loading in ChatKit
**Fix**: Verify localStorage key matches (`userProfile`) and JSON format is correct

## Example Usage

**User journey**:
1. User clicks "Sign in with Google"
2. Better-Auth handles OAuth flow
3. After successful login, redirect to `/setup-profile`
4. User selects: Tier 2 (RTX GPU), Proficiency B1
5. Profile saved to Better-Auth metadata + localStorage
6. User starts learning → ChatKit reads profile → RAG filters by Tier 2 → Personalized answers

**Result**: Hardware-aware, proficiency-adapted learning experience.
