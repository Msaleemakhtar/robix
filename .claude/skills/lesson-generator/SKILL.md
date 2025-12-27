---
name: lesson-generator
description: "Generate structured lessons for Physical AI and robotics education with proper frontmatter, hardware-tier awareness, proficiency-level targeting, and pedagogical layering (L1/L2/L3). Use when: (1) Creating new lesson content for ROS 2, robotics, simulation, or Physical AI topics, (2) User requests lesson on specific robotics concept with target audience, (3) Converting rough content into structured educational format, (4) Ensuring lessons follow frontmatter schema and learning-layer methodology, (5) Need to classify lesson by hardware tier or proficiency level."
---

# Lesson Generator

## Overview

Generate comprehensive, structured lessons for Physical AI and robotics education that follow established pedagogical frameworks and metadata standards.

Each lesson is tailored to:
- **Hardware tier** (1-4): Laptop → RTX GPU → Jetson → Physical Robot
- **Proficiency level** (A1-C2): Beginner → Professional
- **Learning layer** (L1-L4): Intuition → Doing → Theory → Orchestration

## Workflow Decision Tree

```
START: User requests lesson content
│
├─ Is hardware tier specified?
│  ├─ Yes → Note tier (1-4)
│  └─ No → ASK: "What hardware will students have?" or default to Tier 1
│
├─ Is proficiency level specified?
│  ├─ Yes → Note level (A1-C2)
│  └─ No → ASK: "What's the student's background?" or infer from topic complexity
│
├─ Are learning objectives clear?
│  ├─ Yes → Proceed to Step 2
│  └─ No → ASK: "What should students be able to DO after this lesson?"
│
└─ Proceed to: Step 1 (Gather Context)
```

## Step 1: Gather Context

Before writing lesson content, collect essential information through targeted questions.

### Required Context

**Hardware Tier** (See: `knowledge/hardware-tiers/tier-definitions.md`)
- Tier 1: Laptop only (cloud/browser simulation)
- Tier 2: RTX GPU (local simulation)
- Tier 3: Jetson (edge AI deployment)
- Tier 4: Physical robot (real hardware)

**Question**: "What hardware tier should this lesson target? (1=Laptop, 2=RTX GPU, 3=Jetson, 4=Robot)"

---

**Proficiency Level** (See: `knowledge/pedagogy/proficiency-levels.md`)
- A1: Absolute beginner (3-5 concepts, 5-15 lines code)
- A2: Beginner (5-7 concepts, 15-30 lines code)
- B1: Intermediate (7-10 concepts, 30-60 lines code)
- B2: Upper intermediate (10-15 concepts, 60-120 lines code)
- C1: Advanced (15-20 concepts, 120-250 lines code)
- C2: Professional (no limits)

**Question**: "What proficiency level? (A1=Absolute Beginner, B1=Intermediate, C1=Advanced)"

---

**Learning Objectives**
- Must be specific, measurable, action-oriented
- 3-5 objectives per lesson
- Use verbs: "create", "implement", "explain", "debug", "deploy"

**Question**: "What should students be able to DO after completing this lesson?"

### Optional Context

**Module** (affects frontmatter `module` field)
- Options: `ros2`, `gazebo`, `isaac`, `vla`, `humanoid`, `edge-ai`

**Prerequisites** (what students need to know first)

**Estimated Time** (how long to complete)

## Step 2: Structure the Lesson

Use the **3-layer learning framework** (See: `knowledge/pedagogy/learning-layers.md`)

### Layer Progression

**L1: Intuition (Why This Matters)**
- 2-3 paragraphs explaining relevance and real-world applications
- Build mental model before code
- Use analogies to familiar concepts
- Answer: "Why should I care about this?"

**L2: Doing (How to Implement)**
- Step-by-step implementation with code examples
- Hardware-specific setup instructions
- Verification steps and success criteria
- Common pitfalls and solutions
- Answer: "How do I actually use this?"

**L3: Theory (How It Works)**
- Deeper technical explanation (OPTIONAL for A1-A2, REQUIRED for B1+)
- Architecture, algorithms, design decisions
- Performance considerations and tradeoffs
- Advanced concepts and further reading
- Answer: "What's happening under the hood?"

### Template Structure

Use `assets/lesson-template.md` as the starting point. The template includes:
- YAML frontmatter with all required fields
- L1/L2/L3 section headers
- Exercise scaffolding
- Hardware tier alternatives
- Vocabulary review

## Step 3: Write Content

### Frontmatter (YAML)

**Required Fields** (See: `knowledge/technical-standards/frontmatter-schema.md`):

```yaml
---
title: "[Action Verb] + [Concept]"  # e.g., "Creating ROS 2 Publishers"
description: "[One-sentence outcome]"
book_id: "physical-ai-robotics"
module: "ros2"  # ros2 | gazebo | isaac | vla | humanoid | edge-ai
chapter: 1  # 0-20
lesson: 1  # 0-15
hardware_tier: 1  # 1-4
proficiency_level: "A1"  # A1, A2, B1, B2, C1, C2
layer: "L1"  # L1, L2, L3, L4
learning_objectives:
  - "[Specific objective 1]"
  - "[Specific objective 2]"
prerequisites:
  - "[Prior lesson or knowledge]"
estimated_time: "30-45 minutes"
---
```

**Field Selection Rules**:
- `hardware_tier`: Choose lowest tier that can accomplish learning objectives
  - Default to Tier 1 when possible (universal access)
  - Use Tier 2 only if GPU simulation required
  - Use Tier 3 for edge AI deployment
  - Use Tier 4 for physical robot validation
- `proficiency_level`: Match to cognitive load (concept count + code complexity)
- `layer`: Use L1 for new concepts, L2 for hands-on skills, L3 for advanced theory, L4 for system orchestration

### L1: Intuition Section

**Purpose**: Build conceptual understanding before technical details

**Structure**:
1. **The Big Picture** (2-3 paragraphs)
   - Connect to real-world robotics applications
   - Explain why this matters in Physical AI
   - Reference industry use cases

2. **Mental Model**
   - Define core concept in plain language
   - Provide analogy to everyday experience
   - Use diagrams if helpful (not required)

3. **When to Use This**
   - Scenarios where this knowledge applies
   - Help students recognize when they need this tool

**Writing Guidelines**:
- No code in L1 (conceptual only)
- Use accessible language (avoid jargon or define terms immediately)
- Reference `knowledge/physical-ai/vocabulary.md` for term consistency

### L2: Doing Section

**Purpose**: Hands-on implementation with clear steps

**Structure**:
1. **Setup**
   - Hardware/software requirements
   - Provide alternatives for EACH tier:
     ```markdown
     **For Tier 1 (Laptop Only)**:
     - [Cloud-based or MockROS alternative]

     **For Tier 2 (RTX GPU)**:
     - [Local simulation setup]
     ```

2. **Step-by-Step Implementation**
   - 3-7 steps maximum (more overwhelms beginners)
   - Each step: instruction + code + explanation
   - Code block length rules (See: `proficiency-levels.md`):
     - A1-A2: 5-30 lines
     - B1-B2: 30-120 lines
     - C1-C2: 120+ lines

3. **Verification**
   - How to test that it works
   - Expected output (screenshots or terminal output)
   - Success criteria checklist

4. **Common Pitfalls**
   - 2-3 frequent errors with solutions
   - Debugging tips

**Code Standards**:
- Use ROS 2 Humble syntax (See: `knowledge/physical-ai/ros2-concepts.md`)
- Include inline comments explaining WHY, not just WHAT
- Follow naming conventions from `ros2-concepts.md`
- Test all code before including (no untested examples)

### L3: Theory Section

**When to Include**:
- **OPTIONAL** for A1-A2 (may confuse beginners)
- **REQUIRED** for B1+ (students expect depth)

**Structure**:
1. **Under the Hood**
   - Architecture diagram or explanation
   - Data flow and component interactions
   - Reference `ros2-concepts.md` for ROS 2 architecture details

2. **Advanced Concepts** (B2-C2 only)
   - Performance analysis (computational complexity, resource usage)
   - Design tradeoffs and alternatives
   - Research paper references

3. **Further Reading**
   - Links to official ROS 2 docs
   - Research papers (for C1-C2)
   - Related lessons

### Exercises

**Exercise Count**:
- A1-A2: 2 exercises (1 guided, 1 independent)
- B1-B2: 3 exercises (1 guided, 1 independent, 1 extension)
- C1-C2: 3+ exercises (increasing open-endedness)

**Scaffolding Levels**:
- **Guided** (Ex 1): Step-by-step instructions, high scaffolding
- **Independent** (Ex 2): Prompt + hints, moderate scaffolding
- **Extension** (Ex 3): Open-ended challenge, minimal scaffolding

**Always provide solutions** (inline or in separate file)

### Vocabulary Review

List 5-10 key terms introduced in the lesson. Link to `knowledge/physical-ai/vocabulary.md` for definitions.

Format:
```markdown
- **[Term]**: [One-sentence definition]
```

## Step 4: Validate

Before considering the lesson complete, verify:

### Frontmatter Validation
- [ ] All required fields present (title, description, book_id, module, chapter, lesson, hardware_tier, proficiency_level, layer, learning_objectives)
- [ ] `hardware_tier` matches content (e.g., if using Isaac Sim, tier must be 2+)
- [ ] `proficiency_level` matches concept count and code complexity (See: `proficiency-levels.md`)
- [ ] `learning_objectives` are specific and measurable (use action verbs)
- [ ] `module` is valid enum value

### Content Validation
- [ ] L1 section exists and explains WHY (no code, conceptual only)
- [ ] L2 section exists with step-by-step implementation
- [ ] L3 section exists IF proficiency is B1+ (optional for A1-A2)
- [ ] Hardware tier alternatives provided for Tier 1 students (universal access principle)
- [ ] All code examples tested and working
- [ ] Exercises include solutions
- [ ] Vocabulary review links to `vocabulary.md`

### Consistency Checks
- [ ] Terminology matches `vocabulary.md`
- [ ] ROS 2 code follows conventions from `ros2-concepts.md`
- [ ] Simulation tool references match `simulation-tools.md` recommendations
- [ ] Lesson structure matches `lesson-template.md`

## Principles

1. **Universal Access First**: Every lesson MUST provide Tier 1 alternative (laptop-only path)
2. **Proficiency-Appropriate Complexity**: Match concept count and code length to proficiency level
3. **Layer Progression**: Always L1 (why) → L2 (how) → L3 (theory)
4. **Testable Objectives**: Learning objectives must be specific, measurable, achievable
5. **Terminology Consistency**: Use terms from `vocabulary.md` consistently
6. **Hardware Awareness**: Acknowledge and provide paths for all hardware tiers
7. **No Untested Code**: Every code example must be verified before inclusion
8. **Solution Transparency**: Always provide exercise solutions (learning tool, not assessment)

## Knowledge References

This skill references the following knowledge artifacts (relative paths from project root):

- `knowledge/hardware-tiers/tier-definitions.md` - Hardware tier descriptions
- `knowledge/pedagogy/learning-layers.md` - L1/L2/L3/L4 framework
- `knowledge/pedagogy/proficiency-levels.md` - A1-C2 complexity mapping
- `knowledge/technical-standards/frontmatter-schema.md` - YAML frontmatter spec
- `knowledge/physical-ai/vocabulary.md` - Term definitions
- `knowledge/physical-ai/ros2-concepts.md` - ROS 2 architecture and best practices
- `knowledge/physical-ai/simulation-tools.md` - Gazebo/Isaac/Unity comparison

Read these files as needed to ensure lesson accuracy and consistency.

## Example Usage

**User**: "Create a lesson on ROS 2 publishers for absolute beginners with only a laptop"

**Assistant**:
1. Gather context:
   - Hardware tier: 1 (laptop only)
   - Proficiency: A1 (absolute beginner)
   - Learning objectives:
     - Create a basic ROS 2 publisher node
     - Publish messages to a topic
     - Verify message transmission with command-line tools
   - Module: ros2
   - Layer: L1 (new concept introduction)

2. Structure:
   - L1: Explain pub/sub pattern (analogy: YouTube channel)
   - L2: Create simple String publisher (MockROS or cloud Gazebo)
   - L3: Skip (A1 doesn't need architecture deep dive)

3. Write content:
   - Frontmatter: `hardware_tier: 1`, `proficiency_level: "A1"`, `layer: "L1"`
   - L1: "Why publishers?" → Real-world robot coordination
   - L2: 5-step implementation (15 lines of code)
   - Exercises: 2 (guided + independent)

4. Validate:
   - Tier 1 path exists ✅ (MockROS example provided)
   - Code complexity matches A1 ✅ (5 concepts, 15 lines)
   - Terminology consistent ✅ (checked against vocabulary.md)

**Result**: Complete lesson file ready for RAG ingestion and student use.
