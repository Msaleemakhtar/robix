# Quick Action Guide: Agent & Skill Format Corrections

## What Changed - Before/After Comparison

### Agent Frontmatter (content-implementer example)

**BEFORE**:
```yaml
---
name: content-implementer
type: agent
description: Autonomous lesson writer for Physical AI and robotics education. Generates complete lesson MDX files with frontmatter, pedagogical layering (L1/L2/L3), code examples, exercises, and hardware-tier awareness.
autonomy: high
decision_points: 8
uses_skills:
  - lesson-generator
  - content-hardware-classifier
uses_knowledge:
  - knowledge/physical-ai/vocabulary.md
  - knowledge/pedagogy/learning-layers.md
---
```

**AFTER**:
```yaml
---
name: content-implementer
description: "Autonomous lesson writer for Physical AI and robotics education. Generates complete lesson MDX files with frontmatter, pedagogical layering (L1/L2/L3), code examples, exercises, and hardware-tier awareness. Use when: (1) Creating new lesson content for ROS 2, robotics, simulation, or Physical AI topics, (2) User requests lesson on specific robotics concept with target audience, (3) Converting rough content into structured educational format."
# ✅ OFFICIAL OPTIONAL FIELDS (added):
model: sonnet  # Complex lesson writing needs high-quality reasoning
skills: lesson-generator, content-hardware-classifier  # Auto-load these skills
tools: Read, Write, Edit, Glob, Grep  # File operations only (no Bash)
# Custom metadata (keep for team documentation):
type: agent
autonomy: high
decision_points: 8
uses_knowledge:
  - knowledge/physical-ai/vocabulary.md
  - knowledge/pedagogy/learning-layers.md
---
```

### Key Changes:
1. ✅ **Enhanced description** with "Use when:" keywords (better triggering)
2. ✅ **Added `model: sonnet`** (explicit model selection)
3. ✅ **Added `skills:`** field (auto-load dependencies)
4. ✅ **Added `tools:`** field (restrict tool access)
5. ✅ **Kept custom metadata** (team documentation value)

---

## Immediate Actions

### Step 1: Update All Agents (30 minutes)

Add these fields to ALL agents:

#### content-implementer
```yaml
description: "...(existing)... Use when: (1) Creating new lesson content, (2) User requests lesson on specific robotics concept, (3) Converting rough content into structured format."
model: sonnet
skills: lesson-generator, content-hardware-classifier
tools: Read, Write, Edit, Glob, Grep
```

#### chatkit-integration-agent
```yaml
description: "...(existing)... Use when: (1) Integrating ChatKit into Docusaurus, (2) Building RAG-powered chatbot, (3) Setting up streaming responses from FastAPI, (4) Implementing context-aware Q&A."
model: sonnet
skills: chatkit-docusaurus-integrator
tools: Read, Write, Edit, Bash, Glob, Grep  # Needs Bash for npm install
```

#### rag-ingestion-agent
```yaml
description: "...(existing)... Use when: (1) Setting up RAG pipeline for new textbook, (2) Implementing Qdrant collection with metadata schema, (3) Creating semantic chunker for lessons, (4) Implementing incremental updates."
model: sonnet
skills: rag-pipeline-configurator
tools: Read, Write, Edit, Bash, Glob
```

#### personalization-agent
```yaml
description: "...(existing)... Use when: (1) Implementing Better-Auth OAuth, (2) Adding user profiling (hardware tier, background), (3) Implementing hardware-aware RAG filtering, (4) Creating personalized responses."
model: sonnet
skills: better-auth-setup, content-hardware-classifier
tools: Read, Write, Edit, Bash, Glob, Grep
```

#### constitution-writer
```yaml
description: "...(existing)... Use when: (1) Creating new project constitution, (2) Updating constitutional principles, (3) Adapting constitution for new project type, (4) Defining governance frameworks."
model: opus  # Constitutional thinking needs best reasoning
tools: Read, Write, Edit, Glob, Grep  # No Bash needed
```

---

### Step 2: Update Key Skills (15 minutes)

Add these fields where beneficial:

#### content-hardware-classifier
```yaml
model: haiku  # Simple classification task
allowed-tools: Read, Grep  # Read-only skill
```

#### spec-writer-physical-ai
```yaml
allowed-tools: Read, Grep, Glob  # Spec writing shouldn't modify files
```

---

### Step 3: Test Triggering (15 minutes)

Test that enhanced descriptions trigger correctly:

```bash
# Test 1: content-implementer
# Prompt: "Create a lesson on ROS2 navigation for beginners"
# Expected: content-implementer agent triggers

# Test 2: chatkit-integration-agent
# Prompt: "Integrate ChatKit chatbot into my Docusaurus site"
# Expected: chatkit-integration-agent triggers

# Test 3: content-hardware-classifier
# Prompt: "What hardware tier should I assign to a lesson about Isaac Sim?"
# Expected: content-hardware-classifier skill triggers
```

---

## Option C: New Intelligence (8-10 hours)

### Priority 1: Testing & Validation (HIGH ROI)

**Create: testing-validator skill** (3 hours)
```yaml
---
name: testing-validator
description: "Validate ROS 2 nodes, RAG search quality, and Docusaurus builds with automated testing. Use when: (1) Creating pytest tests for ROS 2 packages, (2) Validating RAG search returns relevant results, (3) Testing Docusaurus build process, (4) Setting up GitHub Actions CI/CD workflows."
model: haiku  # Simple test validation
allowed-tools: Read, Bash, Grep
---
```

**Create: test-automation-agent** (2 hours)
```yaml
---
name: test-automation-agent
description: "Autonomous test suite generator for ROS 2 nodes, RAG pipelines, and Docusaurus builds. Creates pytest tests, integration tests, and CI/CD workflows."
model: sonnet
skills: testing-validator
tools: Read, Write, Edit, Bash
type: agent
autonomy: high
decision_points: 6
---
```

---

### Priority 2: Performance Optimization (MEDIUM ROI)

**Create: performance-tuner skill** (3 hours)
```yaml
---
name: performance-tuner
description: "Optimize RAG search performance, chunk sizing, embedding selection, and Qdrant query efficiency. Use when: (1) RAG search is slow (>2s), (2) Qdrant storage costs too high, (3) Search relevance low, (4) Need to tune chunk size."
model: sonnet
allowed-tools: Read, Grep
---
```

**Create: optimization-agent** (2 hours)
```yaml
---
name: optimization-agent
description: "Autonomous performance optimizer for RAG pipelines, Docusaurus builds, and ROS 2 nodes. Analyzes bottlenecks and implements improvements."
model: opus  # Complex optimization needs best reasoning
skills: performance-tuner, testing-validator
tools: Read, Write, Edit, Bash, Grep
type: agent
autonomy: medium
decision_points: 8
---
```

---

### Priority 3: Error Recovery (LOW - Optional)

**Create: error-diagnostician skill** (3 hours)
**Create: troubleshooter-agent** (2 hours)

---

## Files to Update

### Agents (5 files)
```
.claude/agents/content-implementer/AGENT.md
.claude/agents/chatkit-integration-agent/AGENT.md
.claude/agents/rag-ingestion-agent/AGENT.md
.claude/agents/personalization-agent/AGENT.md
.claude/agents/constitution-writer/AGENT.md
```

### Skills (2 files)
```
.claude/skills/content-hardware-classifier/SKILL.md
.claude/skills/spec-writer-physical-ai/SKILL.md
```

---

## Validation Checklist

After updates, verify:

- [ ] All agents have `description` with "Use when:" keywords
- [ ] All agents have `model` field (sonnet|opus|haiku)
- [ ] All agents have `skills` field (auto-load dependencies)
- [ ] All agents have `tools` field (restrict access)
- [ ] Read-only skills have `allowed-tools` restriction
- [ ] Simple skills have `model: haiku` for cost optimization
- [ ] Custom metadata preserved (`type`, `autonomy`, `decision_points`)
- [ ] Test prompts trigger correct agents/skills (>90% accuracy)

---

## Expected Outcomes

### After Step 1-3 (1 hour):
- ✅ Better agent/skill triggering (enhanced descriptions)
- ✅ Explicit model control (cost/quality optimization)
- ✅ Tool restrictions (security)
- ✅ Auto-loaded skills (convenience)

### After Option C (8-10 hours):
- ✅ 10 total skills (7 + 3 new)
- ✅ 8 total agents (5 + 3 new)
- ✅ Testing automation capability
- ✅ Performance optimization capability
- ✅ Error recovery capability (optional)

---

## Next Steps

1. **Review** the audit report (`AGENT_SKILL_AUDIT.md`)
2. **Examine** the corrected example (`CORRECTED_EXAMPLE_content-implementer.md`)
3. **Decide**: Update now or later?
   - **Update now**: I can apply corrections to all agents/skills (30-45 min)
   - **Update later**: You apply manually using this guide

4. **Then**: Move to Option C (create new intelligence)

---

## Model Selection Guide

Use this to decide which `model:` to specify:

| Agent/Skill | Model | Reasoning |
|-------------|-------|-----------|
| **content-implementer** | sonnet | Complex lesson writing needs quality |
| **chatkit-integration-agent** | sonnet | Complex full-stack integration |
| **rag-ingestion-agent** | sonnet | RAG pipeline design needs reasoning |
| **personalization-agent** | sonnet | User profiling logic |
| **constitution-writer** | **opus** | Constitutional thinking needs best model |
| **test-automation-agent** | sonnet | Test design needs reasoning |
| **optimization-agent** | **opus** | Performance optimization is complex |
| **content-hardware-classifier** | **haiku** | Simple classification = fast/cheap |
| **testing-validator** | **haiku** | Test validation = simple checks |

**Rule of Thumb**:
- **haiku**: Simple classification, validation, checks
- **sonnet**: Default for most agents/skills (good balance)
- **opus**: Only for constitutional/architectural/optimization tasks

---

## Cost Impact Analysis

### Before (default model for all):
- All agents/skills use default (likely sonnet)
- Cost: ~$0.015 per 1k tokens (input) + $0.075 per 1k tokens (output)

### After (optimized models):
- Simple skills use haiku: ~$0.0008 per 1k input + $0.004 per 1k output (80% cheaper)
- Most agents use sonnet: Same cost
- Critical agents use opus: ~$0.075 per 1k input + $0.30 per 1k output (5x more expensive, but rarely used)

**Expected Savings**: 15-20% overall cost reduction (haiku for simple tasks)

---

## Tools Restriction Benefits

### Before:
- All agents can use ANY tool (Read, Write, Edit, Bash, WebFetch, etc.)

### After:
```yaml
# content-implementer
tools: Read, Write, Edit, Glob, Grep  # ❌ Can't use Bash (safer)

# constitution-writer
tools: Read, Write, Edit, Glob, Grep  # ❌ Can't use Bash (safer)

# content-hardware-classifier (skill)
allowed-tools: Read, Grep  # ❌ Can't write files (read-only)
```

**Security Benefits**:
- Prevent accidental Bash command execution
- Prevent file modifications in read-only skills
- Clear intent (tool restrictions document expected behavior)

---

## Ready to Proceed?

Choose one:

### Option A: Apply Corrections Now
- I'll update all 5 agents + 2 skills in the next 30 minutes
- You review the changes
- We test triggering

### Option B: You Apply Later
- Use this guide to update manually
- I'm available for questions
- Test and let me know results

### Option C: Start Fresh Intelligence
- Skip corrections for now
- Jump straight to creating new skills/agents (Priority 1: testing-validator)

**Recommendation**: Option A (quick fixes now) → Then Option C (new intelligence)
