---
name: spec-writer-physical-ai
description: "Write clear, comprehensive specifications for Physical AI and robotics features using Spec-Driven Development methodology with hardware constraints, ROS 2 dependencies, safety considerations, and success criteria. Use when: (1) Creating spec.md for new robotics or Physical AI feature, (2) Defining requirements for ROS 2 node, package, or system, (3) Planning lesson content with hardware-tier considerations, (4) Writing specs for simulation or robot deployment features, (5) Need to clarify success criteria and constraints for robotics implementation."
---

# Spec Writer - Physical AI

## Overview

Write comprehensive specifications for Physical AI and robotics features that account for hardware constraints, ROS 2 dependencies, and safety requirements.

**SDD Principle**: Spec (What + Why) → Plan (How) → Tasks (Step-by-step) → Implementation

## Spec Template

```markdown
# [Feature Name]

## What

[1-2 sentences: What is being built]

## Why

[2-3 sentences: Value or problem solved]

## Success Criteria

- [ ] [Testable criterion 1]
- [ ] [Testable criterion 2]

## Hardware Constraints

**Tier 1 (Laptop)**: [What works]
**Tier 2 (RTX GPU)**: [What requires GPU]
**Tier 3 (Jetson)**: [Edge device needs]
**Tier 4 (Robot)**: [Physical hardware]

## Dependencies

**ROS 2**: [Humble/Iron/Rolling]
**Python**: [version + packages]
**Simulation**: [Gazebo/Isaac/Unity]

## Safety Considerations

- [Safety requirement 1]

## Out of Scope

- [Excluded feature 1]
```

## Key Sections

### Success Criteria

**Good**: "Publisher sends Twist messages at 10 Hz to /cmd_vel"
**Bad**: "Robot works" (not testable)

**Rule**: If you can't verify it, refine it

### Hardware Constraints

**Principle**: Every feature needs Tier 1 path (universal access)

**Example**:
```
**Tier 1**: Gazebo Classic on AWS RoboMaker
**Tier 2**: Gazebo Sim locally with LiDAR
**Tier 3**: Deploy to Jetson with real sensors
**Tier 4**: Test on TurtleBot 4
```

### Safety (Tier 4 Physical Robots)

Always include:
- Emergency stop mechanism
- Velocity limits (max 0.5 m/s indoors)
- Collision avoidance
- Workspace boundaries

## Example Spec

```markdown
# Creating ROS 2 Publishers (Lesson)

## What

Educational lesson teaching basic ROS 2 publisher node.

## Why

Understanding publishers is fundamental to ROS 2 communication patterns.

## Success Criteria

- [ ] Lesson has L1/L2/L3 sections
- [ ] Code example: Publisher sending "Hello" at 1 Hz
- [ ] Students verify with `ros2 topic echo`
- [ ] 2 exercises with solutions
- [ ] Hardware tier: 1 (laptop only)

## Hardware Constraints

**Tier 1**: ROS 2 on laptop or cloud (no simulation)

## Dependencies

**ROS 2**: Humble+
**Python**: 3.8+
**Packages**: rclpy, std_msgs

## Safety Considerations

None (software-only)

## Out of Scope

- Subscribers (Lesson 2.2)
- Custom messages (Lesson 2.3)
```

## Principles

1. **Hardware-First**: Specify constraints upfront
2. **Universal Access**: Include Tier 1 path
3. **Testable**: All criteria measurable
4. **Safety**: Consider risks even in sim
5. **ROS 2 Specific**: State version, packages

## Knowledge References

- `knowledge/physical-ai/vocabulary.md` - Correct terminology
- `knowledge/physical-ai/ros2-concepts.md` - ROS 2 architecture
- `knowledge/hardware-tiers/tier-definitions.md` - Hardware constraints
