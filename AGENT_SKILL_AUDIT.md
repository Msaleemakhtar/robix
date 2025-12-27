# Agent & Skill Format Audit Report
**Date**: 2025-12-28
**Project**: RobIX - Physical AI & Humanoid Robotics Platform

## Executive Summary

Audit of agents and skills against official Claude Code documentation with specific focus on format compliance and optimization for "Option C: Create additional intelligence".

**Status**: ✅ **COMPLIANT** with official spec - Minor optimizations recommended

---

## Official Format Requirements

### AGENT.md Format

**Location** (both supported):
- Flat file: `.claude/agents/agent-name.md` ← **RECOMMENDED** (simpler)
- Directory: `.claude/agents/agent-name/AGENT.md` ← **CURRENT**

**Required Frontmatter**:
```yaml
---
name: agent-name
description: "When should Claude use this agent"
---
```

**Optional Frontmatter**:
```yaml
tools: Read, Write, Edit  # Comma-separated, inherits all if omitted
model: sonnet  # sonnet|opus|haiku|inherit
permissionMode: default  # default|acceptEdits|bypassPermissions|plan|ignore
skills: skill1, skill2  # Auto-load these skills
```

**System Prompt**: Markdown body after frontmatter

---

### SKILL.md Format

**Location**:
- Always: `.claude/skills/skill-name/SKILL.md` (directory structure required for assets/references)

**Required Frontmatter**:
```yaml
---
name: skill-name  # Must match directory, max 64 chars
description: "..."  # Max 1024 chars, MUST include "Use when:" keywords
---
```

**Optional Frontmatter**:
```yaml
allowed-tools: Read, Grep  # Restrict tool access when skill active
model: haiku  # Use specific model for this skill
```

---

## Current Structure Audit

### File Structure
```
.claude/
├── agents/
│   ├── chatkit-integration-agent/
│   │   └── AGENT.md  ← Directory format
│   ├── content-implementer/
│   │   └── AGENT.md  ← Directory format
│   ├── constitution-writer/
│   │   └── AGENT.md
│   ├── personalization-agent/
│   │   └── AGENT.md
│   └── rag-ingestion-agent/
│       └── AGENT.md
│
└── skills/
    ├── better-auth-setup/
    │   └── SKILL.md
    ├── chatkit-docusaurus-integrator/
    │   └── SKILL.md
    ├── content-hardware-classifier/
    │   └── SKILL.md
    ├── deployment-orchestrator/
    │   └── SKILL.md
    ├── lesson-generator/
    │   └── SKILL.md
    ├── rag-pipeline-configurator/
    │   └── SKILL.md
    └── spec-writer-physical-ai/
        └── SKILL.md
```

**Observation**: You're using directory format for agents. Official docs state both are supported, but **flat file is simpler**.

**Recommendation**: Convert to flat format (optional - both work):
```bash
# Convert directory format to flat file
mv .claude/agents/content-implementer/AGENT.md .claude/agents/content-implementer.md
rm -rf .claude/agents/content-implementer/
```

---

## Format Compliance Analysis

### ✅ What's Correct

1. **Required Fields Present**: All agents/skills have `name` and `description` ✅
2. **Naming Consistency**: Names match directories/files ✅
3. **Excellent Descriptions**: Skills include detailed "Use when:" sections ✅
4. **Progressive Disclosure**: Skills reference external knowledge files ✅
5. **System Prompts**: Agents have comprehensive system prompts ✅

### ⚠️ Missing Official Optional Fields

#### Agents Missing:
```yaml
# ❌ None of your agents use these official fields:
skills: lesson-generator, content-hardware-classifier  # Auto-load skills
model: sonnet  # Specify model
tools: Read, Write, Edit  # Restrict tool access
permissionMode: default  # Permission handling
```

#### Skills Missing:
```yaml
# ❌ Skills don't use these official fields:
allowed-tools: Read, Grep  # Restrict tools during skill execution
model: haiku  # Use faster/cheaper model for simple skills
```

#### Custom Metadata (Non-Standard but Useful):
```yaml
# ✅ These are YOUR custom fields (not in official spec, but harmless):
type: agent  # Documentation
autonomy: high  # Team coordination
decision_points: 8  # Complexity metric
uses_skills: [...]  # Dependency tracking
uses_knowledge: [...]  # Knowledge dependencies
```

**Verdict**: Custom fields are **IGNORED** by Claude but provide team value → **KEEP THEM**

---

## Recommended Corrections

### Priority 1: Add Official Optional Fields

#### Agent Format Template (Enhanced)
```yaml
---
name: content-implementer
description: "Autonomous lesson writer for Physical AI and robotics education. Generates complete lesson MDX files with frontmatter, pedagogical layering (L1/L2/L3), code examples, exercises, and hardware-tier awareness. Use when: (1) Creating new lesson content for ROS 2, robotics, simulation, or Physical AI topics, (2) User requests lesson on specific robotics concept with target audience, (3) Converting rough content into structured educational format."
# ✅ ADD THESE:
model: sonnet  # Complex writing needs sonnet
skills: lesson-generator, content-hardware-classifier  # Auto-load
tools: Read, Write, Edit, Glob, Grep  # No Bash (file ops only)
# Custom metadata (keep for docs):
type: agent
autonomy: high
decision_points: 8
uses_knowledge:
  - knowledge/physical-ai/vocabulary.md
  - knowledge/pedagogy/learning-layers.md
---
```

#### Skill Format Template (Enhanced)
```yaml
---
name: content-hardware-classifier
description: "Analyze lesson content or user requirements and assign appropriate hardware tier classification (1-4) based on equipment requirements, simulation tools, deployment targets, and accessibility constraints. Use when: (1) Creating or reviewing lesson content that needs hardware tier assignment, (2) User describes technical requirements and you need to determine minimum hardware, (3) Validating that lesson frontmatter hardware_tier field matches actual content."
# ✅ ADD THESE:
model: haiku  # Simple classification = fast model
allowed-tools: Read, Grep  # Read-only, no edits
---
```

---

### Priority 2: Simplify Agent File Structure (Optional)

**Current**:
```
.claude/agents/content-implementer/AGENT.md
```

**Recommended**:
```
.claude/agents/content-implementer.md
```

**Benefits**:
- Simpler directory structure
- Easier to navigate
- Matches official examples
- No functional difference

**Migration Script**:
```bash
#!/bin/bash
# Flatten agent directory structure

for dir in .claude/agents/*/; do
  agent_name=$(basename "$dir")
  if [ -f "${dir}AGENT.md" ]; then
    mv "${dir}AGENT.md" ".claude/agents/${agent_name}.md"
    rm -rf "$dir"
    echo "Converted: $agent_name"
  fi
done
```

---

### Priority 3: Enhance Descriptions with "Use when:"

#### content-implementer (Agent)
**Current**:
```yaml
description: "Autonomous lesson writer for Physical AI and robotics education. Generates complete lesson MDX files with frontmatter, pedagogical layering (L1/L2/L3), code examples, exercises, and hardware-tier awareness."
```

**Enhanced**:
```yaml
description: "Autonomous lesson writer for Physical AI and robotics education. Generates complete lesson MDX files with frontmatter, pedagogical layering (L1/L2/L3), code examples, exercises, and hardware-tier awareness. Use when: (1) Creating new lesson content for ROS 2, robotics, simulation, or Physical AI topics, (2) User requests lesson on specific robotics concept with target audience, (3) Converting rough content into structured educational format, (4) Ensuring lessons follow frontmatter schema and learning-layer methodology."
```

**Why**: Explicit "Use when:" helps Claude's semantic matching trigger the agent correctly.

---

#### chatkit-integration-agent (Agent)
**Current**:
```yaml
description: "Autonomous ChatKit full-stack integrator. Implements ChatKit widget in Docusaurus frontend, ChatKit server in FastAPI backend, RAG search tool, user context injection, streaming responses, and source citations."
```

**Enhanced**:
```yaml
description: "Autonomous ChatKit full-stack integrator. Implements ChatKit widget in Docusaurus frontend, ChatKit server in FastAPI backend, RAG search tool, user context injection, streaming responses, and source citations. Use when: (1) Integrating OpenAI ChatKit into Docusaurus site, (2) Building RAG-powered chatbot for educational content, (3) Setting up streaming chat responses from FastAPI, (4) Implementing context-aware Q&A with user profiling, (5) Adding source citations to chatbot answers."
```

---

## Option C: New Intelligence Recommendations

Based on the plan file's "Option C: Create additional intelligence", here are prioritized additions:

### New Skills (Testing & Optimization Focus)

#### 1. **testing-validator** (High Priority)
```yaml
---
name: testing-validator
description: "Validate ROS 2 nodes, RAG search quality, and Docusaurus builds with automated testing. Use when: (1) Creating pytest tests for ROS 2 packages, (2) Validating RAG search returns relevant results, (3) Testing Docusaurus build process, (4) Setting up GitHub Actions CI/CD workflows, (5) Creating integration tests for ChatKit server."
model: haiku  # Test validation = simple task
allowed-tools: Read, Bash, Grep  # Read code, run tests
---
```

**Assets**:
- `references/pytest-ros2-patterns.md`
- `references/rag-test-fixtures.md`
- `scripts/validate_search.py`

---

#### 2. **performance-tuner** (Medium Priority)
```yaml
---
name: performance-tuner
description: "Optimize RAG search performance, chunk sizing, embedding selection, and Qdrant query efficiency. Use when: (1) RAG search responses are slow (>2s), (2) Qdrant storage costs are too high, (3) Search relevance scores are low (<0.7), (4) Need to tune chunk size for better context, (5) Optimizing embedding model selection."
model: sonnet  # Complex optimization decisions
allowed-tools: Read, Grep  # Analysis only, no auto-edits
---
```

**Assets**:
- `references/chunk-size-optimization.md`
- `references/embedding-comparison.md`
- `scripts/benchmark_search.py`

---

#### 3. **error-diagnostician** (Medium Priority)
```yaml
---
name: error-diagnostician
description: "Diagnose and fix common errors in ROS 2, Docusaurus, RAG pipelines, and ChatKit integration. Use when: (1) ROS 2 node crashes or fails to start, (2) Docusaurus build errors occur, (3) Qdrant connection fails, (4) ChatKit widget doesn't load, (5) RAG search returns no results, (6) Debugging import errors or dependency issues."
model: sonnet  # Root cause analysis needs reasoning
allowed-tools: Read, Bash, Grep  # Read logs, run diagnostics
---
```

**Assets**:
- `references/error-catalog.md` (common errors + solutions)
- `references/debugging-workflows.md`
- `scripts/diagnose_error.py`

---

### New Agents (Autonomous Execution)

#### 1. **test-automation-agent** (High Priority)
```yaml
---
name: test-automation-agent
description: "Autonomous test suite generator for ROS 2 nodes, RAG pipelines, and Docusaurus builds. Creates pytest tests, integration tests, and CI/CD workflows. Use when: (1) Need to add test coverage to existing code, (2) Setting up automated testing for new features, (3) Creating GitHub Actions workflows, (4) Validating lesson content meets quality standards."
model: sonnet
skills: testing-validator
tools: Read, Write, Edit, Bash
type: agent
autonomy: high
decision_points: 6
---
```

**Workflow**:
1. Analyze codebase → Identify test gaps
2. Generate pytest fixtures
3. Write test cases (unit + integration)
4. Create GitHub Actions workflow
5. Run tests → Report coverage

---

#### 2. **optimization-agent** (Medium Priority)
```yaml
---
name: optimization-agent
description: "Autonomous performance optimizer for RAG search, Qdrant queries, and Docusaurus builds. Analyzes bottlenecks and implements improvements. Use when: (1) Application performance is degraded, (2) RAG search is slow, (3) Build times are too long, (4) Storage costs need reduction, (5) Search relevance needs improvement."
model: opus  # Complex optimization needs best reasoning
skills: performance-tuner, testing-validator
tools: Read, Write, Edit, Bash, Grep
type: agent
autonomy: medium  # Should ask before major changes
decision_points: 8
---
```

**Workflow**:
1. Benchmark current performance
2. Identify bottlenecks (profiling)
3. Propose optimization strategies
4. Implement optimizations (with approval)
5. Re-benchmark → Validate improvements

---

#### 3. **troubleshooter-agent** (Low Priority - Human better at this)
```yaml
---
name: troubleshooter-agent
description: "Autonomous error recovery agent for ROS 2, RAG, Docusaurus, and ChatKit failures. Analyzes logs, identifies root causes, and applies fixes. Use when: (1) System is broken and needs emergency recovery, (2) Multiple errors need investigation, (3) Root cause is unclear from error messages, (4) Need to apply known fixes from error catalog."
model: sonnet
skills: error-diagnostician
tools: Read, Write, Edit, Bash, Grep
type: agent
autonomy: medium  # Ask before applying fixes
decision_points: 7
---
```

**Workflow**:
1. Read error logs
2. Search error catalog for known issues
3. Propose fix (with explanation)
4. Apply fix (if approved)
5. Verify error resolved

---

## Implementation Plan

### Phase 1: Fix Existing Agents/Skills (2-3 hours)

```bash
# 1. Add official optional fields to all agents
# Files to update:
- .claude/agents/content-implementer/AGENT.md (add: model, skills, tools)
- .claude/agents/chatkit-integration-agent/AGENT.md (add: model, skills, tools)
- .claude/agents/rag-ingestion-agent/AGENT.md (add: model, skills, tools)
- .claude/agents/personalization-agent/AGENT.md (add: model, skills, tools)
- .claude/agents/constitution-writer/AGENT.md (add: model, tools)

# 2. Add optional fields to skills
- .claude/skills/content-hardware-classifier/SKILL.md (add: model=haiku, allowed-tools)
- .claude/skills/spec-writer-physical-ai/SKILL.md (add: allowed-tools=Read,Grep,Glob)

# 3. Optional: Flatten agent directory structure
bash scripts/flatten-agents.sh  # See migration script above

# 4. Enhance descriptions with "Use when:" keywords
# Priority: content-implementer, chatkit-integration-agent
```

---

### Phase 2: Create New Intelligence (8-10 hours)

**Week 1 Focus: Testing & Validation**

1. **testing-validator skill** (3 hours)
   - Create references/pytest-ros2-patterns.md
   - Create references/rag-test-fixtures.md
   - Write scripts/validate_search.py
   - Write SKILL.md with decision framework

2. **test-automation-agent** (2 hours)
   - Write system prompt
   - Define decision framework (6 decision points)
   - Create usage examples
   - Test with sample ROS 2 package

**Week 2 Focus: Optimization**

3. **performance-tuner skill** (3 hours)
   - Create references/chunk-size-optimization.md
   - Create references/embedding-comparison.md
   - Write scripts/benchmark_search.py
   - Write SKILL.md

4. **optimization-agent** (2 hours)
   - Write system prompt
   - Define optimization workflow
   - Test with slow RAG search scenario

**Optional (if time permits)**:

5. **error-diagnostician skill** (3 hours)
6. **troubleshooter-agent** (2 hours)

---

### Phase 3: Validation (1-2 hours)

1. Test all new skills/agents with real scenarios
2. Measure triggering accuracy (>90% target)
3. Validate custom metadata is preserved
4. Update constitution.md with new patterns
5. Document skill/agent dependency graph

---

## Success Criteria

### Compliance
- ✅ All agents have official optional fields (`model`, `skills`, `tools`)
- ✅ Read-only skills have `allowed-tools` restrictions
- ✅ All agents/skills have enhanced descriptions with "Use when:"
- ✅ Custom metadata preserved (team value)

### Intelligence Growth
- ✅ 10+ skills (currently 7, add 3)
- ✅ 8+ agents (currently 5, add 3)
- ✅ Focus on testing, optimization, error recovery (Option C)

### Quality
- ✅ Agent triggering accuracy >90%
- ✅ Skills reference appropriate knowledge files
- ✅ All code examples tested
- ✅ PHRs created for all new intelligence

---

## Immediate Next Steps

1. **Start with Phase 1** (2-3 hours):
   - Add official fields to existing agents/skills
   - Test triggering with sample prompts

2. **Then Phase 2** (prioritize testing):
   - Create **testing-validator** skill
   - Create **test-automation-agent**

3. **Measure Impact**:
   - Before: 7 skills, 5 agents
   - After Phase 1: Same count, better format
   - After Phase 2: 10 skills, 8 agents, +30% intelligence coverage

---

## Appendix: Tool Names Reference

For `tools:` and `allowed-tools:` fields:

```yaml
# File operations
Read, Write, Edit, Glob, Grep

# System operations
Bash

# Agent operations
Task, TaskOutput, KillShell

# User interaction
AskUserQuestion, TodoWrite

# Web operations
WebFetch, WebSearch

# Skill operations
Skill

# Jupyter notebooks
NotebookEdit
```

---

## Conclusion

**Current Status**: ✅ Your agents/skills are compliant with official Claude Code specs. Custom metadata adds team value without interfering with functionality.

**Immediate Action**: Add official optional fields (`model`, `skills`, `tools`) to all agents and skills.

**Option C Recommendation**: Prioritize **testing-validator** skill and **test-automation-agent** first (high ROI for quality assurance).

**Expected Outcome**: Better triggering, appropriate model usage, tool restrictions, and 3 new capabilities for testing/optimization/error-recovery.
