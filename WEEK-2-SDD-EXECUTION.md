# Week 2: SDD-Compliant Execution Plan
## Physical AI Textbook - Proper Spec-Driven Development

**IMPORTANT**: This plan follows proper SDD methodology using /sp.* commands.
Your agents/skills are **tools** used WITHIN the SDD workflow, not replacements for it.

---

## SDD Workflow Reminder

For EVERY feature:
1. `/sp.specify <feature>` → spec.md (requirements)
2. `/sp.plan --feature <feature>` → plan.md (architecture)
3. `/sp.tasks --feature <feature>` → tasks.md (implementation steps)
4. `/sp.implement --feature <feature>` → execute tasks
5. PHR auto-created after each session
6. ADR created for significant decisions (when prompted)

---

## Day 8 (Monday): Foundation + Specifications

### Phase 1: Environment Setup (1 hour)
**No SDD commands needed - infrastructure setup**

```bash
# 1. Verify prerequisites
node --version  # 20+
python --version  # 3.11+

# 2. Create directories
mkdir -p frontend backend specs

# 3. Git setup
git add .
git commit -m "Week 1: Intelligence Creation Complete"
git checkout -b week-2-implementation
```

---

### Phase 2: Docusaurus Frontend Setup (1.5 hours)
**No SDD commands needed - boilerplate setup**

```bash
cd frontend
npx create-docusaurus@latest . classic --typescript
npm install @openai/chatkit-react
npm start  # Verify on localhost:3000
```

---

### Phase 3: FastAPI Backend Setup (1.5 hours)
**No SDD commands needed - boilerplate setup**

```bash
cd ../backend
python -m venv venv
source venv/bin/activate
pip install -r requirements.txt

# Create main.py (basic FastAPI app)
# Create .env.example template
python main.py  # Verify on localhost:8000
```

---

### Phase 4: Feature Specifications (2 hours)
**🔴 SDD STARTS HERE - Use /sp.specify for each feature**

#### Feature 1: Textbook Content

**Step 4.1**: Create Textbook Specification
```bash
# Command:
/sp.specify textbook

# This will:
# 1. Create specs/textbook/spec.md
# 2. Guide you through requirements
# 3. Reference spec-writer-physical-ai skill
# 4. Create PHR in history/prompts/textbook/
```

**Provide to /sp.specify**:
```
Feature: Physical AI & Robotics Textbook

What: 13-week Docusaurus-based educational textbook covering Physical AI curriculum

Why: Provide accessible, hardware-tier-aware education for students learning Physical AI

Success Criteria:
- 30-35 lessons across 13 modules
- Complete frontmatter (hardware_tier, proficiency_level, etc.)
- L1/L2/L3 pedagogical layering
- Code examples in L2 sections
- Exercises with acceptance criteria
- Deployed to GitHub Pages

Hardware Constraints:
- Tier 1: Laptop only (cloud simulation)
- Tier 2: Laptop + GPU (local simulation)
- Tier 3: Jetson Nano/Orin (edge device)
- Tier 4: Humanoid robot

Dependencies:
- Docusaurus 3.x
- MDX for content
- Frontmatter schema from knowledge/technical-standards/

Out of Scope:
- Interactive code execution
- Video content
- Downloadable datasets
```

**Output**: `specs/textbook/spec.md` + PHR created

---

#### Feature 2: RAG Pipeline

**Step 4.2**: Create RAG Pipeline Specification
```bash
# Command:
/sp.specify rag-pipeline

# Provide:
Feature: RAG Ingestion Pipeline

What: Automated pipeline to ingest lessons into Qdrant with semantic chunking

Why: Enable AI chatbot to search and cite lesson content

Success Criteria:
- Discovers all .md files in frontend/docs/
- Parses frontmatter and extracts metadata
- Chunks by ## headers (~400 tokens)
- Generates embeddings (OpenAI text-embedding-3-small)
- Uploads to Qdrant with full metadata
- Search returns relevant results with hardware-tier filtering

Dependencies:
- Qdrant Cloud collection
- OpenAI API key
- Lessons created in frontend/docs/

Out of Scope:
- Incremental updates (hash-based)
- Image embeddings
- Multi-language support
```

**Output**: `specs/rag-pipeline/spec.md` + PHR created

---

#### Feature 3: ChatKit Chatbot

**Step 4.3**: Create ChatKit Specification
```bash
# Command:
/sp.specify chatkit-bot

# Provide:
Feature: AI Teaching Assistant Chatbot

What: ChatKit-powered chatbot with FastAPI backend and RAG search tool

Why: Provide instant answers with lesson citations

Success Criteria:
- Widget visible on all Docusaurus pages
- Backend /chatkit endpoint streams responses
- RAG search tool queries Qdrant
- Responses cite lesson URLs
- Page context injected
- User context injected (if authenticated)

Dependencies:
- ChatKit React library
- RAG pipeline functional
- OpenAI API key

Out of Scope:
- Voice input/output
- File uploads
- Persistent conversation history
```

**Output**: `specs/chatkit-bot/spec.md` + PHR created

---

#### Feature 4: Personalization (Optional Bonus)

**Step 4.4**: Create Personalization Specification
```bash
# Command:
/sp.specify personalization

# Provide:
Feature: User Authentication & Personalization

What: Better-Auth OAuth + user profiles + hardware-tier filtering

Why: Adapt content and chatbot responses to user's hardware and proficiency

Success Criteria:
- Google + GitHub OAuth login
- Profile collection (hardware_tier, proficiency_level, background)
- Profiles stored in Neon Postgres
- RAG queries filtered by user's tier
- Chatbot responses personalized

Dependencies:
- Better-Auth library
- Neon Postgres database
- OAuth app credentials

Out of Scope:
- Email authentication
- Social auth beyond Google/GitHub
- Multi-factor authentication
```

**Output**: `specs/personalization/spec.md` + PHR created

---

### Phase 5: Day 8 Wrap-Up (30 min)

**Checklist**:
- [ ] Frontend running (localhost:3000)
- [ ] Backend running (localhost:8000)
- [ ] 4 spec.md files created via /sp.specify
- [ ] 4 PHRs created in history/prompts/
- [ ] Git commit

```bash
git add specs/ history/
git commit -m "Day 8: Foundation + Specifications Complete

- Docusaurus + FastAPI boilerplate
- 4 feature specs created via /sp.specify
- PHRs created for each specification
- Following SDD methodology"
```

**End of Day 8**

---

## Day 9 (Tuesday): Planning Phase

### Phase 6: Create Plans for All Features (3-4 hours)
**🔴 Use /sp.plan for each feature**

#### Plan 1: Textbook

**Step 6.1**: Generate Textbook Plan
```bash
# Command:
/sp.plan --feature textbook

# This will:
# 1. Read specs/textbook/spec.md
# 2. Use lesson-generator skill for guidance
# 3. Use content-hardware-classifier skill
# 4. Consult knowledge/pedagogy/ artifacts
# 5. Create specs/textbook/plan.md
# 6. Suggest ADRs for significant decisions
# 7. Create PHR
```

**Expected ADR Suggestions**:
- "📋 Architectural decision detected: 13-module curriculum structure. Document? Run `/sp.adr textbook-curriculum-structure`"
- "📋 Architectural decision detected: L1/L2/L3 pedagogical layering. Document? Run `/sp.adr pedagogical-layering-model`"

**If prompted, create ADRs**:
```bash
/sp.adr textbook-curriculum-structure
/sp.adr pedagogical-layering-model
```

**Output**: `specs/textbook/plan.md` + potential ADRs + PHR

---

#### Plan 2: RAG Pipeline

**Step 6.2**: Generate RAG Pipeline Plan
```bash
# Command:
/sp.plan --feature rag-pipeline

# Uses:
# - rag-pipeline-configurator skill
# - knowledge/technical-standards/frontmatter-schema.md
# - knowledge/hardware-tiers/tier-definitions.md
```

**Expected ADR Suggestions**:
- "📋 Architectural decision detected: Semantic chunking by ## headers. Document? Run `/sp.adr semantic-chunking-strategy`"
- "📋 Architectural decision detected: Qdrant metadata schema. Document? Run `/sp.adr qdrant-metadata-schema`"

**Output**: `specs/rag-pipeline/plan.md` + potential ADRs + PHR

---

#### Plan 3: ChatKit Bot

**Step 6.3**: Generate ChatKit Plan
```bash
# Command:
/sp.plan --feature chatkit-bot

# Uses:
# - chatkit-docusaurus-integrator skill
```

**Expected ADR Suggestions**:
- "📋 Architectural decision detected: Context injection strategy. Document? Run `/sp.adr chatkit-context-injection`"

**Output**: `specs/chatkit-bot/plan.md` + potential ADRs + PHR

---

#### Plan 4: Personalization

**Step 6.4**: Generate Personalization Plan
```bash
# Command:
/sp.plan --feature personalization

# Uses:
# - better-auth-setup skill
# - knowledge/hardware-tiers/tier-definitions.md
```

**Expected ADR Suggestions**:
- "📋 Architectural decision detected: Better-Auth vs custom auth. Document? Run `/sp.adr auth-provider-selection`"
- "📋 Architectural decision detected: Profile schema design. Document? Run `/sp.adr user-profile-schema`"

**Output**: `specs/personalization/plan.md` + potential ADRs + PHR

---

### Phase 7: Day 9 Wrap-Up (30 min)

**Checklist**:
- [ ] 4 plan.md files created
- [ ] ADRs created for significant decisions
- [ ] 4 PHRs created
- [ ] Plans reviewed for completeness
- [ ] Git commit

```bash
git add specs/ history/adr/ history/prompts/
git commit -m "Day 9: Planning Phase Complete

- 4 plans created via /sp.plan
- ADRs documented for architectural decisions
- PHRs created for each planning session
- Skills consulted during planning
- Ready for task generation"
```

**End of Day 9**

---

## Day 10 (Wednesday): Task Generation

### Phase 8: Generate Tasks for All Features (2-3 hours)
**🔴 Use /sp.tasks for each feature**

#### Tasks 1: Textbook

**Step 8.1**: Generate Textbook Tasks
```bash
# Command:
/sp.tasks --feature textbook

# This will:
# 1. Read specs/textbook/spec.md
# 2. Read specs/textbook/plan.md
# 3. Break down into testable tasks
# 4. Create tasks.md with acceptance criteria
# 5. Create PHR
```

**Expected Output** (`specs/textbook/tasks.md`):
```markdown
# Textbook Implementation Tasks

## Task 1: Create Curriculum Outline
**Acceptance Criteria**:
- [ ] 13 modules defined
- [ ] 2-3 lessons per module
- [ ] Hardware tiers assigned
- [ ] Proficiency levels assigned

## Task 2: Create Lesson Template
**Acceptance Criteria**:
- [ ] Frontmatter schema complete
- [ ] L1/L2/L3 section structure
- [ ] Code example placeholders
- [ ] Exercise template

## Task 3: Generate Module 1 Lessons
**Acceptance Criteria**:
- [ ] 3 lessons created
- [ ] Frontmatter complete
- [ ] L1 sections present
- [ ] L2 sections with examples

## Task 4-16: Generate Modules 2-13
[... similar tasks for each module]

## Task 17: Configure Docusaurus Sidebar
**Acceptance Criteria**:
- [ ] All modules visible
- [ ] Navigation works
- [ ] No broken links

## Task 18: Test Content Rendering
**Acceptance Criteria**:
- [ ] All lessons render correctly
- [ ] Code blocks syntax-highlighted
- [ ] No 404 errors
```

**Output**: `specs/textbook/tasks.md` + PHR

---

#### Tasks 2: RAG Pipeline

**Step 8.2**: Generate RAG Tasks
```bash
/sp.tasks --feature rag-pipeline
```

**Expected Output** (`specs/rag-pipeline/tasks.md`):
```markdown
# RAG Pipeline Implementation Tasks

## Task 1: Set Up Qdrant Collection
**Acceptance Criteria**:
- [ ] Qdrant Cloud account created
- [ ] Collection created with schema
- [ ] Connection tested

## Task 2: Implement Crawler
**Acceptance Criteria**:
- [ ] Discovers all .md files
- [ ] Returns absolute paths
- [ ] Test with sample directory

## Task 3: Implement Parser
**Acceptance Criteria**:
- [ ] Extracts frontmatter
- [ ] Preserves markdown content
- [ ] Handles missing frontmatter

## Task 4: Implement Chunker
**Acceptance Criteria**:
- [ ] Splits by ## headers
- [ ] Target ~400 tokens
- [ ] Detects L1/L2/L3 layers
- [ ] Creates linked list

## Task 5: Implement Embedder
**Acceptance Criteria**:
- [ ] Generates embeddings (OpenAI)
- [ ] Batch processing
- [ ] Error handling

## Task 6: Implement Uploader
**Acceptance Criteria**:
- [ ] Uploads to Qdrant
- [ ] Batch uploads (100 points)
- [ ] Checkpoint/resume

## Task 7: Implement Search Function
**Acceptance Criteria**:
- [ ] Query embedding generated
- [ ] Hardware-tier filtering works
- [ ] Returns top 5 results
- [ ] Citations included

## Task 8: Test End-to-End
**Acceptance Criteria**:
- [ ] All lessons ingested
- [ ] Search query "What is ROS2?" returns results
- [ ] Tier filtering verified
```

**Output**: `specs/rag-pipeline/tasks.md` + PHR

---

#### Tasks 3: ChatKit Bot

**Step 8.3**: Generate ChatKit Tasks
```bash
/sp.tasks --feature chatkit-bot
```

**Output**: `specs/chatkit-bot/tasks.md` + PHR

---

#### Tasks 4: Personalization

**Step 8.4**: Generate Personalization Tasks
```bash
/sp.tasks --feature personalization
```

**Output**: `specs/personalization/tasks.md` + PHR

---

### Phase 9: Day 10 Wrap-Up (30 min)

```bash
git add specs/*/tasks.md history/prompts/
git commit -m "Day 10: Task Generation Complete

- 4 tasks.md files created via /sp.tasks
- All tasks have acceptance criteria
- PHRs created for each task generation
- Ready for implementation"
```

**End of Day 10**

---

## Days 11-13: Implementation Phase

### Phase 10: Implement Features Using Agents (12-15 hours)
**🔴 Use /sp.implement with agents as tools**

#### Implementation 1: Textbook (Days 11-12, 8-10 hours)

**Step 10.1**: Start Implementation
```bash
# Command:
/sp.implement --feature textbook

# This command will:
# 1. Read specs/textbook/tasks.md
# 2. Execute tasks sequentially
# 3. Use content-implementer AGENT for Tasks 3-16
# 4. Create PHRs for each implementation session
# 5. Mark tasks complete in tasks.md
```

**How /sp.implement Uses the Agent**:
```
/sp.implement reads Task 3: "Generate Module 1 Lessons"

/sp.implement internally calls content-implementer agent:
  "Create lesson on 'What is Physical AI?' for Module 1, Chapter 1, Lesson 1

   Requirements from spec.md:
   - Hardware Tier: 1
   - Proficiency: A1
   - Must include: L1, L2 (no code for overview), exercises

   Use knowledge/physical-ai/vocabulary.md"

content-implementer agent:
  - Reads requirements
  - Consults knowledge artifacts
  - Generates complete lesson MDX
  - Returns lesson file path

/sp.implement:
  - Saves lesson to frontend/docs/module-01/chapter-01/lesson-01.md
  - Updates tasks.md (mark Task 3 complete)
  - Creates PHR documenting the work
```

**Expected Output**:
- 30-35 lessons in `frontend/docs/`
- `specs/textbook/tasks.md` updated (all tasks marked complete)
- PHRs created for each implementation session
- Git commits after each module

---

#### Implementation 2: RAG Pipeline (Day 11, 3-4 hours)

**Step 10.2**: Implement RAG Pipeline
```bash
# Command:
/sp.implement --feature rag-pipeline

# Uses rag-ingestion-agent for Tasks 2-6
```

**How it works**:
```
/sp.implement reads tasks.md

For Task 2: "Implement Crawler"
  → Uses rag-ingestion-agent
  → Agent creates backend/rag/ingestion/crawler.py
  → /sp.implement marks task complete
  → PHR created

For Task 3: "Implement Parser"
  → Uses rag-ingestion-agent
  → Agent creates backend/rag/ingestion/parser.py
  → /sp.implement marks task complete
  → PHR created

... etc for all tasks
```

**Expected Output**:
- `backend/rag/ingestion/` directory with all components
- `specs/rag-pipeline/tasks.md` updated
- PHRs created
- Git commits

---

#### Implementation 3: ChatKit Bot (Day 12, 3-4 hours)

**Step 10.3**: Implement ChatKit
```bash
# Command:
/sp.implement --feature chatkit-bot

# Uses chatkit-integration-agent
```

**Expected Output**:
- `backend/chatkit_server/` directory
- `backend/api/chatkit.py` endpoint
- `frontend/src/components/ChatKitWidget.tsx`
- `frontend/src/theme/Root.tsx`
- `specs/chatkit-bot/tasks.md` updated
- PHRs created
- Git commits

---

#### Implementation 4: Personalization (Day 13, 4-5 hours)

**Step 10.4**: Implement Personalization
```bash
# Command:
/sp.implement --feature personalization

# Uses personalization-agent
```

**Expected Output**:
- `backend/auth/` directory
- `backend/api/auth.py` and `backend/api/profile.py`
- `frontend/src/components/ProfileModal.tsx`
- `specs/personalization/tasks.md` updated
- PHRs created
- Git commits

---

## Day 14 (Sunday): Deployment & Demo

### Phase 11: Deployment (2 hours)
**Use deployment-orchestrator skill**

**Step 11.1**: Deploy Frontend
```bash
# Use skill guidance
cd frontend
npm run deploy  # GitHub Pages

# Skill provides troubleshooting if issues
```

**Step 11.2**: Deploy Backend
```bash
# Use skill guidance
cd backend
vercel --prod

# Skill guides environment variable setup
```

---

### Phase 12: Demo Video (2 hours)
**Follow QUICK-START.md demo script**

---

### Phase 13: Submission (1.5 hours)
**Create final PHR documenting entire project**

```bash
# Create comprehensive project PHR
# Stage: "general"
# Title: "Physical AI Textbook Hackathon Complete"
# Document: All features, specs, plans, tasks, implementation
```

---

## Key Differences from Original Plan

### ❌ **WRONG (Original Plan)**
```
"Content Implementer Agent: Create all lessons"
→ No spec, no plan, no tasks
→ No PHRs created
→ No ADRs suggested
→ Not following SDD
```

### ✅ **CORRECT (This Plan)**
```
/sp.specify textbook
  → Creates spec.md + PHR

/sp.plan --feature textbook
  → Creates plan.md + suggests ADRs + PHR
  → Uses lesson-generator skill during planning

/sp.tasks --feature textbook
  → Creates tasks.md + PHR

/sp.implement --feature textbook
  → Executes tasks.md
  → Uses content-implementer agent as tool
  → Creates PHRs after each session
  → Updates tasks.md with completion status
```

---

## PHR Creation Summary

PHRs will be automatically created in:
```
history/prompts/
├── textbook/
│   ├── 001-textbook-specification.spec.prompt.md
│   ├── 002-textbook-planning.plan.prompt.md
│   ├── 003-textbook-task-generation.tasks.prompt.md
│   ├── 004-module-1-implementation.green.prompt.md
│   ├── 005-module-2-implementation.green.prompt.md
│   └── ... (one per implementation session)
├── rag-pipeline/
│   ├── 001-rag-specification.spec.prompt.md
│   ├── 002-rag-planning.plan.prompt.md
│   ├── 003-rag-task-generation.tasks.prompt.md
│   └── 004-rag-implementation.green.prompt.md
├── chatkit-bot/
│   └── ... (similar structure)
├── personalization/
│   └── ... (similar structure)
└── general/
    └── 001-hackathon-project-complete.general.prompt.md
```

---

## ADR Creation Summary

ADRs will be created in:
```
history/adr/
├── 001-textbook-curriculum-structure.md
├── 002-pedagogical-layering-model.md
├── 003-semantic-chunking-strategy.md
├── 004-qdrant-metadata-schema.md
├── 005-chatkit-context-injection.md
├── 006-auth-provider-selection.md
└── 007-user-profile-schema.md
```

---

## Intelligence Asset Usage

### Skills (Used During Planning)
- `spec-writer-physical-ai` → During /sp.specify and /sp.plan
- `lesson-generator` → During /sp.plan for textbook
- `rag-pipeline-configurator` → During /sp.plan for RAG
- `chatkit-docusaurus-integrator` → During /sp.plan for chatbot
- `better-auth-setup` → During /sp.plan for personalization
- `deployment-orchestrator` → During deployment
- `content-hardware-classifier` → During implementation

### Agents (Used During Implementation)
- `content-implementer` → Called by /sp.implement for textbook
- `rag-ingestion-agent` → Called by /sp.implement for RAG
- `chatkit-integration-agent` → Called by /sp.implement for chatbot
- `personalization-agent` → Called by /sp.implement for personalization

---

## Success Metrics

### SDD Compliance
- [ ] All features have spec.md
- [ ] All features have plan.md
- [ ] All features have tasks.md
- [ ] PHRs created for all sessions
- [ ] ADRs created for significant decisions
- [ ] tasks.md updated with completion status

### Hackathon Points
- [ ] Base features complete (100 pts)
- [ ] Reusable intelligence demonstrated (skills + agents used in SDD) (+50 pts)
- [ ] Personalization complete (+100 pts)
- [ ] Total: 250 points

---

**🎯 This is the proper SDD way to use your agents and skills!**
