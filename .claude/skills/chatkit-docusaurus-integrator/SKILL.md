---
name: chatkit-docusaurus-integrator
description: "Integrate OpenAI ChatKit React widget into Docusaurus educational sites with full-stack setup including FastAPI backend, RAG search integration, user context injection, page metadata awareness, streaming responses, and source citations. Use when: (1) Adding AI chatbot to Docusaurus documentation or educational site, (2) Integrating ChatKit with RAG search backend, (3) Setting up context-aware question answering with user profiling, (4) Implementing streaming chat responses from FastAPI, (5) Building educational AI assistant with hardware-tier or proficiency-level filtering."
---

# ChatKit Docusaurus Integrator

## Overview

Integrate OpenAI ChatKit React widget into Docusaurus sites with FastAPI backend and RAG search for context-aware, personalized educational assistance.

**Result**: Students ask questions via chat widget → Backend searches relevant lessons (filtered by hardware tier) → AI answers with source citations.

## Integration Architecture

```
FRONTEND (Docusaurus + React)
├─ ChatKitWidget component
├─ User context (hardware_tier, proficiency_level)
├─ Page metadata (current lesson URL, title)
└─ POST /api/chatkit

BACKEND (FastAPI)
├─ ChatKit server endpoint (/chatkit)
├─ RAG search tool (query Qdrant)
├─ Context injection (user + page + history)
└─ Streaming response

DATA LAYER
├─ Qdrant (lesson embeddings)
└─ Neon Postgres (user profiles, chat history via ChatKit)
```

## Step 1: Install Dependencies

### Frontend (Docusaurus)

```bash
cd frontend
npm install @openai/chatkit-react
```

### Backend (FastAPI)

```bash
cd backend
pip install chatkit openai qdrant-client fastapi uvicorn
```

## Step 2: Create ChatKit Widget Component

**File**: `frontend/src/components/ChatKitWidget/index.tsx`

```typescript
import React, { useEffect, useState } from 'react';
import { ChatKit } from '@openai/chatkit-react';
import '@openai/chatkit-react/styles.css';

export default function ChatKitWidget() {
  const [userContext, setUserContext] = useState({
    hardwareTier: 1,          // Default to Tier 1 (laptop)
    proficiencyLevel: 'A1',   // Default to beginner
    currentPage: '',
    lessonTitle: '',
  });

  useEffect(() => {
    // Extract current page metadata
    const pageTitle = document.title;
    const pageUrl = window.location.pathname;

    setUserContext(prev => ({
      ...prev,
      currentPage: pageUrl,
      lessonTitle: pageTitle,
    }));

    // Load user profile from localStorage (set by Better-Auth)
    const profile = localStorage.getItem('userProfile');
    if (profile) {
      const { hardwareTier, proficiencyLevel } = JSON.parse(profile);
      setUserContext(prev => ({
        ...prev,
        hardwareTier,
        proficiencyLevel,
      }));
    }
  }, []);

  return (
    <ChatKit
      apiUrl={process.env.REACT_APP_CHATKIT_API_URL || 'http://localhost:8000/chatkit'}

      // Inject user context into every request
      customFetch={async (url, options) => {
        const headers = {
          ...options.headers,
          'X-User-Hardware-Tier': userContext.hardwareTier.toString(),
          'X-User-Proficiency': userContext.proficiencyLevel,
          'X-Current-Page': userContext.currentPage,
          'X-Lesson-Title': userContext.lessonTitle,
        };

        return fetch(url, { ...options, headers });
      }}

      // Chat configuration
      placeholder="Ask a question about this lesson..."
      welcomeMessage="Hi! I'm your AI learning assistant. Ask me anything about Physical AI and robotics!"

      // Styling
      style={{
        position: 'fixed',
        bottom: '20px',
        right: '20px',
        width: '400px',
        height: '600px',
        zIndex: 1000,
      }}
    />
  );
}
```

**Integration**: Add to Docusaurus theme

**File**: `frontend/src/theme/Root.tsx`

```typescript
import React from 'react';
import ChatKitWidget from '@site/src/components/ChatKitWidget';

export default function Root({ children }) {
  return (
    <>
      {children}
      <ChatKitWidget />
    </>
  );
}
```

## Step 3: Set Up FastAPI ChatKit Server

**File**: `backend/chatkit_server.py`

```python
from chatkit import ChatKitServer, Tool
from openai import OpenAI
from qdrant_client import QdrantClient
from fastapi import FastAPI, Request, Header
from fastapi.responses import StreamingResponse
from typing import Optional

# Initialize clients
openai_client = OpenAI(api_key="your-api-key")
qdrant_client = QdrantClient(url="...", api_key="...")

app = FastAPI()

# Define RAG search tool
def search_robolearn_content(query: str, context: dict) -> dict:
    """
    Search educational content with hardware-tier filtering.

    Args:
        query: Student's question
        context: User context (hardware_tier, proficiency_level, current_page)

    Returns:
        Search results with citations
    """
    # Embed query
    embedding = openai_client.embeddings.create(
        model="text-embedding-3-small",
        input=query
    ).data[0].embedding

    # Search Qdrant with hardware-tier filter
    results = qdrant_client.search(
        collection_name="physical-ai-robotics",
        query_vector=embedding,
        query_filter={
            "must": [
                {"key": "book_id", "match": {"value": "physical-ai-robotics"}},
                {"key": "hardware_tier", "range": {"lte": context["hardware_tier"]}},
            ]
        },
        limit=5,
    )

    # Format results with citations
    chunks = []
    for result in results:
        chunks.append({
            "text": result.payload["text"],
            "lesson_title": result.payload["lesson_title"],
            "lesson_url": result.payload["lesson_url"],
            "score": result.score,
        })

    return {
        "results": chunks,
        "count": len(chunks),
    }

# Create ChatKit server with RAG tool
chatkit = ChatKitServer(
    openai_client=openai_client,
    tools=[
        Tool(
            name="search_robolearn_content",
            description="Search Physical AI and robotics educational content. Use when the student asks questions about ROS 2, robotics concepts, simulation, or any technical topic covered in the curriculum.",
            function=search_robolearn_content,
        )
    ],
    system_prompt="""You are an expert AI teaching assistant for Physical AI and Humanoid Robotics education.

Your role:
- Answer student questions about ROS 2, robotics, simulation, and Physical AI
- Use the search_robolearn_content tool to find relevant lesson content
- Always cite sources with lesson URLs when using search results
- Adapt explanations to student's proficiency level (provided in context)
- Consider student's hardware tier when recommending tools or approaches

Response format:
1. Direct answer to the question
2. Code examples if relevant (use proper syntax highlighting)
3. Citations: [Lesson Title](lesson_url)
4. Next steps or related concepts to explore

Keep responses concise (2-3 paragraphs) unless student asks for detailed explanation."""
)

@app.post("/chatkit")
async def chatkit_endpoint(
    request: Request,
    x_user_hardware_tier: Optional[int] = Header(default=1),
    x_user_proficiency: Optional[str] = Header(default="A1"),
    x_current_page: Optional[str] = Header(default=""),
    x_lesson_title: Optional[str] = Header(default=""),
):
    """
    ChatKit server endpoint with context injection.
    """
    # Extract user context from headers
    user_context = {
        "hardware_tier": x_user_hardware_tier,
        "proficiency_level": x_user_proficiency,
        "current_page": x_current_page,
        "lesson_title": x_lesson_title,
    }

    # Add context to ChatKit request
    body = await request.json()

    # Inject page context into system prompt
    if x_current_page and x_lesson_title:
        context_message = f"\n\nCurrent context: Student is viewing '{x_lesson_title}' at {x_current_page}. Student has hardware tier {x_user_hardware_tier} (1=Laptop, 2=RTX GPU, 3=Jetson, 4=Robot). Proficiency level: {x_user_proficiency}."
        body["messages"].insert(0, {
            "role": "system",
            "content": context_message
        })

    # Pass context to tool functions
    body["tool_context"] = user_context

    # Stream response
    response = chatkit.handle_request(body)

    return StreamingResponse(
        response,
        media_type="text/event-stream",
    )

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)
```

## Step 4: Configure RAG Search Tool

The `search_robolearn_content` tool (defined above) implements:

### Hardware-Tier Filtering

```python
query_filter={
    "must": [
        {"key": "book_id", "match": {"value": "physical-ai-robotics"}},
        {"key": "hardware_tier", "range": {"lte": context["hardware_tier"]}},
        # User with Tier 2 sees Tier 1 and 2 content only
    ]
}
```

### Citation Building

```python
# Format results with lesson URLs for citations
chunks.append({
    "text": result.payload["text"],
    "lesson_title": result.payload["lesson_title"],
    "lesson_url": result.payload["lesson_url"],  # e.g., "/docs/module-01/chapter-01/02-publishers"
    "score": result.score,
})
```

### Agent Usage Prompt

```python
Tool(
    name="search_robolearn_content",
    description="Search Physical AI and robotics educational content. Use when the student asks questions about ROS 2, robotics concepts, simulation, or any technical topic covered in the curriculum.",
    function=search_robolearn_content,
)
```

**When agent receives**: "What is a ROS 2 publisher?"
**Agent decides**: "This is about ROS 2 → Use search_robolearn_content tool"
**Tool returns**: Relevant lesson chunks with URLs
**Agent responds**: Answer with citations

## Step 5: Add Context Injection

### Frontend: User Profile

**File**: `frontend/src/components/UserProfileForm.tsx` (if using Better-Auth)

```typescript
export function saveUserProfile(hardwareTier: number, proficiencyLevel: string) {
  localStorage.setItem('userProfile', JSON.stringify({
    hardwareTier,
    proficiencyLevel,
  }));
}
```

### Backend: Extract Headers

```python
@app.post("/chatkit")
async def chatkit_endpoint(
    x_user_hardware_tier: Optional[int] = Header(default=1),
    x_user_proficiency: Optional[str] = Header(default="A1"),
    x_current_page: Optional[str] = Header(default=""),
):
    # Headers automatically parsed by FastAPI
    user_context = {
        "hardware_tier": x_user_hardware_tier,
        "proficiency_level": x_user_proficiency,
        "current_page": x_current_page,
    }
```

### Context Usage in Tool

```python
def search_robolearn_content(query: str, context: dict) -> dict:
    # Use context for filtering
    hardware_tier = context.get("hardware_tier", 1)

    results = qdrant_client.search(
        query_filter={
            "must": [
                {"key": "hardware_tier", "range": {"lte": hardware_tier}},
            ]
        },
        # ...
    )
```

## Step 6: Environment Configuration

### Frontend `.env`

```bash
REACT_APP_CHATKIT_API_URL=https://your-backend.com/chatkit
```

### Backend `.env`

```bash
OPENAI_API_KEY=sk-...
QDRANT_URL=https://your-cluster.qdrant.io:6333
QDRANT_API_KEY=...
NEON_DATABASE_URL=postgresql://...
```

## Common Integration Patterns

### Pattern 1: Citation Formatting

**In agent's response**:
```
ROS 2 uses a publish-subscribe pattern where publishers send messages to topics
and subscribers receive them.

Sources:
- [Understanding ROS 2 Publishers](/docs/ros2/chapter-01/02-publishers)
- [Topic Communication Patterns](/docs/ros2/chapter-01/03-topics)
```

**Implementation**:
```python
# In system prompt
"""
When using search results, always cite sources:
- [Lesson Title](lesson_url)
"""
```

### Pattern 2: Proficiency-Adaptive Responses

**Beginner (A1)**: Simple explanation + code example
**Intermediate (B1)**: Explanation + code + architecture
**Advanced (C1)**: Detailed theory + performance considerations

**Implementation**:
```python
# In context injection
context_message = f"Student proficiency level: {proficiency_level}. Adjust explanation complexity accordingly."
```

### Pattern 3: Page-Aware Context

**Scenario**: Student is on "Lesson 2.1: ROS 2 Publishers" and asks "How does this work?"

**Context injection**:
```python
context_message = f"Student is currently viewing '{lesson_title}' at {current_page}. 'This' likely refers to content on this page."
```

**Agent can**:
- Search for lesson 2.1 specifically
- Answer about publishers (page topic)
- Reference previous/next lessons

## Principles

1. **Context Injection**: Always pass user profile + page metadata to backend
2. **Hardware-Tier Filtering**: RAG search must filter by `hardware_tier <= user_tier`
3. **Citation Transparency**: Always include lesson URLs in search results for source attribution
4. **Streaming Responses**: Use ChatKit's streaming for real-time UX
5. **Tool-Based Architecture**: Use ChatKit tools, not raw GPT calls (agent decides when to search)
6. **Proficiency Awareness**: System prompt should instruct agent to adapt to student level
7. **Error Handling**: Gracefully handle missing user context (default to Tier 1, A1)

## Deployment Checklist

**Frontend**:
- [ ] ChatKitWidget component created
- [ ] Root.tsx integration complete
- [ ] Environment variable set (REACT_APP_CHATKIT_API_URL)
- [ ] User context injection working (headers sent)

**Backend**:
- [ ] ChatKit server endpoint running (/chatkit)
- [ ] RAG search tool configured
- [ ] Qdrant connection working
- [ ] OpenAI API key set
- [ ] Headers extraction working
- [ ] Streaming responses working

**Integration**:
- [ ] Frontend can reach backend endpoint (CORS configured)
- [ ] User context flows: Frontend → Backend → RAG tool
- [ ] Citations appear in responses with working URLs
- [ ] Hardware-tier filtering verified (Tier 1 user doesn't see Tier 3 content)

## Troubleshooting

**Issue**: Widget doesn't appear
**Fix**: Check that Root.tsx is being used by Docusaurus (create `src/theme/Root.tsx`)

**Issue**: CORS errors
**Fix**: Add CORS middleware to FastAPI:
```python
from fastapi.middleware.cors import CORSMiddleware

app.add_middleware(
    CORSMiddleware,
    allow_origins=["http://localhost:3000"],  # Docusaurus dev server
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)
```

**Issue**: Headers not received in backend
**Fix**: Ensure header names match (case-insensitive, use hyphens not underscores in HTTP)

**Issue**: Agent doesn't use search tool
**Fix**: Improve tool description to clearly indicate when to use it

## Example Usage

**Student asks**: "How do I create a ROS 2 publisher for my laptop?"

**Flow**:
1. Frontend sends:
   - Message: "How do I create a ROS 2 publisher for my laptop?"
   - Headers: `X-User-Hardware-Tier: 1`, `X-Current-Page: /docs/ros2/chapter-01/01-intro`

2. Backend receives, injects context:
   - System message: "Student is on intro page, has Tier 1 hardware, proficiency A1"

3. Agent decides:
   - "Question about ROS 2 publishers → Use search_robolearn_content"

4. Tool searches Qdrant:
   - Filter: `hardware_tier <= 1` (only Tier 1 compatible lessons)
   - Returns: "Creating ROS 2 Publishers" lesson chunks

5. Agent responds:
   - "Here's how to create a ROS 2 publisher on your laptop..."
   - [Code example]
   - "Since you have Tier 1 hardware, use MockROS or cloud Gazebo Classic."
   - Sources: [Creating ROS 2 Publishers](/docs/ros2/chapter-01/02-publishers)

**Result**: Personalized, hardware-aware answer with source citation.
