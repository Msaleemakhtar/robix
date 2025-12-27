# Learning Layers (L1-L4)
## Pedagogical Framework for AI-Native Education

**Version**: 1.0.0
**Last Updated**: 2025-12-27
**Purpose**: Define progressive learning stages for AI-assisted robotics education

---

## Overview

The **4-Layer Teaching Method** structures learning progression from manual mastery to intelligent orchestration. This framework ensures students:
1. Build solid foundations before using AI tools
2. Progress through increasing levels of AI collaboration
3. Create reusable intelligence for future work
4. Orchestrate complex projects using accumulated knowledge

### Core Principle: Foundation Before Automation

Students must **understand concepts manually (L1)** before collaborating with AI (L2), creating reusable patterns (L3), or orchestrating intelligent systems (L4). Skipping layers leads to superficial learning and inability to evaluate AI outputs.

---

## Layer Definitions

### Layer 1 (L1): Manual Foundation
**Goal**: Build mental models through direct hands-on practice

#### When to Use L1
- **New concepts**: Student has never encountered this idea before
- **Foundational skills**: Core knowledge required for all future work
- **Safety-critical content**: Must understand deeply, not rely on AI
- **Debugging capability**: Need to recognize and fix problems independently

#### Characteristics
- **No AI code generation**: Student writes code from scratch
- **Manual workflows**: Step-by-step procedures done by hand
- **Conceptual understanding**: Focus on "why" and "how"
- **Error analysis**: Learn to debug without AI assistance
- **Reference materials**: Documentation, examples, diagrams (not AI chat)

#### Content Structure
1. **Intuition** (Why it matters)
   - Real-world motivation
   - Concrete examples
   - Visual demonstrations

2. **Doing** (How to do it)
   - Step-by-step walkthrough
   - Typed-out code (not copy-paste)
   - Expected outputs and errors

3. **Theory** (How it works)
   - Underlying principles
   - Formal definitions
   - Connections to related concepts

#### Teaching Techniques
- **Guided exercises**: Fill-in-the-blank code
- **Debugging challenges**: Fix broken code manually
- **Conceptual questions**: "What happens if...?"
- **Code reading**: Trace execution by hand
- **Documentation practice**: Read official docs, not summaries

#### Assessment: Ready for L2?
Student can:
- ✅ Explain the concept to someone else
- ✅ Write code from scratch (no AI, minimal reference)
- ✅ Debug common errors independently
- ✅ Evaluate if AI-generated code is correct
- ✅ Recognize when approach is fundamentally wrong

#### Examples
**ROS 2 Publisher-Subscriber** (L1 version):
```python
# Lesson: Creating ROS 2 Nodes (L1)
# Goal: Understand pub-sub pattern manually

# TODO 1: Import rclpy and Node class
# (Student types this, no copy-paste)
import rclpy
from rclpy.node import Node
from std_msgs.msg import String

# TODO 2: Define publisher node
class MinimalPublisher(Node):
    def __init__(self):
        super().__init__('minimal_publisher')
        # TODO 3: Create publisher
        self.publisher_ = self.create_publisher(String, 'topic', 10)
        # TODO 4: Create timer (1 Hz)
        self.timer = self.create_timer(1.0, self.timer_callback)

    def timer_callback(self):
        # TODO 5: Publish message
        msg = String()
        msg.data = 'Hello ROS 2'
        self.publisher_.publish(msg)
        self.get_logger().info(f'Publishing: {msg.data}')

# Student must type every line themselves
# Debugging practice: Intentionally introduce errors, student fixes
```

**Debugging Exercise** (L1):
```python
# This code has 3 bugs. Find and fix them WITHOUT AI help.
# Use documentation: https://docs.ros.org/

import rclpy
from rclpy.node import Node

class BuggyNode(Node):
    def __init__(self):
        super().__init__('buggy_node')
        self.pub = self.create_publisher(String, 'topic', 10)  # Bug 1: Missing import
        self.create_timer(1.0, self.callback)  # Bug 2: Wrong method name

    def callback(self):
        msg = String()
        msg.data = 'Test'
        self.publisher.publish(msg)  # Bug 3: Wrong attribute name
```

---

### Layer 2 (L2): AI Collaboration
**Goal**: Partner with AI tools to accelerate development while maintaining critical evaluation

#### When to Use L2
- **Concept mastered in L1**: Student has manual proficiency
- **Repetitive coding**: Boilerplate, common patterns
- **Debugging assistance**: AI helps diagnose complex issues
- **Code refactoring**: Improve existing code structure
- **Documentation generation**: Auto-generate docstrings, comments

#### Three Roles Framework

**1. AI as Teacher** (Student learns from AI)
- Ask AI to explain concepts
- Request step-by-step breakdowns
- Compare AI explanation to manual understanding
- **Critical**: Verify AI's explanation against L1 knowledge

Example:
```
Student: "Explain how ROS 2 QoS policies affect message delivery"
AI: [Detailed explanation]
Student: [Verifies against manual experience, asks follow-up questions]
```

**2. AI as Student** (Student teaches AI context)
- Provide project context to AI
- Specify requirements and constraints
- Guide AI toward correct solution
- **Critical**: Student must know correct answer to evaluate AI

Example:
```
Student: "I'm building a robot navigation system. I need a node that:
1. Subscribes to /scan (LaserScan)
2. Publishes to /cmd_vel (Twist)
3. Uses simple obstacle avoidance (stop if obstacle within 0.5m)
Generate this node."

AI: [Generates code]
Student: [Reviews code, verifies logic matches requirements]
```

**3. AI as Co-Worker** (Collaborative problem-solving)
- Pair programming with AI
- Iterate on design together
- AI suggests approaches, student evaluates
- **Critical**: Student drives direction, AI assists

Example:
```
Student: "My node is publishing but subscriber isn't receiving. Help debug."
AI: "Let's check: 1) Topic names match? 2) QoS compatibility? 3) Nodes running?"
Student: [Tests each suggestion, reports findings]
AI: [Narrows down issue based on feedback]
```

#### Content Structure
1. **Manual Foundation Review**: Quick recap of L1 concepts
2. **AI Integration**: Introduce AI tools for this task
3. **Guided Collaboration**: Teacher role → Student role → Co-worker role
4. **Critical Evaluation**: How to verify AI outputs
5. **Practice**: Student uses AI to solve new variations

#### Teaching Techniques
- **AI-assisted coding**: Use GitHub Copilot, ChatGPT, Claude
- **Prompt engineering**: Teach effective AI prompts
- **Code review**: Compare AI-generated vs manual approaches
- **Debugging with AI**: Use AI to diagnose, student verifies
- **Refactoring practice**: AI suggests improvements, student evaluates

#### Assessment: Ready for L3?
Student can:
- ✅ Use AI productively without losing understanding
- ✅ Detect when AI makes mistakes
- ✅ Guide AI toward better solutions
- ✅ Explain why AI-generated code works
- ✅ Notice recurring patterns (candidates for skills)

#### Examples

**AI as Teacher** (L2):
```markdown
## Lesson: Advanced ROS 2 QoS (L2)

### Setup
You learned basic pub-sub in L1. Now use AI to understand advanced QoS.

### Activity 1: Learn from AI

Ask AI:
> "Explain ROS 2 QoS policies: Reliability, Durability, History.
> Give examples when to use RELIABLE vs BEST_EFFORT."

**Your task**:
1. Read AI's explanation
2. Cross-check with official docs: [link]
3. Identify any errors in AI's response
4. Ask follow-up questions to clarify

**Expected outcome**: You can explain QoS to a peer
```

**AI as Student** (L2):
```markdown
### Activity 2: Teach AI Your Context

**Scenario**: You're building underwater robot navigation

Tell AI your constraints:
> "I need a ROS 2 navigation node for underwater robot.
> Constraints:
> - Communication is unreliable (acoustic modem)
> - Latency: 100-500ms
> - Bandwidth: 1 kbps
> - Must work with intermittent connection
>
> What QoS settings should I use? Explain trade-offs."

**Your task**:
1. Evaluate AI's suggestions
2. Test in simulation (from L1 knowledge)
3. Iterate with AI based on results
```

**AI as Co-Worker** (L2):
```markdown
### Activity 3: Collaborative Debugging

You have this broken node:
[Show buggy code with subtle error]

**Workflow**:
1. Run the node, observe error
2. Ask AI: "Here's my code and error. What's wrong?"
3. AI suggests 3 possible causes
4. You test each one (you know how from L1)
5. Report findings back to AI
6. AI narrows down to root cause
7. You fix it (manually, to verify understanding)

**Reflection**: Could you have found this without AI? How did AI accelerate?
```

---

### Layer 3 (L3): Intelligence Creation
**Goal**: Harvest reusable patterns into skills and agents for future projects

#### When to Use L3
- **Pattern recurs 2+ times**: Same workflow in multiple contexts
- **5+ decision points**: Complex enough to benefit from guidance
- **Cross-project value**: Useful beyond current project
- **Teaching opportunity**: Others would benefit from this pattern
- **Standardization need**: Ensure consistency across uses

#### Intelligence Types

**1. Skills** (2-4 decision points)
- Structured guidance documents
- **Persona + Questions + Principles** pattern
- Activated when user triggers specific task
- Examples: lesson-generator, content-hardware-classifier

**2. Agents** (5+ decision points)
- Autonomous reasoning agents
- Can execute complex multi-step workflows
- Uses skills as sub-components
- Examples: content-implementer, rag-ingestion-agent

**3. Knowledge** (Domain expertise)
- Reference materials
- Glossaries, specifications, patterns
- Loaded into context as needed
- Examples: vocabulary.md, hardware-tiers/tier-definitions.md

#### Content Structure
1. **Pattern Recognition**: Identify recurring workflow
2. **Abstraction**: Generalize from specific instances
3. **Design**: Create skill/agent/knowledge artifact
4. **Validation**: Test on new instances
5. **Documentation**: Write clear instructions and examples

#### Teaching Techniques
- **Pattern detection exercises**: "What's common across these 3 tasks?"
- **Skill creation workshops**: Build a skill together
- **Agent architecture**: Design autonomous workflows
- **Knowledge curation**: Extract domain expertise
- **Testing & iteration**: Improve intelligence artifacts

#### Assessment: Ready for L4?
Student can:
- ✅ Identify patterns across multiple projects
- ✅ Create skills that others can use
- ✅ Design agents with clear decision frameworks
- ✅ Curate knowledge for domain
- ✅ Have 3+ reusable intelligence artifacts

#### Examples

**Pattern Recognition** (L3):
```markdown
## Lesson: Creating Reusable Skills (L3)

### Observation
You've created 5 ROS 2 nodes in Modules 1-2. Each time you:
1. Decide: Publisher or subscriber?
2. Choose: Topic name and message type
3. Implement: Node class structure
4. Add: Error handling and logging
5. Test: Verify pub-sub connection

**This is a candidate for a skill!**

### Activity: Create `ros2-node-creator` Skill

**Step 1: Identify Decision Points**
- What type of node? (publisher, subscriber, service, action)
- What topics/services? (names, message types)
- What QoS settings? (based on use case)
- What error handling? (connectivity, invalid data)

**Step 2: Design Skill Structure**
```yaml
---
name: ros2-node-creator
description: Guide for creating ROS 2 nodes with proper patterns
---

## Persona
Think like a ROS 2 systems engineer who prioritizes robustness and clarity.

## Questions
- **Node Purpose**: What does this node do? (sensing, control, processing)
- **Communication Pattern**: Pub, sub, service, or action?
- **QoS Requirements**: Latency vs reliability vs throughput?
- **Error Scenarios**: Lost connection? Invalid data? Timing violations?

## Principles
1. **Single Responsibility**: One node, one job
2. **Defensive Coding**: Validate all inputs, handle all errors
3. **Observable**: Log important events, expose diagnostics
4. **Testable**: Design for unit + integration tests

## Examples
[Code template for publisher node]
[Code template for subscriber node]
[Error handling patterns]
```

**Step 3: Test Your Skill**
Use your skill to create a new node (one you haven't built before)
Did the skill guide you correctly? What's missing? Iterate!
```

**Agent Design** (L3):
```markdown
### Advanced: Create `ros2-system-builder` Agent

**When to use**: Pattern recurs 5+ times across multiple robots

**Agent Workflow**:
1. Read system specification (spec.md)
2. Identify all required nodes
3. Use `ros2-node-creator` skill for each node
4. Generate launch files
5. Create integration tests
6. Validate against spec requirements

**Decision Points** (7 total):
1. System architecture (central vs distributed?)
2. Node decomposition strategy
3. Topic naming conventions
4. QoS policy per topic
5. Error propagation strategy
6. Launch file structure
7. Test coverage requirements

**Implementation**: [Agent code using Spec-Driven Development]
```

---

### Layer 4 (L4): Intelligent Orchestration
**Goal**: Orchestrate complex projects using accumulated intelligence

#### When to Use L4
- **Capstone projects**: Large-scale, multi-component systems
- **3+ intelligence artifacts**: Can compose skills/agents
- **Clear specifications**: Can write detailed specs
- **Integration challenges**: Multiple subsystems working together
- **Production deployment**: Real-world system requirements

#### Characteristics
- **Spec-Driven Development**: Write specs before implementation
- **Intelligence Composition**: Use accumulated skills/agents
- **System Integration**: Coordinate multiple components
- **Quality Assurance**: Automated testing, validation
- **Deployment**: Production-ready systems

#### Content Structure
1. **Project Specification**: Write detailed spec.md
2. **Architecture Planning**: Design system (plan.md)
3. **Task Decomposition**: Break into tasks (tasks.md)
4. **Implementation**: Use agents to execute tasks
5. **Integration**: Assemble and test complete system
6. **Deployment**: Deploy to hardware/cloud

#### Teaching Techniques
- **Spec writing workshops**: Practice clear requirements
- **Architecture review**: Critique system designs
- **Intelligence orchestration**: Compose skills/agents effectively
- **Integration testing**: Validate system-level behavior
- **Deployment scenarios**: Handle real-world constraints

#### Assessment: L4 Mastery
Student can:
- ✅ Write clear, testable specifications
- ✅ Design complex multi-component systems
- ✅ Orchestrate agents for autonomous implementation
- ✅ Integrate and test complete systems
- ✅ Deploy to production (cloud or physical hardware)
- ✅ Create NEW intelligence artifacts from project learnings

#### Examples

**Capstone Project** (L4):
```markdown
## Project: Autonomous Warehouse Robot (L4)

### Overview
Build a complete autonomous navigation system for warehouse robot

### Prerequisites
- L1-L3 completion
- Access to: ros2-node-creator skill, navigation-planner agent, sensor-integration skill
- Hardware Tier 3 or 4

### Phase 1: Specification (Week 1)

**Activity**: Write spec.md for warehouse robot system

Use `spec-writer-physical-ai` skill to guide you:
- **What**: Autonomous navigation in 100x100ft warehouse
- **Why**: Replace manual forklift operations
- **Success Criteria**:
  - Navigate to GPS coordinates within 10cm accuracy
  - Avoid dynamic obstacles (people, other robots)
  - Battery management (return to charger at 20%)
  - Safety: Emergency stop within 0.5s

### Phase 2: Architecture (Week 2)

**Activity**: Create plan.md using accumulated knowledge

**System Components** (use your skills to design each):
1. Perception: Lidar + camera fusion → Use `sensor-integration` skill
2. Localization: AMCL + GPS → Use `ros2-navigation` agent
3. Path Planning: Nav2 stack → Use `navigation-planner` agent
4. Control: DWB local planner → Use `ros2-controller` skill
5. Safety: Costmap layers + emergency stop → Manual (safety-critical, L1 foundation)

**Agent Orchestration**:
- `rag-system-builder` agent: Generates nodes from plan
- `content-implementer` agent: Writes integration layer
- `chatkit-integration-agent`: Adds monitoring dashboard

### Phase 3: Implementation (Week 3-4)

**Activity**: Execute tasks.md using agents

```bash
# Generate tasks from plan
/sp.tasks

# Implement with agents
/sp.implement

# Agents autonomously:
# - Create perception nodes (using ros2-node-creator skill)
# - Set up navigation stack (using navigation-planner agent)
# - Integrate sensors (using sensor-integration skill)
# - Generate tests (using test-generator skill)
```

**Your Role**: Review agent outputs, integration work, safety validation

### Phase 4: Integration & Testing (Week 5)

**Activity**: System-level testing

1. **Simulation** (Tier 2): Test in Isaac Sim
2. **Sensor Testing** (Tier 3): Validate on Jetson + sensors
3. **Robot Testing** (Tier 4): Deploy to physical robot
4. **Validation**: Verify all acceptance criteria

### Phase 5: Intelligence Harvesting (Week 6)

**Reflection**: What new patterns emerged?

**New Intelligence**:
- `warehouse-nav-agent`: Full warehouse navigation setup
- `multi-sensor-fusion` skill: Lidar + camera + GPS fusion
- `safety-layer` knowledge: Safety-critical patterns for robotics

**Cross-Book Value**: These artifacts work for ANY warehouse robot book!

### Submission
- Public GitHub repo with spec/plan/tasks
- Deployed system (simulation or hardware)
- Demo video showing autonomous navigation
- New intelligence artifacts in `.claude/skills/` and `.claude/agents/`
```

---

## Layer Transition Guidelines

### L1 → L2: Foundation to Collaboration

**Readiness Checklist**:
- [ ] Can explain concept without notes
- [ ] Can write code from scratch (no AI)
- [ ] Can debug common errors independently
- [ ] Can recognize correct vs incorrect solutions
- [ ] Understands why, not just how

**Transition Activity**:
```markdown
## Bridge Lesson: Manual to AI-Assisted (L1 → L2)

You've mastered ROS 2 publishers manually (L1).
Now learn to accelerate with AI (L2).

**Challenge**: Create 5 publisher nodes with AI assistance
1. Use AI as Teacher: Ask AI to explain best practices
2. Use AI as Student: Describe your requirements, AI generates code
3. Use AI as Co-Worker: Debug issues together

**Critical**: For each node, verify AI output matches your L1 knowledge!
```

### L2 → L3: Collaboration to Intelligence

**Readiness Checklist**:
- [ ] Used AI productively 10+ times
- [ ] Caught AI making mistakes
- [ ] Noticed recurring patterns (same task 2-3 times)
- [ ] Wished for "saved" workflow
- [ ] Want to teach pattern to others

**Transition Activity**:
```markdown
## Bridge Lesson: Patterns to Skills (L2 → L3)

**Observation Phase** (Week 1):
Track every time you use AI for ROS 2 tasks:
- What questions do you ask?
- What patterns do you see?
- What would you tell a friend to do?

**Abstraction Phase** (Week 2):
Find 2-3 tasks you've done multiple times.
What's common? What changes each time?

**Creation Phase** (Week 3):
Create a skill for the most common pattern:
- Persona: What mindset is needed?
- Questions: What varies each time?
- Principles: What always stays true?
- Examples: Show 2-3 instances

**Validation Phase** (Week 4):
Use your skill for a NEW instance (not one you based it on)
Does it work? What's missing? Iterate!
```

### L3 → L4: Intelligence to Orchestration

**Readiness Checklist**:
- [ ] Created 3+ skills or 1+ agent
- [ ] Skills are reusable (used 2+ times)
- [ ] Can write clear specifications
- [ ] Understand system integration
- [ ] Ready for complex projects

**Transition Activity**:
```markdown
## Bridge Lesson: Components to Systems (L3 → L4)

**Mini-Project**: Build a simple robot system using your intelligence

**Spec Phase**:
Write spec.md for a basic navigation robot:
- Use `spec-writer-physical-ai` skill (you created in L3!)
- Define requirements, constraints, success criteria

**Plan Phase**:
Design architecture (plan.md):
- Identify components
- Choose which skills/agents apply
- Plan integration points

**Implement Phase**:
Use agents to build:
- `ros2-system-builder` agent creates nodes
- `content-implementer` agent writes integration
- You handle integration and testing

**Reflect Phase**:
What new patterns emerged? Create new skills!
```

---

## Content Author Guide

### How to Tag Lessons by Layer

In frontmatter:
```yaml
---
title: "Creating ROS 2 Publishers"
module: ros2
chapter: 1
lesson: 2
hardware_tier: 1
proficiency_level: "A2"
layer: "L1"  # <- Specify layer here
layer_prerequisites:
  - "None (first ROS 2 lesson)"
layer_outcomes:
  - "Manually create publisher nodes"
  - "Debug publisher issues without AI"
  - "Ready for L2 AI-assisted development"
---
```

### Layer Selection Decision Tree

```
Q1: Has student learned this concept manually before (in this course)?
  └─ NO → L1 (Manual Foundation)
  └─ YES → Q2

Q2: Is this about using AI tools for acceleration?
  └─ YES → L2 (AI Collaboration)
  └─ NO → Q3

Q3: Is this about creating reusable patterns?
  └─ YES → L3 (Intelligence Creation)
  └─ NO → Q4

Q4: Is this a complex integration project?
  └─ YES → L4 (Intelligent Orchestration)
  └─ NO → Re-evaluate (might be L1 for new concept)
```

### Layer Mixing in a Single Lesson

Sometimes a lesson spans multiple layers:

```markdown
---
title: "Advanced Navigation Stack"
primary_layer: "L2"  # Main focus
secondary_layers: ["L1", "L3"]  # Also includes
---

# Advanced Navigation Stack

## Part 1: Manual Setup (L1)
First, configure Nav2 stack manually to understand the components:
[Manual walkthrough...]

## Part 2: AI-Assisted Tuning (L2)
Now use AI to optimize parameters:
[AI collaboration exercises...]

## Part 3: Create Navigation Skill (L3)
This pattern is reusable! Let's create a skill:
[Skill creation activity...]
```

### Sequencing Lessons Across Layers

**Module Structure Example**:

```
Module 1: ROS 2 Fundamentals
├─ Lesson 1.1: ROS 2 Concepts (L1) - Manual foundation
├─ Lesson 1.2: Creating Nodes (L1) - Manual coding
├─ Lesson 1.3: AI-Assisted Debugging (L2) - AI collaboration
├─ Lesson 1.4: Node Generator Skill (L3) - Create reusable pattern
└─ Lesson 1.5: Multi-Node System (L4) - Integrate everything

Module 2: Robot Perception
├─ Lesson 2.1: Camera Basics (L1) - Manual setup
├─ Lesson 2.2: AI Vision Pipelines (L2) - Use AI for vision
├─ Lesson 2.3: Perception Skill (L3) - Harvest pattern
└─ ... (continues)
```

**Principle**: L1 → L2 → L3 → L4 progression within each major topic

---

## Common Mistakes & How to Avoid

### Mistake 1: Skipping L1
**Problem**: Students use AI without manual foundation
**Result**: Can't debug, can't evaluate AI outputs, superficial learning
**Fix**: Always start new concepts with L1, even if tedious

### Mistake 2: Staying in L1 Too Long
**Problem**: Manual coding when AI would be appropriate
**Result**: Wasted time, frustration, "AI is not useful" mindset
**Fix**: Transition to L2 once readiness checklist passes

### Mistake 3: L3 Before Patterns Recur
**Problem**: Creating skills prematurely (only done once)
**Result**: Over-abstraction, skills that don't get reused
**Fix**: Wait for 2+ instances before creating skill

### Mistake 4: L4 Without Sufficient Intelligence
**Problem**: Complex project without reusable components
**Result**: Manual slog, no acceleration from agents
**Fix**: Ensure 3+ skills/agents before attempting L4

### Mistake 5: Layer Mismatch
**Problem**: Teaching L2 collaboration for brand new concept
**Result**: Students lost, can't evaluate AI, copy-paste without understanding
**Fix**: Use decision tree to verify correct layer

---

## Assessment Examples by Layer

### L1 Assessment
**Goal**: Verify manual proficiency

```markdown
## Quiz: ROS 2 Publishers (L1)

**No AI, no internet, 30 minutes**

1. Write a publisher node from scratch that:
   - Publishes to topic "counter"
   - Message type: Int32
   - Frequency: 2 Hz
   - Counter increments each publish

2. This node has 3 bugs. Fix them:
   [Show buggy code]

3. Explain: Why might a subscriber miss messages from this publisher?
```

### L2 Assessment
**Goal**: Verify productive AI use + critical evaluation

```markdown
## Assignment: AI-Assisted Development (L2)

**With AI access, 1 hour**

1. Use AI to create a service server node for "add_two_ints"
   - Prompt AI appropriately
   - Review generated code
   - Fix any errors
   - **Submit both**: Your prompt AND reviewed code

2. Ask AI to explain ROS 2 lifecycle nodes
   - **Submit**: AI's explanation + your fact-check notes
   - Mark anything AI got wrong

3. Debug this broken node using AI as Co-Worker
   - [Provide buggy code]
   - **Submit**: Conversation log showing your debugging process
```

### L3 Assessment
**Goal**: Verify intelligence creation ability

```markdown
## Project: Create a Skill (L3)

**2 weeks**

1. **Pattern Identification** (Week 1):
   - Identify a pattern you've used 2+ times in Modules 1-2
   - Document 3 instances where you used this pattern
   - Abstract: What varies? What stays constant?

2. **Skill Creation** (Week 2):
   - Create a skill using skill-creator framework
   - Must have: Persona, Questions, Principles, Examples
   - Test on a NEW instance (4th use)

**Rubric**:
- Pattern is genuinely recurring (not forced): 40%
- Skill is well-structured (follows framework): 30%
- Skill works on new instance (validated): 30%
```

### L4 Assessment
**Goal**: Verify system orchestration capability

```markdown
## Capstone: Autonomous System (L4)

**6 weeks**

**Requirements**:
1. Write spec.md for a complete robot system
2. Create plan.md showing architecture
3. Use 3+ skills/agents from L3 (yours or platform's)
4. Integrate and test complete system
5. Deploy to Tier 2+ hardware
6. Harvest new intelligence (create 1+ new skill from this project)

**Deliverables**:
- GitHub repo (spec/plan/tasks + code)
- Demo video (90 seconds)
- Intelligence artifacts (.claude/skills/)
- Reflection: What patterns emerged? What would you do differently?

**Rubric**:
- Spec quality (clear, testable): 20%
- Architecture design (sound, appropriate): 20%
- Intelligence use (effective agent orchestration): 20%
- System integration (works end-to-end): 20%
- New intelligence (harvested patterns): 20%
```

---

## Revision History

| Version | Date | Changes |
|---------|------|---------|
| 1.0.0 | 2025-12-27 | Initial release - extracted from RoboLearn reference |

---

## References

- RoboLearn `.cursorrules` (Pedagogical Layer section)
- Bloom's Taxonomy (cognitive domain progression)
- Vygotsky's Zone of Proximal Development (scaffolding)
- Constructivist Learning Theory (active knowledge construction)

---

**Next Steps**: Use this layer system when:
1. Creating lesson content (tag with appropriate layer)
2. Sequencing modules (L1 → L2 → L3 → L4 progression)
3. Designing assessments (layer-appropriate evaluation)
4. Building skills (target L3 students)
5. Planning capstone projects (L4 orchestration)
