# Week 2: Rapid Development Execution Plan
## Physical AI & Humanoid Robotics Textbook Hackathon

**Timeline**: 7 days (Days 8-14)
**Goal**: Build complete hackathon project using Week 1 intelligence
**Deadline**: Sunday 6:00 PM

---

## Overview: From Intelligence to Implementation

**Week 1 (Complete)**: Built intelligence assets (7 skills, 4 agents, 7 knowledge artifacts)
**Week 2 (This Plan)**: Use intelligence to build hackathon project in 40-50 hours vs 100 hours manual

---

## Day 8 (Monday): Foundation Setup
**Duration**: 5-6 hours
**Goal**: Initialize project structure, configure environment, create specifications

### ✅ Phase 1: Environment Setup (1 hour)

**Step 1.1**: Verify Prerequisites
```bash
# Check installed software
node --version  # Should be 20+
python --version  # Should be 3.11+
git --version

# Verify API keys ready (don't set yet, just verify you have them)
# - OpenAI API Key
# - Qdrant Cloud URL + API Key
# - Neon Postgres URL
# - Google OAuth Client ID + Secret (optional for bonus)
# - GitHub OAuth Client ID + Secret (optional for bonus)
```

**Step 1.2**: Create Project Directories
```bash
cd /home/salim/Desktop/ai-book

# Create main directories
mkdir -p frontend
mkdir -p backend
mkdir -p scripts
mkdir -p specs
```

**Step 1.3**: Initialize Git Repository Properly
```bash
# Add all Week 1 intelligence
git add .claude/
git add knowledge/
git add .gitignore
git add WEEK-2-EXECUTION-PLAN.md

# Commit Week 1 work
git commit -m "Week 1: Intelligence Creation Complete

- 7 skills created (lesson-generator, rag-pipeline-configurator, etc.)
- 4 autonomous agents (content-implementer, rag-ingestion-agent, etc.)
- 7 knowledge artifacts (hardware tiers, pedagogy, vocabulary)
- Project structure organized
- Ready for Week 2 implementation"

# Create Week 2 branch (optional but recommended)
git checkout -b week-2-implementation
```

---

### ✅ Phase 2: Docusaurus Frontend Setup (1.5 hours)

**Step 2.1**: Initialize Docusaurus Project
```bash
cd frontend

# Create Docusaurus site
npx create-docusaurus@latest . classic --typescript

# Answer prompts:
# - Template: classic
# - TypeScript: Yes
```

**Step 2.2**: Install Required Dependencies
```bash
# Core dependencies
npm install @openai/chatkit-react
npm install @better-auth/react  # If doing auth bonus

# Development dependencies
npm install --save-dev tailwindcss postcss autoprefixer

# Initialize Tailwind (optional)
npx tailwindcss init -p
```

**Step 2.3**: Configure Docusaurus
```javascript
// docusaurus.config.js
const config = {
  title: 'Physical AI & Humanoid Robotics Textbook',
  tagline: 'AI-Native Learning Platform for Physical AI',
  url: 'https://YOUR-USERNAME.github.io',  // Update this
  baseUrl: '/ai-book/',  // Update to your repo name
  organizationName: 'YOUR-USERNAME',  // Update this
  projectName: 'ai-book',  // Update to your repo name

  themeConfig: {
    navbar: {
      title: 'Physical AI Textbook',
      items: [
        {
          type: 'doc',
          docId: 'intro',
          position: 'left',
          label: 'Lessons',
        },
      ],
    },
    colorMode: {
      defaultMode: 'dark',
      respectPrefersColorScheme: true,
    },
  },
};
```

**Step 2.4**: Test Docusaurus
```bash
# Start dev server
npm start

# Should open http://localhost:3000
# Verify default site loads
```

**Checkpoint**: ✓ Docusaurus running locally

---

### ✅ Phase 3: FastAPI Backend Setup (1.5 hours)

**Step 3.1**: Initialize Backend Structure
```bash
cd ../backend

# Create directory structure
mkdir -p api
mkdir -p rag/ingestion
mkdir -p chatkit_server
mkdir -p models
mkdir -p core
mkdir -p db

# Create __init__.py files
touch api/__init__.py
touch rag/__init__.py
touch rag/ingestion/__init__.py
touch chatkit_server/__init__.py
touch models/__init__.py
touch core/__init__.py
touch db/__init__.py
```

**Step 3.2**: Create Requirements File
```bash
cat > requirements.txt << 'EOF'
# Web Framework
fastapi>=0.104.0
uvicorn[standard]>=0.24.0

# AI/ML
openai>=1.0.0
chatkit>=1.4.0

# Vector Database
qdrant-client>=1.7.0

# Database
sqlalchemy>=2.0.44
asyncpg>=0.31.0
psycopg2-binary>=2.9.9

# Authentication (optional)
better-auth>=1.4.0

# Utilities
python-dotenv>=1.0.0
pydantic>=2.0.0
python-frontmatter>=1.1.0
tiktoken>=0.5.0

# Development
pytest>=7.4.0
black>=23.0.0
ruff>=0.1.0
EOF
```

**Step 3.3**: Create Python Virtual Environment
```bash
# Create venv
python -m venv venv

# Activate venv
source venv/bin/activate

# Install dependencies
pip install -r requirements.txt
```

**Step 3.4**: Create Main FastAPI App
```python
# main.py
from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
import os
from dotenv import load_dotenv

load_dotenv()

app = FastAPI(
    title="Physical AI Textbook API",
    description="RAG-powered educational chatbot backend",
    version="1.0.0"
)

# CORS configuration
app.add_middleware(
    CORSMiddleware,
    allow_origins=[
        "http://localhost:3000",  # Docusaurus dev
        "https://YOUR-USERNAME.github.io"  # Update for production
    ],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

@app.get("/")
async def root():
    return {"message": "Physical AI Textbook API", "status": "running"}

@app.get("/health")
async def health():
    return {"status": "healthy"}

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)
```

**Step 3.5**: Create Environment Template
```bash
# .env.example
cat > .env.example << 'EOF'
# OpenAI
OPENAI_API_KEY=sk-...

# Qdrant Cloud
QDRANT_URL=https://your-cluster.qdrant.io:6333
QDRANT_API_KEY=...

# Neon Postgres
NEON_DATABASE_URL=postgresql://...

# OAuth (Optional)
GOOGLE_CLIENT_ID=...
GOOGLE_CLIENT_SECRET=...
GITHUB_CLIENT_ID=...
GITHUB_CLIENT_SECRET=...

# JWT (Optional)
JWT_SECRET=...

# Frontend URL
FRONTEND_URL=http://localhost:3000
EOF

# Copy to actual .env and fill in
cp .env.example .env
# STOP HERE: Fill in your actual API keys in .env
```

**Step 3.6**: Test Backend
```bash
# Start server
python main.py

# In another terminal, test
curl http://localhost:8000/health
# Should return: {"status": "healthy"}
```

**Checkpoint**: ✓ FastAPI running on port 8000

---

### ✅ Phase 4: Specifications Writing (1-1.5 hours)

**Use Skill**: `spec-writer-physical-ai`

**Step 4.1**: Create Feature Specifications
```bash
cd ../specs

# Create spec directories
mkdir -p textbook
mkdir -p rag-pipeline
mkdir -p chatkit-bot
mkdir -p personalization  # If doing bonus
```

**Step 4.2**: Write Textbook Specification
```markdown
# specs/textbook/spec.md

## Feature: Physical AI & Robotics Textbook

### What
A comprehensive 13-week Docusaurus-based textbook covering Physical AI and Humanoid Robotics, structured by modules/chapters/lessons with frontmatter metadata.

### Why
Provide accessible, AI-native education for students learning Physical AI, with content adapted to different hardware tiers (1-4) and proficiency levels (A1-C2).

### Success Criteria
- ✓ 13 modules covering curriculum (ROS2, simulation, humanoid robotics, VLAs, edge AI)
- ✓ 2-3 lessons per module minimum (26-39 lessons total)
- ✓ All lessons have complete frontmatter (title, hardware_tier, proficiency_level, etc.)
- ✓ L1/L2 sections in every lesson (L3 optional for beginner lessons)
- ✓ Code examples in L2 sections
- ✓ 2-4 exercises per lesson with acceptance criteria
- ✓ Deployed to GitHub Pages

### Hardware Constraints
- Tier 1 lessons: Runnable on laptop only (cloud simulation)
- Tier 2 lessons: Require GPU for local simulation
- Tier 3 lessons: Require Jetson Nano/Orin
- Tier 4 lessons: Require humanoid robot hardware

### Dependencies
- Docusaurus 3.x
- MDX for lesson content
- Frontmatter schema from knowledge/technical-standards/

### Out of Scope
- Interactive code execution (Pyodide) - optional enhancement
- Video content - text and code only
- Downloadable datasets - link to external sources
```

**Step 4.3**: Write RAG Pipeline Specification
```markdown
# specs/rag-pipeline/spec.md

## Feature: RAG Ingestion Pipeline

### What
Automated pipeline to ingest Docusaurus lesson markdown files into Qdrant vector database with semantic chunking, embeddings, and metadata extraction.

### Why
Enable AI chatbot to search and cite lesson content accurately when answering student questions.

### Success Criteria
- ✓ Discovers all .md files in frontend/docs/
- ✓ Parses frontmatter and extracts metadata
- ✓ Chunks lessons by ## headers (~400 tokens)
- ✓ Generates embeddings (OpenAI text-embedding-3-small)
- ✓ Uploads to Qdrant with full metadata (book_id, module, chapter, hardware_tier, etc.)
- ✓ Search returns relevant results with citations
- ✓ Hardware-tier filtering works correctly

### Dependencies
- Qdrant Cloud collection created
- OpenAI API key
- python-frontmatter, tiktoken libraries
- Lessons created in frontend/docs/

### Out of Scope
- Incremental updates (hash-based change detection) - optional optimization
- Image/diagram embeddings - text only
- Multi-language support - English only for MVP
```

**Step 4.4**: Write ChatKit Specification
```markdown
# specs/chatkit-bot/spec.md

## Feature: AI Teaching Assistant Chatbot

### What
ChatKit-powered chatbot widget integrated into Docusaurus, with FastAPI backend server, RAG search tool, and context-aware responses.

### Why
Provide students with instant answers to questions about course content, with citations to relevant lessons.

### Success Criteria
- ✓ ChatKit widget visible on all Docusaurus pages
- ✓ Widget matches site theme (colors, fonts)
- ✓ Backend /chatkit endpoint handles requests
- ✓ RAG search tool queries Qdrant successfully
- ✓ Responses cite lesson URLs correctly
- ✓ Streaming responses work
- ✓ Page context injected (current lesson)
- ✓ User context injected (if authenticated)

### Dependencies
- ChatKit installed (@openai/chatkit-react)
- RAG pipeline functional
- FastAPI backend running
- OpenAI API key

### Out of Scope
- Voice input/output - text only
- File upload support - questions only
- Conversation persistence - session-based only
```

**Checkpoint**: ✓ 3-4 spec.md files created

---

### ✅ Phase 5: Day 8 Wrap-Up (30 min)

**Step 5.1**: Commit Day 8 Progress
```bash
git add .
git commit -m "Day 8: Project Foundation Setup

- Frontend: Docusaurus initialized and running
- Backend: FastAPI initialized and running
- Specs: Created specifications for textbook, RAG, chatbot
- Environment: .env.example template created
- Dependencies: All packages installed"
```

**Step 5.2**: Day 8 Summary Checklist
- [ ] Node.js and Python verified
- [ ] Docusaurus running on localhost:3000
- [ ] FastAPI running on localhost:8000
- [ ] .env file created with API keys
- [ ] 3-4 spec.md files written
- [ ] Git commit created

**End of Day 8** - Ready for content creation!

---

## Day 9-10 (Tue-Wed): Content Creation
**Duration**: 15 hours (spread over 2 days)
**Goal**: Generate 13 weeks of lesson content using content-implementer agent

### ✅ Phase 6: Curriculum Structure Design (1.5 hours)

**Step 6.1**: Define 13-Week Curriculum Outline
```markdown
# specs/textbook/curriculum-outline.md

## Module 1: Introduction to Physical AI (Week 1)
- Chapter 1: What is Physical AI?
  - Lesson 1: Physical AI Overview (Tier 1, A1)
  - Lesson 2: AI in Robotics History (Tier 1, A1)
  - Lesson 3: Hardware Tiers Explained (Tier 1, A1)

## Module 2: ROS 2 Fundamentals (Week 2)
- Chapter 1: ROS 2 Basics
  - Lesson 1: ROS 2 Architecture (Tier 1, B1)
  - Lesson 2: Nodes and Topics (Tier 1, B1)
  - Lesson 3: Publishers and Subscribers (Tier 1, B1)
- Chapter 2: ROS 2 Communication
  - Lesson 1: Services (Tier 1, B1)
  - Lesson 2: Actions (Tier 1, B1)

## Module 3: Robot Simulation (Week 3)
- Chapter 1: Gazebo Simulation
  - Lesson 1: Gazebo Introduction (Tier 2, B1)
  - Lesson 2: Creating Robot Models (Tier 2, B1)
  - Lesson 3: Simulating Sensors (Tier 2, B2)

## Module 4: Navigation & Mapping (Week 4)
- Chapter 1: SLAM
  - Lesson 1: SLAM Concepts (Tier 2, B2)
  - Lesson 2: Navigation Stack (Tier 2, B2)

## Module 5: Computer Vision for Robotics (Week 5)
- Chapter 1: Vision Basics
  - Lesson 1: Camera Sensors (Tier 2, B2)
  - Lesson 2: Object Detection (Tier 2, B2)

## Module 6: Humanoid Robotics (Week 6)
- Chapter 1: Humanoid Basics
  - Lesson 1: Bipedal Walking (Tier 4, C1)
  - Lesson 2: Inverse Kinematics (Tier 3, B2)

## Module 7: Conversational AI (Week 7)
- Chapter 1: LLMs for Robotics
  - Lesson 1: GPT Integration (Tier 1, B2)
  - Lesson 2: Voice Interfaces (Tier 3, B2)

## Module 8: Vision-Language-Action Models (Week 8)
- Chapter 1: VLA Fundamentals
  - Lesson 1: VLA Overview (Tier 1, C1)
  - Lesson 2: Training VLAs (Tier 2, C1)

## Module 9: Edge AI Deployment (Week 9)
- Chapter 1: Jetson Development
  - Lesson 1: Jetson Setup (Tier 3, B2)
  - Lesson 2: Optimizing for Edge (Tier 3, C1)

## Module 10: Real-World Applications (Week 10)
- Chapter 1: Case Studies
  - Lesson 1: Service Robots (Tier 2, B2)
  - Lesson 2: Industrial Robots (Tier 3, C1)

## Module 11: Safety & Ethics (Week 11)
- Chapter 1: Robot Safety
  - Lesson 1: Safety Standards (Tier 1, B1)
  - Lesson 2: Ethical Considerations (Tier 1, B1)

## Module 12: Advanced Topics (Week 12)
- Chapter 1: Reinforcement Learning
  - Lesson 1: RL Basics (Tier 2, C1)
  - Lesson 2: Sim-to-Real Transfer (Tier 3, C1)

## Module 13: Final Projects (Week 13)
- Chapter 1: Capstone Projects
  - Lesson 1: Project Ideas (Tier 1-4, B2)
  - Lesson 2: Implementation Guide (Tier 1-4, C1)

**Total**: 13 modules, ~30-35 lessons
```

**Step 6.2**: Create Lesson Template
```markdown
# frontend/docs/_lesson-template.md

---
title: "Lesson Title Here"
module: 1
chapter: 1
lesson: 1
hardware_tier: 1
proficiency_level: "B1"
estimated_time: "45 min"
learning_objectives:
  - "Understand [concept]"
  - "Implement [skill]"
  - "Apply [knowledge] to [scenario]"
prerequisites:
  - "Previous lesson or prerequisite knowledge"
keywords:
  - "ros2"
  - "keyword"
---

# Lesson Title

## L1: Intuition (Why This Matters)

[Real-world analogy or use case]
[Why this concept is important]
[Preview of what student will build]

## L2: Implementation (How To Do It)

### Step 1: [First Step]

[Explanation]

**Minimal Example**:
```python
# 10-20 lines of code
# Single concept demonstration
```

### Step 2: [Second Step]

[Explanation]

**Practical Example**:
```python
# 30-50 lines of code
# Real-world use case
```

### Common Errors & Debugging

- **Error**: [Description]
  - **Solution**: [How to fix]

## L3: Theory (How It Works) [Optional for A1/B1]

[Algorithm explanation]
[Architecture details]
[Performance considerations]

## Exercises

### Exercise 1: [Title] (Easy)
**Task**: [What to do]

**Acceptance Criteria**:
- [ ] Criterion 1
- [ ] Criterion 2

### Exercise 2: [Title] (Medium)
**Task**: [What to do]

**Acceptance Criteria**:
- [ ] Criterion 1
- [ ] Criterion 2

## Further Reading

- [Official ROS 2 Documentation](https://docs.ros.org/en/humble/)
- [Related Tutorial](https://...)
```

**Checkpoint**: ✓ Curriculum outline defined, template created

---

### ✅ Phase 7: Invoke Content-Implementer Agent (12-13 hours)

**Use Agent**: `content-implementer`

**Step 7.1**: Generate Module 1 Lessons (Priority: High)
```bash
# Invoke agent for each lesson
# Example prompt:

"Content Implementer Agent: Create a lesson on 'What is Physical AI?' for Module 1, Chapter 1, Lesson 1.

Requirements:
- Target: Complete beginners (A1)
- Hardware Tier: 1 (laptop only)
- Learning objectives: Understand what Physical AI is, identify examples, recognize applications
- Must include: L1 (real-world examples), L2 (no code for overview lesson), exercises

Use knowledge/physical-ai/vocabulary.md for terminology."
```

**Expected Output**: 3 lessons for Module 1

**Step 7.2**: Generate Module 2 Lessons (Priority: High)
```bash
"Content Implementer Agent: Create a lesson on 'ROS 2 Publishers and Subscribers' for Module 2, Chapter 1, Lesson 3.

Requirements:
- Target: Intermediate programmers (B1)
- Hardware Tier: 1 (cloud simulation)
- Learning objectives: Create a publisher, create a subscriber, understand pub/sub pattern
- Must include: L1 (radio broadcasting analogy), L2 (minimal + practical examples), L3 (message queue architecture), 3 exercises

Use knowledge/physical-ai/ros2-concepts.md and vocabulary.md."
```

**Expected Output**: 5 lessons for Module 2

**Step 7.3**: Generate Modules 3-13 Lessons (Priority: Medium)
```bash
# Repeat for each module
# Focus on breadth over depth (2-3 lessons per module acceptable)

# Use agent to batch-generate with curriculum outline
"Content Implementer Agent: Generate all lessons for Module 3 (Robot Simulation) following the curriculum outline.

Curriculum:
- Lesson 1: Gazebo Introduction (Tier 2, B1)
- Lesson 2: Creating Robot Models (Tier 2, B1)
- Lesson 3: Simulating Sensors (Tier 2, B2)

Use the lesson template and ensure consistent frontmatter schema."
```

**Expected Output**: 22-27 lessons for Modules 3-13

**Step 7.4**: Quality Check Sample Lessons
```bash
# Check 3-5 random lessons
# Verify:
# - Frontmatter complete
# - L1 and L2 sections present
# - Code examples valid
# - Exercises have acceptance criteria
# - Hardware tier matches content
```

**Checkpoint**: ✓ 30-35 lessons created in frontend/docs/

---

### ✅ Phase 8: Content Organization (1 hour)

**Step 8.1**: Organize Lessons into Directory Structure
```bash
cd frontend/docs

# Create module directories
mkdir -p module-01/chapter-01
mkdir -p module-02/chapter-01
mkdir -p module-02/chapter-02
# ... etc for all modules

# Move lessons to correct locations
# mv lesson-file.md module-XX/chapter-XX/lesson-XX.md
```

**Step 8.2**: Create Module Index Files
```markdown
# frontend/docs/module-01/index.md

---
sidebar_position: 1
---

# Module 1: Introduction to Physical AI

Welcome to the first module! This module introduces Physical AI concepts and the hardware tiers framework.

## Chapters

### Chapter 1: What is Physical AI?
- [Lesson 1: Physical AI Overview](./chapter-01/lesson-01.md)
- [Lesson 2: AI in Robotics History](./chapter-01/lesson-02.md)
- [Lesson 3: Hardware Tiers Explained](./chapter-01/lesson-03.md)

## Learning Objectives

By the end of this module, you will:
- Understand what Physical AI means
- Identify real-world applications
- Know your hardware tier
```

**Step 8.3**: Configure Docusaurus Sidebar
```javascript
// sidebars.js
module.exports = {
  tutorialSidebar: [
    'intro',
    {
      type: 'category',
      label: 'Module 1: Introduction to Physical AI',
      items: [
        {
          type: 'category',
          label: 'Chapter 1: What is Physical AI?',
          items: [
            'module-01/chapter-01/lesson-01',
            'module-01/chapter-01/lesson-02',
            'module-01/chapter-01/lesson-03',
          ],
        },
      ],
    },
    {
      type: 'category',
      label: 'Module 2: ROS 2 Fundamentals',
      items: [
        // ... chapters and lessons
      ],
    },
    // ... remaining modules
  ],
};
```

**Step 8.4**: Test Content Locally
```bash
# Start Docusaurus
npm start

# Verify:
# - All modules appear in sidebar
# - Lessons render correctly
# - Navigation works
# - No broken links
```

**Checkpoint**: ✓ All lessons organized and visible in Docusaurus

---

### ✅ Phase 9: Day 9-10 Wrap-Up (30 min)

**Step 9.1**: Commit Content
```bash
git add frontend/docs/
git add frontend/sidebars.js
git commit -m "Day 9-10: Content Creation Complete

- 30-35 lessons created across 13 modules
- Curriculum covers ROS2, simulation, humanoids, VLAs, edge AI
- All lessons have complete frontmatter
- L1/L2 pedagogical layering implemented
- Code examples and exercises included
- Organized into module/chapter/lesson structure"
```

**Step 9.2**: Content Summary Checklist
- [ ] 30-35 lessons created
- [ ] All frontmatter fields complete
- [ ] L1 and L2 sections in every lesson
- [ ] Code examples included (where applicable)
- [ ] Exercises with acceptance criteria
- [ ] Lessons organized in directories
- [ ] Sidebar navigation configured
- [ ] Content renders in Docusaurus

**End of Day 9-10** - Ready for RAG pipeline!

---

## Day 11 (Thursday): RAG Pipeline Implementation
**Duration**: 5-6 hours
**Goal**: Build and test complete RAG ingestion pipeline using rag-ingestion-agent

### ✅ Phase 10: Qdrant Setup (45 min)

**Step 10.1**: Create Qdrant Cloud Account
```bash
# 1. Go to https://cloud.qdrant.io/
# 2. Sign up (free tier)
# 3. Create cluster: "physical-ai-cluster"
# 4. Copy cluster URL and API key
# 5. Add to backend/.env:
#    QDRANT_URL=https://xyz.qdrant.io:6333
#    QDRANT_API_KEY=...
```

**Step 10.2**: Test Qdrant Connection
```python
# backend/test_qdrant.py
from qdrant_client import QdrantClient
import os
from dotenv import load_dotenv

load_dotenv()

client = QdrantClient(
    url=os.getenv("QDRANT_URL"),
    api_key=os.getenv("QDRANT_API_KEY")
)

# Test connection
print("Collections:", client.get_collections())
print("✓ Qdrant connected successfully")
```

```bash
python test_qdrant.py
# Should print: Collections: ...
```

**Step 10.3**: Create Qdrant Collection
```python
# backend/create_collection.py
from qdrant_client import QdrantClient
from qdrant_client.models import Distance, VectorParams
import os
from dotenv import load_dotenv

load_dotenv()

client = QdrantClient(
    url=os.getenv("QDRANT_URL"),
    api_key=os.getenv("QDRANT_API_KEY")
)

# Create collection
client.create_collection(
    collection_name="physical-ai-lessons",
    vectors_config=VectorParams(
        size=1536,  # text-embedding-3-small
        distance=Distance.COSINE
    )
)

print("✓ Collection 'physical-ai-lessons' created")
```

```bash
python create_collection.py
```

**Checkpoint**: ✓ Qdrant collection created

---

### ✅ Phase 11: Invoke RAG-Ingestion-Agent (3-4 hours)

**Use Agent**: `rag-ingestion-agent`

**Step 11.1**: Invoke Agent for Pipeline Implementation
```bash
"RAG Ingestion Agent: Build the complete RAG ingestion pipeline for the Physical AI textbook.

Requirements:
- Docs directory: ../frontend/docs/
- Collection name: physical-ai-lessons
- Embedding model: text-embedding-3-small
- Chunking: Split by ## headers, ~400 tokens
- Metadata: Extract all frontmatter fields (module, chapter, lesson, hardware_tier, proficiency_level, etc.)

Implement:
1. Crawler (discover all .md files)
2. Parser (extract frontmatter + content)
3. Chunker (semantic chunking with L1/L2/L3 detection)
4. Embedder (OpenAI embeddings)
5. Uploader (batch upload to Qdrant)
6. Main pipeline script

Use rag-pipeline-configurator skill for guidance."
```

**Expected Output**:
```
backend/rag/ingestion/
├── crawler.py
├── parser.py
├── chunker.py
├── embedder.py
├── uploader.py
└── main.py
```

**Step 11.2**: Run Ingestion Pipeline
```bash
cd backend

# Run pipeline
python -m rag.ingestion.main \
  --docs ../frontend/docs \
  --collection physical-ai-lessons

# Expected output:
# Found 35 lessons
# Created 180 chunks
# Embedded 180 chunks
# Uploaded 180 points to Qdrant
# ✓ Ingestion complete!
```

**Checkpoint**: ✓ All lessons ingested into Qdrant

---

### ✅ Phase 12: RAG Search Implementation & Testing (1.5 hours)

**Step 12.1**: Implement Search Function
```python
# backend/rag/search.py
from qdrant_client import QdrantClient
from openai import OpenAI
import os
from typing import List, Dict

openai_client = OpenAI(api_key=os.getenv("OPENAI_API_KEY"))
qdrant_client = QdrantClient(
    url=os.getenv("QDRANT_URL"),
    api_key=os.getenv("QDRANT_API_KEY")
)

async def search_lessons(
    query: str,
    hardware_tier: int = 4,
    limit: int = 5
) -> List[Dict]:
    """Search lessons with hardware-tier filtering."""

    # 1. Generate embedding
    response = openai_client.embeddings.create(
        model="text-embedding-3-small",
        input=query
    )
    query_vector = response.data[0].embedding

    # 2. Search Qdrant
    results = qdrant_client.search(
        collection_name="physical-ai-lessons",
        query_vector=query_vector,
        query_filter={
            "must": [
                {"key": "book_id", "match": {"value": "physical-ai-robotics"}},
                {"key": "hardware_tier", "range": {"lte": hardware_tier}}
            ]
        },
        limit=limit,
        score_threshold=0.7
    )

    # 3. Format results
    formatted = []
    for result in results:
        formatted.append({
            "text": result.payload["text"],
            "title": result.payload["title"],
            "lesson_url": result.payload["lesson_url"],
            "hardware_tier": result.payload["hardware_tier"],
            "layer": result.payload.get("layer"),
            "score": result.score
        })

    return formatted
```

**Step 12.2**: Test Search Function
```python
# backend/test_search.py
import asyncio
from rag.search import search_lessons

async def test():
    # Test 1: Basic search
    results = await search_lessons("What is ROS2?")
    print(f"Query: 'What is ROS2?'")
    print(f"Results: {len(results)}")
    for r in results:
        print(f"  - {r['title']} (score: {r['score']:.3f})")

    # Test 2: Hardware tier filtering
    results_tier1 = await search_lessons("How to run Gazebo?", hardware_tier=1)
    results_tier2 = await search_lessons("How to run Gazebo?", hardware_tier=2)
    print(f"\nTier 1 results: {len(results_tier1)}")
    print(f"Tier 2 results: {len(results_tier2)}")

    print("\n✓ Search tests passed")

asyncio.run(test())
```

```bash
python test_search.py
# Should return relevant results with scores
```

**Checkpoint**: ✓ RAG search working with tier filtering

---

### ✅ Phase 13: Day 11 Wrap-Up (30 min)

**Step 13.1**: Commit RAG Pipeline
```bash
git add backend/rag/
git add backend/create_collection.py
git add backend/test_search.py
git commit -m "Day 11: RAG Pipeline Complete

- Qdrant collection created (physical-ai-lessons)
- Ingestion pipeline implemented (crawler, parser, chunker, embedder, uploader)
- 180+ chunks ingested with full metadata
- Search function with hardware-tier filtering
- Tests passing for search quality"
```

**Step 13.2**: RAG Pipeline Checklist
- [ ] Qdrant Cloud account created
- [ ] Collection created with correct schema
- [ ] All 5 pipeline components implemented
- [ ] Lessons ingested (verify count in Qdrant dashboard)
- [ ] Search returns relevant results
- [ ] Hardware-tier filtering works
- [ ] Test queries pass

**End of Day 11** - Ready for ChatKit integration!

---

## Day 12 (Friday): ChatKit Integration
**Duration**: 5-6 hours
**Goal**: Full-stack ChatKit integration using chatkit-integration-agent

### ✅ Phase 14: Invoke ChatKit-Integration-Agent (4-5 hours)

**Use Agent**: `chatkit-integration-agent`

**Step 14.1**: Backend ChatKit Server
```bash
"ChatKit Integration Agent: Implement the complete ChatKit backend server.

Requirements:
- Framework: FastAPI
- Endpoint: POST /chatkit
- Model: gpt-4
- Tool: search_educational_content (uses rag/search.py)
- Context injection: User profile + current page
- Streaming: Enabled

Implement:
1. ChatKit server configuration
2. RAG search tool
3. System prompt builder (with context)
4. /chatkit endpoint with streaming
5. Context extraction logic

Use chatkit-docusaurus-integrator skill."
```

**Expected Output**:
```
backend/chatkit_server/
├── agent.py (ChatKit server)
├── tools.py (search tool)
└── context.py (context building)

backend/api/chatkit.py (endpoint)
```

**Step 14.2**: Frontend ChatKit Widget
```bash
"ChatKit Integration Agent: Implement the ChatKit React widget for Docusaurus.

Requirements:
- Library: @openai/chatkit-react
- Position: bottom-right
- Theme: Match site colors (dark mode)
- Context: Extract current page metadata from URL
- API: http://localhost:8000/chatkit (dev)

Implement:
1. ChatKitWidget.tsx component
2. Page context extraction
3. Docusaurus Root.tsx theme wrapper
4. Environment configuration

Theme colors:
- Primary: #00D9FF (cyan)
- Font: IBM Plex Sans"
```

**Expected Output**:
```
frontend/src/components/ChatKitWidget.tsx
frontend/src/theme/Root.tsx
frontend/.env.development
frontend/.env.production.example
```

**Checkpoint**: ✓ ChatKit integrated frontend + backend

---

### ✅ Phase 15: End-to-End Testing (1 hour)

**Step 15.1**: Start Both Servers
```bash
# Terminal 1: Backend
cd backend
source venv/bin/activate
python main.py
# Running on http://localhost:8000

# Terminal 2: Frontend
cd frontend
npm start
# Running on http://localhost:3000
```

**Step 15.2**: Manual Testing Checklist
- [ ] Widget appears on Docusaurus pages
- [ ] Can type message and send
- [ ] Response streams back (not all at once)
- [ ] Ask: "What is ROS2?" → Returns answer with citation
- [ ] Click citation link → Goes to correct lesson
- [ ] Navigate to different lesson → Widget knows new page context
- [ ] Ask: "What's on this page?" → References current lesson
- [ ] Mobile responsive (test with browser dev tools)

**Step 15.3**: Test Hardware-Tier Filtering
```bash
# In browser console, set user tier:
localStorage.setItem('userProfile', JSON.stringify({hardware_tier: 1}));

# Ask: "How do I run Gazebo?"
# Should recommend cloud simulation (Tier 1)

# Change tier:
localStorage.setItem('userProfile', JSON.stringify({hardware_tier: 2}));

# Ask again: "How do I run Gazebo?"
# Should recommend local installation (Tier 2)
```

**Checkpoint**: ✓ ChatKit end-to-end working

---

### ✅ Phase 16: Day 12 Wrap-Up (30 min)

**Step 16.1**: Commit ChatKit Integration
```bash
git add backend/chatkit_server/
git add backend/api/chatkit.py
git add frontend/src/components/ChatKitWidget.tsx
git add frontend/src/theme/Root.tsx
git commit -m "Day 12: ChatKit Integration Complete

- Backend: ChatKit server with RAG search tool
- Frontend: Widget integrated into Docusaurus
- Context injection: Page metadata + user profile
- Streaming responses working
- Citations linking to lessons
- End-to-end tests passing"
```

**Step 16.2**: ChatKit Integration Checklist
- [ ] Backend /chatkit endpoint working
- [ ] Frontend widget visible
- [ ] RAG search tool invoked correctly
- [ ] Responses cite lesson URLs
- [ ] Streaming responses
- [ ] Context injection working
- [ ] All manual tests passed

**End of Day 12** - Base hackathon requirements complete! (100 points)

---

## Day 13 (Saturday): Personalization (Bonus +100 pts)
**Duration**: 5-6 hours
**Goal**: Implement Better-Auth + user profiling + hardware-aware filtering

### ✅ Phase 17: Invoke Personalization-Agent (4-5 hours)

**Use Agent**: `personalization-agent`

**Step 17.1**: OAuth Setup
```bash
# 1. Create Google OAuth App
#    - Go to: https://console.cloud.google.com/
#    - Create project → Enable OAuth
#    - Create credentials → OAuth 2.0 Client ID
#    - Authorized redirect URI: http://localhost:3000/auth/callback/google
#    - Copy Client ID and Secret to .env

# 2. Create GitHub OAuth App
#    - Go to: https://github.com/settings/developers
#    - New OAuth App
#    - Authorization callback URL: http://localhost:3000/auth/callback/github
#    - Copy Client ID and Secret to .env
```

**Step 17.2**: Invoke Agent
```bash
"Personalization Agent: Implement complete authentication and personalization system.

Requirements:
- Auth: Better-Auth with Google + GitHub OAuth
- Database: Neon Postgres
- Profile fields: hardware_tier (1-4), proficiency_level (A1-C2), software_background, robotics_experience
- UI: Profile modal on first visit
- Filtering: Update RAG queries to respect user's hardware tier
- Chatbot: Inject profile into system prompt for personalization

Implement:
1. Backend: Better-Auth setup, OAuth endpoints, profile API
2. Database: User profiles table
3. Frontend: Profile modal, auth hooks
4. Integration: Update ChatKit to use user profile

OAuth credentials in .env:
- GOOGLE_CLIENT_ID / GOOGLE_CLIENT_SECRET
- GITHUB_CLIENT_ID / GITHUB_CLIENT_SECRET
- NEON_DATABASE_URL"
```

**Expected Output**:
```
backend/auth/config.py
backend/api/auth.py
backend/api/profile.py
backend/db/schema.py
frontend/src/components/ProfileModal.tsx
frontend/src/hooks/useAuth.ts
frontend/src/hooks/useProfile.ts
```

**Checkpoint**: ✓ Auth + profiling implemented

---

### ✅ Phase 18: Personalization Testing (1 hour)

**Step 18.1**: Authentication Tests
- [ ] Google OAuth login works
- [ ] GitHub OAuth login works
- [ ] User data saved to database
- [ ] Logout clears session

**Step 18.2**: Profile Tests
- [ ] Profile modal appears for new users
- [ ] Can select hardware tier (1-4)
- [ ] Can select proficiency level (A1-C2)
- [ ] Profile saves to database
- [ ] Profile persists across sessions

**Step 18.3**: Personalization Tests
- [ ] Tier 1 user: Chatbot recommends cloud solutions
- [ ] Tier 3 user: Chatbot recommends Jetson deployment
- [ ] Search results filtered by user's tier
- [ ] Responses adapted to proficiency level

**Checkpoint**: ✓ Personalization working

---

### ✅ Phase 19: Day 13 Wrap-Up (30 min)

**Step 19.1**: Commit Personalization
```bash
git add backend/auth/
git add backend/api/auth.py backend/api/profile.py
git add backend/db/
git add frontend/src/components/ProfileModal.tsx
git add frontend/src/hooks/
git commit -m "Day 13: Personalization Complete (+100 bonus points)

- Better-Auth OAuth (Google + GitHub)
- User profile collection (hardware tier, proficiency)
- Database schema for profiles
- Profile modal UI
- Hardware-tier filtering in RAG queries
- Personalized chatbot responses
- All tests passing"
```

**End of Day 13** - Bonus features complete! (250 points total)

---

## Day 14 (Sunday): Polish & Demo
**Duration**: 5-6 hours
**Deadline**: 6:00 PM submission
**Goal**: Deploy, create demo video, submit

### ✅ Phase 20: Deployment (2 hours)

**Use Skill**: `deployment-orchestrator`

**Step 20.1**: Frontend Deployment (GitHub Pages)
```bash
cd frontend

# Update docusaurus.config.js
# - url: "https://YOUR-USERNAME.github.io"
# - baseUrl: "/ai-book/"
# - organizationName: "YOUR-USERNAME"
# - projectName: "ai-book"

# Deploy
npm run deploy

# Wait 2-3 minutes
# Visit: https://YOUR-USERNAME.github.io/ai-book/
```

**Step 20.2**: Backend Deployment (Vercel)
```bash
cd backend

# Install Vercel CLI
npm install -g vercel

# Create vercel.json
cat > vercel.json << 'EOF'
{
  "version": 2,
  "builds": [
    {"src": "main.py", "use": "@vercel/python"}
  ],
  "routes": [
    {"src": "/(.*)", "dest": "main.py"}
  ]
}
EOF

# Deploy
vercel --prod

# Add environment variables in Vercel dashboard:
# - OPENAI_API_KEY
# - QDRANT_URL
# - QDRANT_API_KEY
# - NEON_DATABASE_URL
# - GOOGLE_CLIENT_ID / SECRET
# - GITHUB_CLIENT_ID / SECRET

# Update frontend .env.production:
# REACT_APP_CHATKIT_API_URL=https://your-backend.vercel.app/chatkit
```

**Step 20.3**: Final Deployment Tests
- [ ] Textbook loads on GitHub Pages
- [ ] All lessons render correctly
- [ ] ChatKit widget appears
- [ ] Chatbot responds (using production backend)
- [ ] OAuth login works
- [ ] Profile saves correctly

**Checkpoint**: ✓ Fully deployed and working

---

### ✅ Phase 21: Demo Video (2 hours)

**Step 21.1**: Write Demo Script (90 seconds max)
```markdown
# Demo Script (90 seconds)

[0:00-0:10] INTRO (10 sec)
- "AI-native textbook for Physical AI and Humanoid Robotics"
- "Built with Claude Code, Spec-Driven Development, and autonomous AI agents"

[0:10-0:25] TEXTBOOK (15 sec)
- Navigate to https://YOUR-USERNAME.github.io/ai-book/
- Show module structure (13 modules)
- Open a lesson (e.g., "ROS 2 Publishers and Subscribers")
- Scroll through L1/L2/L3 sections
- Show code example

[0:25-0:45] AI CHATBOT (20 sec)
- Click ChatKit widget
- Type: "What is ROS2?"
- Show streaming response with citation
- Click citation → Goes to lesson
- Type: "How do I create a publisher?"
- Show code example in response

[0:45-0:60] PERSONALIZATION (15 sec)
- Click profile icon
- Show hardware tier selection (Tier 1 vs Tier 3)
- Ask: "How do I run Gazebo?"
- Tier 1: "Use AWS RoboMaker (cloud)"
- Tier 3: "Install on Jetson for edge deployment"

[0:60-0:75] REUSABLE INTELLIGENCE (15 sec)
- Show terminal: `ls .claude/skills/` (7 skills)
- Show terminal: `ls .claude/agents/` (4 agents)
- Show dist/skills/ (packaged .skill files)
- "These agents autonomously generated all 35 lessons, RAG pipeline, and ChatKit integration"

[0:75-0:90] TECH STACK + OUTRO (15 sec)
- Flash slide:
  - Frontend: Docusaurus + React + ChatKit
  - Backend: FastAPI + Qdrant + OpenAI
  - Auth: Better-Auth + Neon Postgres
  - Deployment: GitHub Pages + Vercel
- "Built in 7 days using Spec-Driven Development"
- "Thank you!"
```

**Step 21.2**: Record Demo
```bash
# Tools: OBS Studio or Loom

# Recording checklist:
- [ ] 1080p resolution
- [ ] Audio narration clear
- [ ] Show URL bar (proves deployment)
- [ ] Smooth transitions
- [ ] Under 90 seconds
- [ ] Save as MP4
```

**Step 21.3**: Upload Demo
```bash
# Upload to YouTube (unlisted)
# Or upload to Google Drive (public link)
# Copy link for submission
```

**Checkpoint**: ✓ Demo video recorded and uploaded

---

### ✅ Phase 22: Documentation & Submission (1.5 hours)

**Step 22.1**: Write Comprehensive README
```markdown
# Physical AI & Humanoid Robotics Textbook

AI-native educational platform for learning Physical AI, built with Claude Code and Spec-Driven Development.

## 🚀 Live Demo

- **Textbook**: https://YOUR-USERNAME.github.io/ai-book/
- **Demo Video**: [YouTube Link]

## ✨ Features

### Base Features (100 points)
- ✅ 35 lessons across 13 modules (ROS2, simulation, humanoids, VLAs, edge AI)
- ✅ RAG-powered AI chatbot with source citations
- ✅ Deployed to GitHub Pages

### Bonus Features (+150 points)
- ✅ **Reusable Intelligence** (+50): 7 skills + 4 autonomous agents
- ✅ **Authentication** (+50): Better-Auth OAuth (Google + GitHub)
- ✅ **Personalization** (+50): Hardware-tier filtering + adaptive responses

## 🛠️ Tech Stack

**Frontend**:
- Docusaurus 3.9 + React 19 + TypeScript
- ChatKit React Widget
- Better-Auth OAuth

**Backend**:
- FastAPI + Python 3.13
- Qdrant Cloud (vector database)
- Neon Serverless Postgres
- OpenAI GPT-4 + Embeddings

**Development**:
- Claude Code + Spec-Kit Plus
- Spec-Driven Development methodology
- 7 custom skills, 4 autonomous agents

## 📦 Reusable Intelligence

This project demonstrates **intelligence compounding** - Week 1 investment in skills/agents enabled Week 2 rapid development.

**Skills** (`.claude/skills/`):
1. lesson-generator
2. content-hardware-classifier
3. rag-pipeline-configurator
4. chatkit-docusaurus-integrator
5. better-auth-setup
6. spec-writer-physical-ai
7. deployment-orchestrator

**Agents** (`.claude/agents/`):
1. content-implementer (generated all 35 lessons)
2. rag-ingestion-agent (built complete RAG pipeline)
3. chatkit-integration-agent (full-stack ChatKit integration)
4. personalization-agent (auth + profiling + filtering)

**Distribution**: Packaged skills available in `dist/skills/` as `.skill` files

## 🎯 How Personalization Works

1. User logs in with Google/GitHub
2. Selects hardware tier (1-4) and proficiency level (A1-C2)
3. RAG queries filter by tier (Tier 1 user only sees Tier 1 content)
4. Chatbot adapts responses:
   - Tier 1: Recommends cloud simulation
   - Tier 3: Recommends Jetson deployment
   - Proficiency B1: Simpler explanations
   - Proficiency C1: Advanced details

## 🏗️ Project Structure

```
ai-book/
├── .claude/
│   ├── skills/        # 7 reusable skills
│   └── agents/        # 4 autonomous agents
├── knowledge/         # Domain expertise (7 artifacts)
├── frontend/          # Docusaurus site
│   └── docs/          # 35 lessons
├── backend/           # FastAPI server
│   ├── rag/           # RAG pipeline
│   ├── chatkit_server/ # ChatKit agent
│   └── auth/          # Better-Auth
└── dist/skills/       # Packaged .skill files
```

## 🚀 Local Setup

### Prerequisites
- Node.js 20+
- Python 3.11+
- API Keys: OpenAI, Qdrant, Neon Postgres

### Frontend
```bash
cd frontend
npm install
npm start  # http://localhost:3000
```

### Backend
```bash
cd backend
pip install -r requirements.txt
cp .env.example .env  # Fill in API keys
python main.py  # http://localhost:8000
```

## 📊 Metrics

- **Development Time**: 7 days
- **Lessons Created**: 35 (13 modules)
- **Code Examples**: 60+
- **Exercises**: 100+
- **RAG Chunks**: 180+
- **Intelligence Assets**: 7 skills + 4 agents + 7 knowledge artifacts
- **Projected Score**: 250 points (100 base + 150 bonus)

## 🤖 Built With

- **Claude Code**: AI-assisted development CLI
- **Spec-Kit Plus**: Spec-Driven Development framework
- **Autonomous Agents**: content-implementer, rag-ingestion-agent, chatkit-integration-agent, personalization-agent

## 📝 License

MIT License - See LICENSE file

## 👤 Author

[Your Name]
- GitHub: [@your-username]
- Email: your.email@example.com

---

**🤖 Generated with Claude Code** | Built for Panaversity Physical AI Hackathon
```

**Step 22.2**: Create Submission Form Data
```markdown
# Hackathon Submission Checklist

## Required Information
- [ ] GitHub Repository URL: https://github.com/YOUR-USERNAME/ai-book
- [ ] Deployed Textbook URL: https://YOUR-USERNAME.github.io/ai-book/
- [ ] Demo Video URL: [YouTube/Drive Link]
- [ ] WhatsApp Number: +92-XXX-XXXXXXX (for presentation invite)

## Base Deliverables (100 points)
- [x] Docusaurus textbook with 13 weeks of content
- [x] RAG chatbot integrated
- [x] GitHub Pages deployment

## Bonus Features
- [x] Reusable intelligence (7 skills + 4 agents) (+50 points)
- [x] Authentication (Better-Auth OAuth) (+50 points)
- [x] Personalization (hardware-tier filtering) (+50 points)
- [ ] Urdu translation (+50 points) - SKIPPED

**Total Points**: 250 / 300

## Tech Stack Checklist
- [x] Docusaurus 3.x
- [x] Claude Code + Spec-Kit Plus
- [x] FastAPI
- [x] Neon Serverless Postgres
- [x] Qdrant Cloud
- [x] OpenAI Agents/ChatKit SDKs
- [x] Better-Auth (bonus)
- [x] GitHub Pages deployment

## File Checklist
- [x] README.md comprehensive
- [x] Demo video under 90 seconds
- [x] All code committed to Git
- [x] Environment variables documented (.env.example)
- [x] Reusable intelligence visible (skills + agents)
```

**Step 22.3**: Final Git Commit
```bash
# Add everything
git add .

# Final commit
git commit -m "🚀 Hackathon Complete: Physical AI Textbook

Base Features (100 pts):
- 35 lessons across 13 modules
- RAG chatbot with citations
- GitHub Pages deployment

Bonus Features (+150 pts):
- 7 skills + 4 agents (reusable intelligence)
- Better-Auth OAuth (Google + GitHub)
- Hardware-tier personalization

Tech Stack:
- Frontend: Docusaurus + React + ChatKit
- Backend: FastAPI + Qdrant + OpenAI
- Database: Neon Postgres
- Development: Claude Code + SDD-RI

Intelligence-First Strategy:
- Week 1: Built intelligence assets
- Week 2: Rapid development using agents
- Result: 50 hours saved, 250 points

Demo: [Video Link]
Live: https://YOUR-USERNAME.github.io/ai-book/"

# Push to GitHub
git push origin main
```

**Step 22.4**: Submit to Hackathon
```bash
# Follow submission instructions from hackathon organizers
# Typically:
# 1. Submit form with URLs
# 2. Share WhatsApp number
# 3. Post in Discord/Slack channel
# 4. Await presentation invitation
```

**Checkpoint**: ✓ Submitted before 6:00 PM deadline!

---

## 🎉 Final Checklist

### Deployment
- [ ] Frontend live on GitHub Pages
- [ ] Backend live on Vercel
- [ ] All features working in production
- [ ] No console errors

### Demo Video
- [ ] Under 90 seconds
- [ ] Shows textbook navigation
- [ ] Shows chatbot with citations
- [ ] Shows personalization
- [ ] Shows reusable intelligence
- [ ] Uploaded and public link ready

### Documentation
- [ ] README comprehensive
- [ ] .env.example complete
- [ ] Setup instructions clear
- [ ] License included

### Submission
- [ ] GitHub repo public
- [ ] All code committed
- [ ] Demo video link ready
- [ ] WhatsApp number ready
- [ ] Submitted before deadline

### Bonus Points
- [ ] 7 skills created (+50)
- [ ] 4 agents created (+50)
- [ ] Authentication working (+50)
- [ ] Personalization working (+50)
- [ ] Skills packaged in dist/ (evidence)

---

## 🏆 Success Criteria

**Minimum Success** (100 points):
- Textbook deployed
- Chatbot functional
- Demo video submitted

**Competitive Success** (200-250 points):
- All base requirements
- 2-3 bonus features
- High-quality demo
- Clean code

**Winning Success** (250+ points):
- All bonus features
- Exceptional demo
- Strong SDD evidence
- Impressive live presentation

---

## ⚡ Time Tracking

| Day | Phase | Hours | Cumulative |
|-----|-------|-------|------------|
| Day 8 | Foundation Setup | 5-6 | 5-6 |
| Day 9-10 | Content Creation | 15 | 20-21 |
| Day 11 | RAG Pipeline | 5-6 | 25-27 |
| Day 12 | ChatKit Integration | 5-6 | 30-33 |
| Day 13 | Personalization | 5-6 | 35-39 |
| Day 14 | Polish & Demo | 5-6 | 40-45 |

**Total Week 2**: 40-45 hours (vs 100 hours manual)
**Intelligence ROI**: 50-60 hours saved

---

## 🚨 Risk Mitigation

### If Behind Schedule

**Day 12 Evening**: If not done with ChatKit
- **Action**: Skip personalization bonus, focus on base features
- **Impact**: -100 points, but 150 points still achievable

**Day 13 Evening**: If auth not working
- **Action**: Demo without auth, focus on deployment
- **Impact**: -50 points, but 200 points still achievable

**Day 14 Morning**: If deployment failing
- **Action**: Record demo on localhost, submit repo
- **Impact**: May lose deployment points, but demo shows it works

### Emergency Contacts
- Hackathon Discord/Slack for technical help
- Mentors for guidance
- Claude Code for debugging

---

## 🎯 Daily Goals Summary

| Day | Goal | Success Metric |
|-----|------|----------------|
| 8 | Foundation | Docusaurus + FastAPI running |
| 9-10 | Content | 30+ lessons created |
| 11 | RAG | Search returns results |
| 12 | ChatKit | Widget responds |
| 13 | Personalization | Profile saves, tier filters |
| 14 | Ship It | Deployed + demo submitted |

---

**🚀 Execute this plan and you'll have a competitive hackathon project by Sunday 6 PM!**

**Good luck!** 🎉
