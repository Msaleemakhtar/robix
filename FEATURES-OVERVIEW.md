# Features Overview - SDD Methodology
## Physical AI Textbook Hackathon

**Total Features**: 4 (3 required + 1 bonus)
**SDD Artifacts per Feature**: spec.md, plan.md, tasks.md
**Total Artifacts**: 12 files + PHRs + ADRs

---

## Feature 1: Textbook (REQUIRED - 50 points)

### **What It Delivers**
- 30-35 educational lessons across 13 modules
- Docusaurus site with sidebar navigation
- MDX content with frontmatter metadata
- Code examples and exercises
- Hardware-tier classification (1-4)
- Proficiency-level targeting (A1-C2)

### **SDD Artifacts**
```
specs/textbook/
├── spec.md      (Created via /sp.specify textbook)
├── plan.md      (Created via /sp.plan --feature textbook)
└── tasks.md     (Created via /sp.tasks --feature textbook)
```

### **Intelligence Assets Used**
**During Planning** (`/sp.plan`):
- `spec-writer-physical-ai` skill
- `lesson-generator` skill
- `content-hardware-classifier` skill
- `knowledge/pedagogy/learning-layers.md`
- `knowledge/technical-standards/frontmatter-schema.md`

**During Implementation** (`/sp.implement`):
- `content-implementer` agent (generates all lessons)

### **Expected ADRs**
- `001-textbook-curriculum-structure.md`
- `002-pedagogical-layering-model.md` (L1/L2/L3 decision)
- `003-hardware-tier-classification.md`

### **Key Tasks in tasks.md**
1. Create curriculum outline (13 modules)
2. Create lesson template with frontmatter
3. Generate Module 1 lessons (3 lessons)
4. Generate Module 2 lessons (5 lessons)
5. Generate Modules 3-13 lessons (22-27 lessons)
6. Configure Docusaurus sidebar
7. Test content rendering locally

### **Time Estimate**
- Specification: 30 min
- Planning: 1 hour
- Task Generation: 30 min
- Implementation: 8-10 hours (agent-assisted)
- **Total**: ~12 hours

### **Dependencies**
- None (can start immediately)

### **Success Criteria**
- [ ] 30+ lessons created
- [ ] All have complete frontmatter
- [ ] L1 and L2 sections present
- [ ] Code examples included
- [ ] Renders correctly in Docusaurus

---

## Feature 2: RAG Pipeline (REQUIRED - 25 points)

### **What It Delivers**
- Document crawler (finds all .md files)
- Frontmatter parser
- Semantic chunker (splits by ## headers, ~400 tokens)
- OpenAI embedder (text-embedding-3-small)
- Qdrant uploader (batch processing)
- Search function (with hardware-tier filtering)
- Metadata extraction and storage

### **SDD Artifacts**
```
specs/rag-pipeline/
├── spec.md      (Created via /sp.specify rag-pipeline)
├── plan.md      (Created via /sp.plan --feature rag-pipeline)
└── tasks.md     (Created via /sp.tasks --feature rag-pipeline)
```

### **Intelligence Assets Used**
**During Planning**:
- `rag-pipeline-configurator` skill
- `knowledge/technical-standards/frontmatter-schema.md`
- `knowledge/hardware-tiers/tier-definitions.md`

**During Implementation**:
- `rag-ingestion-agent` (builds entire pipeline)

### **Expected ADRs**
- `004-semantic-chunking-strategy.md` (why ## headers)
- `005-qdrant-metadata-schema.md` (what fields to store)
- `006-embedding-model-selection.md` (text-embedding-3-small)

### **Key Tasks in tasks.md**
1. Set up Qdrant Cloud account and collection
2. Implement crawler.py (discover lessons)
3. Implement parser.py (frontmatter extraction)
4. Implement chunker.py (semantic splitting)
5. Implement embedder.py (OpenAI integration)
6. Implement uploader.py (Qdrant batch upload)
7. Implement search.py (query + filtering)
8. Test end-to-end ingestion

### **Time Estimate**
- Specification: 20 min
- Planning: 45 min
- Task Generation: 20 min
- Implementation: 3-4 hours (agent-assisted)
- **Total**: ~5 hours

### **Dependencies**
- **Requires**: Feature 1 (textbook) lessons created
- **Reason**: Need content to ingest

### **Success Criteria**
- [ ] All lessons ingested into Qdrant
- [ ] Search query returns relevant results
- [ ] Hardware-tier filtering works
- [ ] Metadata correctly extracted
- [ ] Citations include lesson URLs

---

## Feature 3: ChatKit Bot (REQUIRED - 25 points)

### **What It Delivers**
- ChatKit React widget (bottom-right placement)
- FastAPI /chatkit endpoint (streaming responses)
- RAG search tool (queries Qdrant)
- System prompt with context injection
- User context awareness (profile if available)
- Page context awareness (current lesson)
- Citation formatting (clickable lesson URLs)

### **SDD Artifacts**
```
specs/chatkit-bot/
├── spec.md      (Created via /sp.specify chatkit-bot)
├── plan.md      (Created via /sp.plan --feature chatkit-bot)
└── tasks.md     (Created via /sp.tasks --feature chatkit-bot)
```

### **Intelligence Assets Used**
**During Planning**:
- `chatkit-docusaurus-integrator` skill

**During Implementation**:
- `chatkit-integration-agent` (full-stack integration)

### **Expected ADRs**
- `007-chatkit-context-injection.md` (what context to pass)
- `008-rag-tool-integration.md` (how agent searches)

### **Key Tasks in tasks.md**
1. Install ChatKit dependencies (frontend + backend)
2. Create ChatKit server configuration
3. Implement search_educational_content tool
4. Implement system prompt builder
5. Create /chatkit FastAPI endpoint
6. Create ChatKitWidget.tsx component
7. Integrate widget into Docusaurus Root.tsx
8. Test end-to-end conversation flow

### **Time Estimate**
- Specification: 20 min
- Planning: 45 min
- Task Generation: 20 min
- Implementation: 3-4 hours (agent-assisted)
- **Total**: ~5 hours

### **Dependencies**
- **Requires**: Feature 2 (rag-pipeline) completed
- **Reason**: Chatbot needs search function

### **Success Criteria**
- [ ] Widget visible on all Docusaurus pages
- [ ] Can send message and receive response
- [ ] Responses stream in real-time
- [ ] Search tool queries RAG pipeline
- [ ] Citations link to correct lessons
- [ ] Page context injected correctly

---

## Feature 4: Personalization (BONUS - +100 points)

### **What It Delivers**
- Better-Auth OAuth (Google + GitHub)
- User profile collection form
- Profile storage (Neon Postgres)
- Hardware-tier field (1-4)
- Proficiency-level field (A1-C2)
- Software background field
- Hardware-tier filtering in RAG queries
- Personalized chatbot responses
- Profile management UI

### **SDD Artifacts**
```
specs/personalization/
├── spec.md      (Created via /sp.specify personalization)
├── plan.md      (Created via /sp.plan --feature personalization)
└── tasks.md     (Created via /sp.tasks --feature personalization)
```

### **Intelligence Assets Used**
**During Planning**:
- `better-auth-setup` skill
- `content-hardware-classifier` skill (for filtering logic)
- `knowledge/hardware-tiers/tier-definitions.md`

**During Implementation**:
- `personalization-agent` (auth + profiling + filtering)

### **Expected ADRs**
- `009-auth-provider-selection.md` (Better-Auth vs alternatives)
- `010-user-profile-schema.md` (what fields to collect)
- `011-tier-filtering-strategy.md` (inclusive vs exclusive)

### **Key Tasks in tasks.md**
1. Set up OAuth apps (Google + GitHub)
2. Install Better-Auth dependencies
3. Implement auth configuration (backend)
4. Create auth endpoints (/auth/{provider}, /auth/callback)
5. Create user_profiles database table
6. Implement profile API (POST/GET/PUT /profile)
7. Create ProfileModal.tsx component
8. Create auth hooks (useAuth, useProfile)
9. Update RAG search to filter by user tier
10. Update ChatKit to inject user profile
11. Test OAuth flow and tier filtering

### **Time Estimate**
- Specification: 30 min
- Planning: 1 hour
- Task Generation: 30 min
- Implementation: 4-5 hours (agent-assisted)
- **Total**: ~7 hours

### **Dependencies**
- **Requires**: Feature 3 (chatkit-bot) completed
- **Reason**: Personalization enhances existing chatbot

### **Success Criteria**
- [ ] Google OAuth login works
- [ ] GitHub OAuth login works
- [ ] Profile modal appears for new users
- [ ] Profile saves to database
- [ ] Tier 1 user sees only Tier 1 content
- [ ] Tier 3 user sees Tier 1+2+3 content
- [ ] Chatbot responses adapted to tier

---

## Summary Table

| # | Feature | Required? | Points | Time | Dependencies |
|---|---------|-----------|--------|------|--------------|
| 1 | **textbook** | ✅ Yes | 50 | ~12h | None |
| 2 | **rag-pipeline** | ✅ Yes | 25 | ~5h | Feature 1 |
| 3 | **chatkit-bot** | ✅ Yes | 25 | ~5h | Feature 2 |
| 4 | **personalization** | ⭐ Bonus | +100 | ~7h | Feature 3 |
| | **Reusable Intelligence** | ✅ Yes | +50 | Done! | None |
| | **TOTAL** | | **250** | **~29h** | |

---

## SDD Artifact Count

### **Per Feature**
- 1 spec.md
- 1 plan.md
- 1 tasks.md
- 2-3 ADRs (suggested during planning)
- 4-8 PHRs (one per SDD command + implementation sessions)

### **Total Project**
```
specs/
├── textbook/
│   ├── spec.md
│   ├── plan.md
│   └── tasks.md
├── rag-pipeline/
│   ├── spec.md
│   ├── plan.md
│   └── tasks.md
├── chatkit-bot/
│   ├── spec.md
│   ├── plan.md
│   └── tasks.md
└── personalization/
    ├── spec.md
    ├── plan.md
    └── tasks.md

history/
├── adr/
│   ├── 001-textbook-curriculum-structure.md
│   ├── 002-pedagogical-layering-model.md
│   ├── 003-hardware-tier-classification.md
│   ├── 004-semantic-chunking-strategy.md
│   ├── 005-qdrant-metadata-schema.md
│   ├── 006-embedding-model-selection.md
│   ├── 007-chatkit-context-injection.md
│   ├── 008-rag-tool-integration.md
│   ├── 009-auth-provider-selection.md
│   ├── 010-user-profile-schema.md
│   └── 011-tier-filtering-strategy.md
└── prompts/
    ├── textbook/
    │   ├── 001-textbook-specification.spec.prompt.md
    │   ├── 002-textbook-planning.plan.prompt.md
    │   ├── 003-textbook-tasks.tasks.prompt.md
    │   ├── 004-module-1-implementation.green.prompt.md
    │   ├── 005-module-2-implementation.green.prompt.md
    │   └── ... (15-20 PHRs total)
    ├── rag-pipeline/
    │   └── ... (5-8 PHRs)
    ├── chatkit-bot/
    │   └── ... (5-8 PHRs)
    └── personalization/
        └── ... (6-10 PHRs)
```

**Total Artifacts**:
- 12 spec/plan/tasks files
- 10-12 ADRs
- 30-45 PHRs
- 30-35 lesson files
- Backend code (4 features)
- Frontend code (4 features)

---

## Feature Dependency Flow

```
Day 8-9: Foundation Setup (no SDD)
  ↓
Day 9: /sp.specify for all 4 features (parallel)
  ↓
Day 10: /sp.plan for all 4 features (parallel)
  ↓
Day 10: /sp.tasks for all 4 features (parallel)
  ↓
Day 11-12: /sp.implement --feature textbook (SEQUENTIAL: do first)
  ↓
Day 11: /sp.implement --feature rag-pipeline (depends on textbook)
  ↓
Day 12: /sp.implement --feature chatkit-bot (depends on rag-pipeline)
  ↓
Day 13: /sp.implement --feature personalization (depends on chatkit-bot)
  ↓
Day 14: Deployment + Demo
```

---

## Recommended Feature Order

### **Minimum Viable (100 points)**
1. ✅ textbook
2. ✅ rag-pipeline
3. ✅ chatkit-bot

**Skip**: personalization
**Time**: ~22 hours
**Score**: 150 points (100 base + 50 reusable intelligence)

### **Competitive (200 points)**
1. ✅ textbook
2. ✅ rag-pipeline
3. ✅ chatkit-bot
4. ⚠️ personalization (partial: auth only, skip tier filtering)

**Time**: ~25 hours
**Score**: 200 points

### **Winning (250 points)** - RECOMMENDED
1. ✅ textbook
2. ✅ rag-pipeline
3. ✅ chatkit-bot
4. ✅ personalization (full implementation)

**Time**: ~29 hours
**Score**: 250 points

---

## Alternative: 3 Features (Simplified)

If you want to reduce complexity, you could combine features:

### **Option: Merge RAG + ChatKit = "ai-assistant" feature**

**Pros**:
- Only 3 features total (textbook, ai-assistant, personalization)
- Fewer spec/plan/tasks files to manage
- Simpler dependency chain

**Cons**:
- Less modular (RAG and ChatKit are distinct concerns)
- Harder to track completion (single large tasks.md)
- Not following SDD modularity principles

**Verdict**: ❌ Not recommended. Keep features separate for clarity.

---

## Final Recommendation

### **Create 4 Features** ✅

**Reasons**:
1. **Modularity**: Each feature is a clear, testable unit
2. **Dependencies**: Linear dependency chain is easy to follow
3. **SDD Compliance**: Each feature gets proper spec/plan/tasks
4. **Parallel Planning**: Can run /sp.specify and /sp.plan for all 4 in Day 9-10
5. **Bonus Points**: Feature 4 gets you to 250 points
6. **Manageable**: ~29 hours total with agent assistance

**Features**:
1. `textbook` (50 pts, ~12h)
2. `rag-pipeline` (25 pts, ~5h)
3. `chatkit-bot` (25 pts, ~5h)
4. `personalization` (+100 pts, ~7h)

**Plus**: Reusable intelligence already complete (+50 pts)

---

## Quick Decision Matrix

**If you have 7 full days**: Do all 4 features (250 points)
**If you have 5-6 days**: Do 3 features, skip personalization (150 points)
**If you have <5 days**: Focus on quality over quantity (100 points + polish)

---

**Which path do you want to take?**
- **Path A**: All 4 features (250 points) - Recommended
- **Path B**: 3 features only (150 points) - Minimum viable
- **Path C**: Something else?
