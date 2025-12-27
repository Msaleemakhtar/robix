# Proficiency Levels (A1-C2)
## CEFR Framework Adapted for Technical Robotics Education

**Version**: 1.0.0
**Last Updated**: 2025-12-27
**Purpose**: Define cognitive load and complexity guidelines for lesson content
**Framework**: Adapted from Common European Framework of Reference (CEFR)

---

## Overview

The proficiency level system adapts the CEFR language framework to technical robotics education. This enables:
- **Scaffolded learning**: Match content difficulty to student capability
- **Clear progression**: Students advance through well-defined stages
- **Cognitive load management**: Prevent overwhelm while maintaining challenge
- **Precise targeting**: Authors know exact audience for each lesson

### Core Principle: Just Right Challenge

Content should be at the **edge of student's current ability** - challenging enough to learn, not so hard they give up. Too easy = boring, too hard = frustrated.

---

## Proficiency Level Definitions

### A1: Absolute Beginner
**Student Profile**: No programming experience, never seen a robot

#### Cognitive Capacity
- **Concepts per lesson**: 3-5 maximum
- **New vocabulary**: 5-10 terms
- **Code complexity**: 5-15 lines, simple constructs only
- **Options presented**: 1-2 maximum (avoid decision paralysis)
- **Prerequisites**: None (designed for first exposure)

#### What Students Can Handle
- ✅ Linear, step-by-step instructions
- ✅ Single concept introduced at a time
- ✅ Heavy use of analogies to everyday life
- ✅ Fill-in-the-blank code exercises
- ✅ Binary choices (this vs that)

#### What Overwhelms A1 Students
- ❌ Multiple new concepts simultaneously
- ❌ Code with 3+ control structures
- ❌ Technical jargon without definition
- ❌ Open-ended problems
- ❌ More than 2 solution approaches

#### Teaching Techniques
- **Analogies**: "A ROS 2 node is like a worker in a factory"
- **Concrete examples**: Show physical robot before abstract concepts
- **Repetition**: Reinforce same pattern 3-4 times
- **Visual aids**: Diagrams, videos, animations
- **Immediate feedback**: Check understanding after each concept

#### Example Lesson Titles (A1)
- "What is a Robot?" (conceptual introduction)
- "Your First Python Program" (print "Hello World")
- "Making a Robot Move" (send simple velocity command)
- "Reading a Sensor" (get single value, print it)

#### Code Complexity Example (A1)
```python
# A1: Simple, linear, one concept
import rclpy

rclpy.init()
print("Hello, ROS 2!")
rclpy.shutdown()
```

**Concepts**: 3 (import, init, shutdown)
**Lines**: 5
**Control flow**: None (linear)
**Scaffolding**: Comments explain every line

---

### A2: Beginner
**Student Profile**: Basic programming (variables, loops, functions), no robotics

#### Cognitive Capacity
- **Concepts per lesson**: 5-7
- **New vocabulary**: 10-15 terms
- **Code complexity**: 15-30 lines, basic control flow
- **Options presented**: 2-3 (guided decision-making)
- **Prerequisites**: Programming fundamentals (if-else, loops)

#### What Students Can Handle
- ✅ Simple if-else logic
- ✅ One loop per lesson
- ✅ Functions with 1-2 parameters
- ✅ Step-by-step walkthroughs with explanation
- ✅ Debugging with hints
- ✅ Modify working examples

#### What Overwhelms A2 Students
- ❌ Nested loops or complex conditionals
- ❌ Object-oriented programming
- ❌ Asynchronous operations
- ❌ More than 3 interacting components
- ❌ Ambiguous requirements

#### Teaching Techniques
- **Guided discovery**: "What happens if you change this value?"
- **Incremental building**: Start simple, add one feature at a time
- **Error analysis**: Show common mistakes, how to fix
- **Peer learning**: "Explain this to a classmate"
- **Worked examples**: Full solution provided, students modify

#### Example Lesson Titles (A2)
- "Creating a ROS 2 Publisher" (single node, one topic)
- "Reading Camera Images" (subscribe to topic, display image)
- "Moving in a Square" (loop with velocity commands)
- "Detecting Obstacles" (if-else based on sensor reading)

#### Code Complexity Example (A2)
```python
# A2: Basic control flow, simple function
import rclpy
from rclpy.node import Node
from std_msgs.msg import String

class SimplePublisher(Node):
    def __init__(self):
        super().__init__('simple_publisher')
        self.publisher = self.create_publisher(String, 'topic', 10)
        self.timer = self.create_timer(1.0, self.publish_message)

    def publish_message(self):
        msg = String()
        msg.data = 'Hello from ROS 2!'
        self.publisher.publish(msg)
        self.get_logger().info(f'Published: {msg.data}')

def main():
    rclpy.init()
    node = SimplePublisher()
    rclpy.spin(node)
    rclpy.shutdown()
```

**Concepts**: 7 (class, inheritance, publisher, timer, callback, message, logger)
**Lines**: 20
**Control flow**: Implicit (timer triggers callback)
**Scaffolding**: Comments in actual lesson, clear naming

---

### B1: Intermediate
**Student Profile**: Comfortable programmer, completed basic ROS 2 tutorials

#### Cognitive Capacity
- **Concepts per lesson**: 7-10
- **New vocabulary**: 15-20 terms
- **Code complexity**: 30-60 lines, moderate abstraction
- **Options presented**: 3-4 (trade-off analysis)
- **Prerequisites**: ROS 2 fundamentals (topics, services, nodes)

#### What Students Can Handle
- ✅ Multiple interacting nodes
- ✅ Object-oriented design (inheritance, composition)
- ✅ Async operations (callbacks, timers)
- ✅ Error handling (try-except)
- ✅ Debugging without hints
- ✅ Small design decisions

#### What Overwhelms B1 Students
- ❌ Complex algorithms (A*, Kalman filter) without walkthrough
- ❌ 5+ interacting components
- ❌ Production-scale architecture
- ❌ Optimization without baseline
- ❌ Completely open-ended problems

#### Teaching Techniques
- **Problem-solving**: Present problem, students design solution
- **Trade-off analysis**: Compare 2-3 approaches with pros/cons
- **Refactoring**: Improve working but messy code
- **Debugging challenges**: Broken code, students find and fix bugs
- **Mini-projects**: 2-3 hour projects integrating multiple concepts

#### Example Lesson Titles (B1)
- "Building a Line Follower" (camera + control loop)
- "Service-Based Calculator" (request-response pattern)
- "Sensor Fusion Basics" (combine two sensor streams)
- "Simple Path Planning" (grid-based A* with visualization)

#### Code Complexity Example (B1)
```python
# B1: Multiple components, error handling, design decisions
import rclpy
from rclpy.node import Node
from sensor_msgs.msg import LaserScan
from geometry_msgs.msg import Twist

class ObstacleAvoider(Node):
    def __init__(self):
        super().__init__('obstacle_avoider')

        # Configurable parameters
        self.declare_parameter('min_distance', 0.5)
        self.declare_parameter('max_speed', 0.3)

        # Subscribers and publishers
        self.scan_sub = self.create_subscription(
            LaserScan, '/scan', self.scan_callback, 10)
        self.cmd_pub = self.create_publisher(Twist, '/cmd_vel', 10)

        self.get_logger().info('Obstacle avoider started')

    def scan_callback(self, scan_msg):
        # Extract front distance
        front_distance = scan_msg.ranges[len(scan_msg.ranges) // 2]

        # Create velocity command
        cmd = Twist()
        min_dist = self.get_parameter('min_distance').value
        max_speed = self.get_parameter('max_speed').value

        if front_distance < min_dist:
            # Obstacle detected: turn
            cmd.linear.x = 0.0
            cmd.angular.z = 0.5
            self.get_logger().warn(f'Obstacle at {front_distance:.2f}m, turning')
        else:
            # Clear path: move forward
            cmd.linear.x = max_speed
            cmd.angular.z = 0.0

        self.cmd_pub.publish(cmd)
```

**Concepts**: 10 (parameters, multiple topics, callbacks, message types, logging levels, conditional logic, configuration)
**Lines**: 40
**Design decisions**: Parameter values, turn vs stop behavior
**Scaffolding**: Clear structure, well-named variables

---

### B2: Upper Intermediate
**Student Profile**: Proficient in ROS 2, completed 2-3 robot projects

#### Cognitive Capacity
- **Concepts per lesson**: 10-15
- **New vocabulary**: 20-30 terms
- **Code complexity**: 60-120 lines, significant abstraction
- **Options presented**: 4-5 (nuanced trade-offs)
- **Prerequisites**: Multiple ROS 2 projects, comfortable debugging

#### What Students Can Handle
- ✅ Complex algorithms with explanation
- ✅ Multi-file projects with proper structure
- ✅ Design patterns (state machine, observer, strategy)
- ✅ Performance optimization
- ✅ Integration with external libraries
- ✅ Reading research papers (with guidance)

#### What Overwhelms B2 Students
- ❌ Cutting-edge research without context
- ❌ Production deployment without staging
- ❌ Real-time constraints without profiling tools
- ❌ Large-scale distributed systems
- ❌ Formal verification methods

#### Teaching Techniques
- **Case studies**: Real robot deployments, failure analysis
- **Code review**: Critique existing implementations
- **Optimization**: Profile code, identify bottlenecks, improve
- **Research integration**: Read paper → implement algorithm
- **Open-ended projects**: Week-long projects with milestones

#### Example Lesson Titles (B2)
- "Implementing Kalman Filter for Sensor Fusion"
- "Behavior Trees for Robot Decision-Making"
- "Real-Time Control with ROS 2 Control"
- "Custom ROS 2 Plugin Development"

#### Code Complexity Example (B2)
*Would include 60-120 lines with proper class structure, error handling, configuration, multiple files*

---

### C1: Advanced
**Student Profile**: Expert programmer, deep ROS 2 knowledge, can read research papers

#### Cognitive Capacity
- **Concepts per lesson**: 15-20
- **New vocabulary**: 30-40 terms
- **Code complexity**: 120-250 lines, advanced patterns
- **Options presented**: 5+ (subtle trade-offs, domain expertise required)
- **Prerequisites**: Several complete robot systems built

#### What Students Can Handle
- ✅ Research paper implementation
- ✅ Novel algorithm design
- ✅ Production-scale architecture
- ✅ Real-time hard constraints
- ✅ Formal methods (model checking, theorem proving)
- ✅ Contribute to open-source robotics projects

#### What Overwhelms C1 Students
- Very little - they're near expert level
- May need guidance on bleeding-edge techniques
- Domain-specific knowledge (e.g., medical robotics regulations)

#### Teaching Techniques
- **Research seminars**: Paper reading + discussion
- **Architectural reviews**: Design complex systems
- **Performance engineering**: Meet hard real-time requirements
- **Publication**: Write technical reports/papers
- **Mentorship**: C1 students teach B1-B2 students

#### Example Lesson Titles (C1)
- "Model Predictive Control for Whole-Body Humanoid Motion"
- "Formal Verification of Safety-Critical Robot Behaviors"
- "Distributed Multi-Robot SLAM at Scale"
- "Vision-Language-Action Model Fine-Tuning for Manipulation"

---

### C2: Professional/Expert
**Student Profile**: Professional roboticist, publishes research, contributes to ROS 2 core

#### Cognitive Capacity
- **No artificial limits** - production-grade complexity
- **New vocabulary**: Domain-specific (varies)
- **Code complexity**: Full production systems
- **Options**: Deep trade-off analysis across multiple dimensions
- **Prerequisites**: Years of robotics experience

#### What Students Can Handle
- ✅ Everything at C1 level
- ✅ Cutting-edge research (unpublished)
- ✅ Novel problem domains
- ✅ Safety-critical certification
- ✅ Setting research direction

#### Teaching Techniques
- **White papers**: Industry best practices
- **Production case studies**: Real-world deployments at scale
- **Architectural patterns**: System design for complex requirements
- **Standards and regulations**: Medical, automotive, aerospace robotics
- **Research collaboration**: Co-author papers, contribute to field

#### Example Lesson Titles (C2)
- "Safety-Critical Humanoid Control Architecture (ISO 13482 Compliant)"
- "Large-Scale Fleet Management for Warehouse Robots"
- "Sim-to-Real Transfer for Dexterous Manipulation with Domain Randomization"
- "Whole-Body Optimal Control with Contact-Rich Interactions"

---

## Level Transition Guidelines

### Determining Student's Current Level

**Assessment Questions**:

1. **Programming proficiency**:
   - A1: Never programmed
   - A2: Can write loops and functions
   - B1: Comfortable with OOP
   - B2: Can design multi-file projects
   - C1: Expert programmer, knows design patterns
   - C2: Professional software engineer

2. **ROS 2 experience**:
   - A1: Never heard of ROS
   - A2: Completed 1-2 tutorials
   - B1: Built 1-2 simple robots
   - B2: Built 2-3 complete projects
   - C1: Contributed to ROS 2 packages
   - C2: ROS 2 core contributor

3. **Robotics knowledge**:
   - A1: No robotics background
   - A2: Knows basic concepts (sensors, actuators)
   - B1: Understands kinematics, control loops
   - B2: Knows SLAM, motion planning, perception
   - C1: Published robotics research
   - C2: Field expert, sets research direction

### Progression Speed

**Typical timeline** (with consistent study):
- **A1 → A2**: 2-4 weeks (fundamentals)
- **A2 → B1**: 4-8 weeks (practice and projects)
- **B1 → B2**: 8-16 weeks (deeper projects)
- **B2 → C1**: 6-12 months (mastery)
- **C1 → C2**: Years (professional experience)

**Accelerated** (intensive bootcamp):
- **A1 → B1**: 8-12 weeks
- **B1 → B2**: 12-16 weeks

### Readiness Indicators

**Ready for next level when**:

✅ **A2-ready**: Can write simple programs without help, fix basic syntax errors
✅ **B1-ready**: Completed 2+ ROS 2 tutorials, debugs without hints
✅ **B2-ready**: Built complete robot project, understands trade-offs
✅ **C1-ready**: Designed systems from scratch, reads research papers
✅ **C2-ready**: Years of experience, recognized expert

---

## Content Author Guidelines

### Tagging Lessons by Level

In frontmatter:
```yaml
---
title: "Creating ROS 2 Publishers"
proficiency_level: "A2"  # Target audience
proficiency_prerequisites:
  - "A2 programming skills"
  - "ROS 2 installation complete"
proficiency_outcomes:
  - "Student can create publisher nodes independently"
  - "Student ready for B1 multi-node systems"
---
```

### Level Selection Decision Tree

```
Q1: Does student need programming basics?
  └─ YES → A1 or A2

Q2: Is this their first ROS 2 exposure?
  └─ YES → A2 (assumes programming), NO → Q3

Q3: Have they built a complete robot before?
  └─ NO → B1, YES → Q4

Q4: Can they read and implement research papers?
  └─ NO → B2, YES → Q5

Q5: Are they professional roboticists?
  └─ NO → C1, YES → C2
```

### Complexity Budgets by Level

| Level | Concepts | Vocab | Code Lines | Files | Components | Options |
|-------|----------|-------|------------|-------|------------|---------|
| **A1** | 3-5 | 5-10 | 5-15 | 1 | 1 | 1-2 |
| **A2** | 5-7 | 10-15 | 15-30 | 1 | 1-2 | 2-3 |
| **B1** | 7-10 | 15-20 | 30-60 | 1-2 | 2-3 | 3-4 |
| **B2** | 10-15 | 20-30 | 60-120 | 2-4 | 3-5 | 4-5 |
| **C1** | 15-20 | 30-40 | 120-250 | 4-8 | 5-10 | 5+ |
| **C2** | No limit | Domain | Production | Many | Complex | Many |

### Scaffolding by Level

| Level | Scaffolding Technique |
|-------|----------------------|
| **A1** | Fill-in-the-blank, multiple choice, step-by-step instructions |
| **A2** | Guided exercises, worked examples to modify |
| **B1** | Problem statement + hints, debugging challenges |
| **B2** | Requirements only, students design solution |
| **C1** | Research papers + open-ended implementation |
| **C2** | Industry white papers, standards, minimal guidance |

### Mixing Levels in Single Lesson

Sometimes a lesson serves multiple levels (not recommended, but possible):

```markdown
---
title: "ROS 2 Navigation Stack"
proficiency_level_primary: "B1"
proficiency_level_range: ["A2", "B2"]
---

# ROS 2 Navigation Stack

## For A2 Students (Beginners)
Follow this step-by-step tutorial to get navigation working.
[Detailed walkthrough with code provided]

## For B1 Students (Intermediate)
Set up navigation and tune parameters for your robot.
[Requirements + guidance, students implement]

## For B2 Students (Advanced)
Implement custom local planner plugin.
[Paper reference + API docs, minimal guidance]
```

**Caution**: Serving multiple levels in one lesson is harder than separate lessons. Only do when content naturally spans levels.

---

## Common Mistakes & Corrections

### Mistake 1: Level Mismatch
**Problem**: Teaching B2 content to A2 students (or vice versa)
**Symptoms**: Student frustration, overwhelm, or boredom
**Fix**: Assess prerequisite knowledge honestly, adjust difficulty

### Mistake 2: Vocabulary Overload
**Problem**: Introducing too many new terms at once
**Example**: A2 lesson uses 25 new words (should be 10-15)
**Fix**: Introduce terms gradually, define at first use, review frequently

### Mistake 3: Insufficient Scaffolding
**Problem**: Expecting students to figure things out without guidance
**Example**: A1 lesson says "create a node" without step-by-step instructions
**Fix**: Match scaffolding to level (A1/A2 need heavy guidance)

### Mistake 4: Too Many Options
**Problem**: Presenting more choices than cognitive load allows
**Example**: A2 lesson shows 5 different sensor fusion algorithms
**Fix**: Limit options per level, teach one well before showing alternatives

### Mistake 5: Premature Abstraction
**Problem**: Teaching advanced concepts before foundation is solid
**Example**: Teaching reinforcement learning (C1) before basic control loops (B1)
**Fix**: Follow prerequisite chain, ensure mastery before advancing

---

## Assessment Examples by Level

### A1 Assessment
**Format**: Multiple choice + fill-in-the-blank

```
1. A robot sensor is used to:
   a) Power the robot
   b) Measure something about the environment ✓
   c) Move the robot
   d) Store data

2. Fill in the blank:
   import _____ (answer: rclpy)
```

### A2 Assessment
**Format**: Code completion + debugging

```
1. Complete this publisher:
   self.publisher = self.create_publisher(___, 'topic', ___)
   (answers: String, 10)

2. This code has 2 bugs. Find and fix them:
   [Show simple buggy code]
```

### B1 Assessment
**Format**: Problem-solving + design

```
1. Design a node that:
   - Subscribes to /camera/image
   - Detects red objects
   - Publishes object positions

   Provide: Node structure, topic names, message types

2. Debug this complex issue:
   [Show multi-node system with subtle bug]
```

### B2 Assessment
**Format**: Implementation + optimization

```
1. Implement Kalman filter for sensor fusion:
   - Given: IMU + GPS data
   - Required: Fused pose estimate
   - Bonus: Adaptive noise covariance

2. Profile this code and optimize for 100 Hz:
   [Show working but slow implementation]
```

### C1 Assessment
**Format**: Research implementation + novelty

```
1. Implement paper: [Recent SLAM paper]
   - Reproduce results on provided dataset
   - Compare to baseline
   - Analyze failure modes

2. Design safety-critical controller:
   - Hard real-time constraints (1 kHz)
   - Prove stability (Lyapunov analysis)
   - Handle sensor failures
```

### C2 Assessment
**Format**: Production deployment + publication

```
1. Deploy humanoid robot system:
   - Production environment (factory)
   - Safety certification (ISO 13482)
   - Uptime > 99.9%
   - Write deployment report

2. Novel research contribution:
   - Identify open problem
   - Design solution
   - Implement and validate
   - Publishable quality
```

---

## Revision History

| Version | Date | Changes |
|---------|------|---------|
| 1.0.0 | 2025-12-27 | Initial release - CEFR adapted for robotics |

---

## References

- Common European Framework of Reference (CEFR) for Languages
- Bloom's Taxonomy (Cognitive Domain)
- RoboLearn Constitution (Complexity Tier definitions)
- Cognitive Load Theory (Sweller)

---

**Usage**: When creating lessons, specify `proficiency_level` in frontmatter and adhere to complexity budgets for that level. Use this guide to determine appropriate scaffolding, vocabulary count, and code complexity.
