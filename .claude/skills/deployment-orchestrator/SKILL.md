---
name: deployment-orchestrator
description: "Orchestrate deployment of Docusaurus educational sites to GitHub Pages with optional FastAPI backend deployment, including CI/CD pipeline setup, environment configuration, pre-deployment validation, and troubleshooting. Use when: (1) Deploying Docusaurus site to GitHub Pages, (2) Setting up GitHub Actions for auto-deploy on push, (3) Configuring environment variables and secrets for production, (4) Deploying FastAPI backend to serverless platforms, (5) Troubleshooting deployment failures or build errors, (6) Configuring custom domains for educational platforms."
---

# Deployment Orchestrator

## Overview

Orchestrate complete deployment workflows for educational platforms, from local development to production on GitHub Pages and serverless backends. Handles CI/CD automation, environment configuration, and deployment validation.

## Deployment Decision Tree

```
START: Ready to deploy?
│
├─ What are you deploying?
│  ├─ Docusaurus frontend only → GitHub Pages workflow
│  ├─ Frontend + FastAPI backend → GitHub Pages + Vercel/Railway
│  └─ Backend only → Serverless deployment
│
├─ Is this first deployment or update?
│  ├─ First deployment → Full setup (repo, secrets, CI/CD)
│  ├─ Update → Push to main (CI/CD auto-deploys)
│  └─ Hotfix → Manual deploy + rollback plan
│
├─ Environment ready?
│  ├─ .env configured → Proceed
│  ├─ Secrets missing → Configure environment first
│  └─ Build failing → Troubleshooting section
│
└─ Proceed to appropriate workflow below
```

## Quick Start: Deploy Docusaurus to GitHub Pages

**Prerequisites**:
- GitHub repository with Docusaurus project
- Committed code on `main` or `master` branch
- GitHub Pages enabled in repo settings

**5-Minute Deployment**:

```bash
# 1. Test build locally
cd frontend
npm run build
npm run serve  # Verify build works

# 2. Configure docusaurus.config.js
# Ensure these fields are set:
# - url: "https://your-username.github.io"
# - baseUrl: "/repo-name/"  (or "/" for user/org page)
# - organizationName: "your-username"
# - projectName: "repo-name"
# - deploymentBranch: "gh-pages"  (default)

# 3. Deploy
npm run deploy  # Uses docusaurus deploy command

# 4. Enable GitHub Pages
# Go to repo → Settings → Pages
# Source: Deploy from branch
# Branch: gh-pages / (root)
# Save

# 5. Wait 1-2 minutes, visit:
# https://your-username.github.io/repo-name/
```

**Result**: Site live in <2 minutes

---

## GitHub Pages Deployment (Docusaurus Frontend)

### Manual Deployment (Quick, One-Time)

**When to use**: Testing deployment, first-time setup, or manual publish

```bash
# From frontend directory
npm run build
npm run deploy
```

**What happens**:
1. Builds static site (`npm run build`)
2. Pushes build output to `gh-pages` branch
3. GitHub Pages serves from `gh-pages` branch

**Common Issues**:
- `CNAME` file error: Set `CNAME: false` in docusaurus.config.js
- 404 on deploy: Check `baseUrl` matches repo name
- Blank page: Check `url` and `organizationName` in config

---

### Automated Deployment (CI/CD with GitHub Actions)

**When to use**: Production workflow (auto-deploy on push to main)

**Setup (One-Time)**:

1. **Create GitHub Actions workflow**

**File**: `.github/workflows/deploy.yml`

```yaml
name: Deploy to GitHub Pages

on:
  push:
    branches: [main]
  workflow_dispatch:

permissions:
  contents: write

jobs:
  deploy:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
        with:
          fetch-depth: 0

      - uses: actions/setup-node@v4
        with:
          node-version: 20
          cache: npm
          cache-dependency-path: frontend/package-lock.json

      - name: Install dependencies
        run: |
          cd frontend
          npm ci

      - name: Build website
        run: |
          cd frontend
          npm run build

      - name: Deploy to GitHub Pages
        uses: peaceiris/actions-gh-pages@v3
        with:
          github_token: ${{ secrets.GITHUB_TOKEN }}
          publish_dir: ./frontend/build
          user_name: github-actions[bot]
          user_email: github-actions[bot]@users.noreply.github.com
```

2. **Commit and push workflow**

```bash
git add .github/workflows/deploy.yml
git commit -m "Add GitHub Actions deployment workflow"
git push origin main
```

3. **Verify deployment**
   - Go to repo → Actions tab
   - Watch workflow run (1-3 minutes)
   - Check deployment success
   - Visit site URL

**Result**: Every push to `main` triggers auto-deployment

---

### Environment Configuration for Production

**File**: `frontend/.env.production`

```bash
# ChatKit API endpoint
REACT_APP_CHATKIT_API_URL=https://your-backend.vercel.app/chatkit

# Better-Auth OAuth (if using)
REACT_APP_AUTH_URL=https://your-backend.vercel.app/auth
REACT_APP_GOOGLE_CLIENT_ID=your-google-client-id
REACT_APP_GITHUB_CLIENT_ID=your-github-client-id

# Qdrant (public endpoint - API key in backend only)
REACT_APP_QDRANT_URL=https://your-cluster.qdrant.io:6333

# Feature flags
REACT_APP_ENABLE_AUTH=true
REACT_APP_ENABLE_CHATKIT=true
```

**Security Note**:
- Frontend .env values are **public** (embedded in JavaScript)
- Never put API keys or secrets in frontend .env
- Backend secrets go in platform environment variables (Vercel/Railway)

---

## Backend Deployment (Optional: FastAPI to Vercel)

**When to use**: Deploying RAG backend, ChatKit server, or API endpoints

### Vercel Deployment (Recommended for FastAPI)

**Prerequisites**:
- Vercel account (free tier)
- `vercel` CLI installed: `npm install -g vercel`

**Setup**:

1. **Create `vercel.json` in backend directory**

```json
{
  "version": 2,
  "builds": [
    {
      "src": "main.py",
      "use": "@vercel/python"
    }
  ],
  "routes": [
    {
      "src": "/(.*)",
      "dest": "main.py"
    }
  ],
  "env": {
    "PYTHON_VERSION": "3.11"
  }
}
```

2. **Add `requirements.txt`** (if not exists)

```txt
fastapi>=0.104.0
uvicorn[standard]>=0.24.0
qdrant-client>=1.7.0
openai>=1.0.0
chatkit>=1.0.0
pydantic>=2.0.0
python-dotenv>=1.0.0
```

3. **Deploy**

```bash
cd backend
vercel --prod
```

4. **Configure environment variables**

```bash
# Add secrets to Vercel
vercel env add OPENAI_API_KEY
vercel env add QDRANT_URL
vercel env add QDRANT_API_KEY
vercel env add NEON_DATABASE_URL
vercel env add JWT_SECRET
```

5. **Verify deployment**
   - Visit: `https://your-backend.vercel.app/docs` (FastAPI auto-docs)
   - Test endpoint: `curl https://your-backend.vercel.app/health`

**Result**: Backend live at `https://your-project.vercel.app`

---

### Alternative: Railway Deployment

**When to use**: Need PostgreSQL database included, prefer Railway's free tier

```bash
# Install Railway CLI
npm install -g @railway/cli

# Login
railway login

# Initialize project
cd backend
railway init

# Add environment variables
railway variables set OPENAI_API_KEY=sk-...
railway variables set QDRANT_URL=https://...

# Deploy
railway up
```

**Advantages**:
- Built-in PostgreSQL (can replace Neon)
- Automatic HTTPS
- Free tier: 500 hours/month

---

## Pre-Deployment Checklist

**Before deploying to production**, verify:

### Frontend (Docusaurus)
- [ ] `npm run build` succeeds locally
- [ ] No console errors in browser when running `npm run serve`
- [ ] All images load correctly (check paths)
- [ ] All internal links work (no 404s)
- [ ] ChatKit widget appears and connects (if enabled)
- [ ] Better-Auth login works (if enabled)
- [ ] Mobile responsive (test on phone or dev tools)
- [ ] `docusaurus.config.js` has correct `url` and `baseUrl`
- [ ] `.env.production` configured with production URLs

### Backend (FastAPI)
- [ ] `python main.py` runs locally without errors
- [ ] `/docs` endpoint shows API documentation
- [ ] Qdrant connection works (test search query)
- [ ] Neon Postgres connection works (test query)
- [ ] ChatKit endpoint responds (`/chatkit`)
- [ ] CORS configured for frontend domain
- [ ] All environment variables set in platform (Vercel/Railway)
- [ ] No hardcoded secrets in code

### General
- [ ] All commits pushed to GitHub
- [ ] GitHub Actions workflow exists (if using CI/CD)
- [ ] `.gitignore` excludes `.env`, `node_modules/`, `__pycache__/`
- [ ] README.md includes deployment instructions

---

## Troubleshooting Common Issues

### Issue: GitHub Pages Shows 404

**Cause**: Incorrect `baseUrl` in `docusaurus.config.js`

**Fix**:
```javascript
// For repo page (e.g., username.github.io/repo-name)
baseUrl: '/repo-name/',

// For user/org page (e.g., username.github.io)
baseUrl: '/',
```

**Verify**: Clear cache, hard reload (`Cmd+Shift+R` or `Ctrl+F5`)

---

### Issue: GitHub Actions Deployment Fails

**Error**: "Permission denied" or "GITHUB_TOKEN does not have permission"

**Fix**: Enable workflow permissions
1. Go to repo → Settings → Actions → General
2. Scroll to "Workflow permissions"
3. Select "Read and write permissions"
4. Check "Allow GitHub Actions to create and approve pull requests"
5. Save

**Re-run workflow**: Actions tab → Re-run jobs

---

### Issue: ChatKit Widget Not Connecting

**Error**: "Failed to fetch" or CORS error in browser console

**Fix**:
1. **Check backend URL** in `frontend/.env.production`:
   ```bash
   REACT_APP_CHATKIT_API_URL=https://your-backend.vercel.app/chatkit
   ```
2. **Add CORS middleware** in `backend/main.py`:
   ```python
   from fastapi.middleware.cors import CORSMiddleware

   app.add_middleware(
       CORSMiddleware,
       allow_origins=["https://your-username.github.io"],  # Your frontend URL
       allow_credentials=True,
       allow_methods=["*"],
       allow_headers=["*"],
   )
   ```
3. **Redeploy backend**: `vercel --prod`
4. **Clear browser cache** and test

---

### Issue: Build Fails with "Module not found"

**Cause**: Missing dependency or incorrect import path

**Fix**:
1. **Check `package.json`** has all dependencies
2. **Install missing package**: `npm install <package-name>`
3. **Verify import paths** use aliases correctly:
   ```typescript
   // Correct (Docusaurus alias)
   import Widget from '@site/src/components/Widget';

   // Incorrect
   import Widget from '../../../components/Widget';
   ```
4. **Clear node_modules**: `rm -rf node_modules package-lock.json && npm install`

---

### Issue: Environment Variables Not Working in Production

**Cause**: Forgot to prefix with `REACT_APP_` or not set in platform

**Fix (Frontend)**:
- All env vars MUST start with `REACT_APP_` in Docusaurus
- Rebuild after changing `.env.production`: `npm run build`

**Fix (Backend)**:
- Set in Vercel: `vercel env add VARIABLE_NAME`
- Set in Railway: `railway variables set VARIABLE_NAME=value`
- Redeploy after adding variables

---

## Custom Domain Configuration (Optional)

**When to use**: Want custom domain instead of `username.github.io`

**Steps**:

1. **Buy domain** (e.g., from Namecheap, Google Domains)

2. **Add DNS records**:
   - Type: `A`
   - Name: `@`
   - Value: GitHub Pages IPs:
     ```
     185.199.108.153
     185.199.109.153
     185.199.110.153
     185.199.111.153
     ```
   - Type: `CNAME`
   - Name: `www`
   - Value: `your-username.github.io`

3. **Configure in GitHub**:
   - Repo → Settings → Pages
   - Custom domain: `yourdomain.com`
   - Save

4. **Update Docusaurus config**:
   ```javascript
   url: 'https://yourdomain.com',
   baseUrl: '/',
   cname: 'yourdomain.com',
   ```

5. **Redeploy**: `npm run deploy`

**Wait**: DNS propagation (5 minutes - 24 hours)

---

## Deployment Workflow Summary

**Standard workflow** (after initial setup):

1. **Develop locally**:
   ```bash
   npm start  # Live preview
   ```

2. **Test build**:
   ```bash
   npm run build
   npm run serve
   ```

3. **Commit and push**:
   ```bash
   git add .
   git commit -m "Add new lesson on ROS 2 navigation"
   git push origin main
   ```

4. **Auto-deploy** (if CI/CD enabled):
   - GitHub Actions builds and deploys automatically
   - Monitor: Actions tab
   - Live in 2-3 minutes

5. **Manual deploy** (if no CI/CD):
   ```bash
   npm run deploy
   ```

6. **Verify**:
   - Visit production URL
   - Test new features
   - Check browser console for errors

---

## Principles

1. **Test Locally First**: Always run `npm run build` before deploying
2. **Environment Separation**: Use `.env.development` and `.env.production`
3. **Automate Everything**: CI/CD eliminates human error
4. **Monitor Deployments**: Check GitHub Actions logs for failures
5. **Rollback Plan**: Keep previous deployment accessible (GitHub Pages history)
6. **Security**: Never commit secrets; use platform environment variables
7. **Documentation**: Keep deployment instructions in README.md

## Knowledge References

- `knowledge/technical-standards/frontmatter-schema.md` - Ensure metadata is correct before deploying
- `.specify/memory/constitution.md` - Project principles for deployment standards
