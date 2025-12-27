---
name: content-hardware-classifier
description: "Analyze lesson content or user requirements and assign appropriate hardware tier classification (1-4) based on equipment requirements, simulation tools, deployment targets, and accessibility constraints. Use when: (1) Creating or reviewing lesson content that needs hardware tier assignment, (2) User describes technical requirements and you need to determine minimum hardware, (3) Validating that lesson frontmatter hardware_tier field matches actual content, (4) Planning curriculum and need to understand hardware distribution across lessons, (5) Ensuring universal access by identifying Tier 1 alternatives."
---

# Content Hardware Classifier

## Overview

Analyze content and requirements to assign the correct hardware tier (1-4) based on equipment needs, simulation tools, and deployment targets. Ensures lessons are properly classified for hardware-aware content personalization.

**Classification Principle**: When uncertain, classify conservatively (lower tier) to maximize accessibility.

## Tier Summary

Quick reference (See: `knowledge/hardware-tiers/tier-definitions.md` for complete definitions):

- **Tier 1**: Laptop only (cloud/browser simulation, MockROS)
- **Tier 2**: RTX GPU (local Gazebo Sim, Isaac Sim 2070+)
- **Tier 3**: Jetson (edge AI deployment, real sensors)
- **Tier 4**: Physical robot (TurtleBot, Unitree, humanoid)

## Classification Decision Tree

```
START: Analyze content/requirements
│
├─ Does it mention physical robot hardware?
│  ├─ Yes (TurtleBot, Unitree, humanoid, custom robot) → TIER 4
│  └─ No → Continue
│
├─ Does it require Jetson or edge deployment?
│  ├─ Yes (Jetson Nano/Orin, edge AI, TensorRT optimization) → TIER 3
│  └─ No → Continue
│
├─ Does it use GPU-intensive simulation?
│  ├─ Isaac Sim mentioned? → Check GPU requirement
│  │  ├─ Yes, requires RTX 2070+ → TIER 2
│  │  └─ No specific GPU mentioned → TIER 2 (Isaac requires GPU)
│  ├─ Gazebo Sim (Ignition) with sensors? → TIER 2 (recommended)
│  ├─ Unity local editor? → TIER 2
│  └─ No → Continue
│
├─ Can it run in browser or cloud?
│  ├─ Yes (Gazebo Classic on RoboMaker, Unity WebGL, MockROS, Pyodide) → TIER 1
│  ├─ ROS 2 concepts only (no 3D visualization needed) → TIER 1
│  └─ Uncertain → TIER 1 (default to universal access)
│
└─ RESULT: Assign tier + note alternatives
```

## Classification Rules

### Rule 1: Physical Hardware Detection

**Keywords that indicate Tier 4**:
- "physical robot", "real robot", "TurtleBot 4", "Unitree Go2/G1"
- "humanoid robot", "custom robot chassis"
- "hardware deployment", "test on robot"
- "motor control", "actuator calibration" (implies physical hardware)

**Action**: Classify as **Tier 4**

**Note**: If lesson also provides simulation alternative, it can be multi-tier (e.g., "Tier 2-4: Simulate in Isaac Sim or deploy to robot")

---

### Rule 2: Edge AI Deployment

**Keywords that indicate Tier 3**:
- "Jetson Nano", "Jetson Orin", "Jetson AGX"
- "edge deployment", "edge AI", "on-device inference"
- "TensorRT", "DeepStream", "Triton Inference Server"
- "real sensors" (camera, LiDAR, IMU) without robot mention
- "NVIDIA SDK" (Metropolis, Isaac ROS, etc.)

**Action**: Classify as **Tier 3**

**Rationale**: Jetson requires development PC (Tier 2) for building, but target is edge device

---

### Rule 3: GPU Simulation Tools

**Isaac Sim detection**:
- Keywords: "Isaac Sim", "Omniverse", "PhysX", "synthetic data generation", "USD format"
- **Minimum GPU**: RTX 2070 (8GB VRAM)
- **Action**: Classify as **Tier 2**

**Gazebo Sim (Ignition) detection**:
- Keywords: "Gazebo Sim", "Ignition Gazebo", "gz-fortress", "gz-harmonic"
- **GPU requirement**: Mid-range GPU (GTX 1650+) for sensor-heavy simulations
- **Action**: Classify as **Tier 2** if sensors/multi-robot, otherwise Tier 1 possible

**Unity detection**:
- Keywords: "Unity Editor", "Unity Robotics Hub", "Articulation Body"
- **Local editor**: Requires GPU (GTX 1060+)
- **WebGL build**: Runs in browser (Tier 1)
- **Action**:
  - Unity Editor → **Tier 2**
  - Unity WebGL → **Tier 1**

**Gazebo Classic detection**:
- Keywords: "Gazebo 11", "Gazebo Classic", "gazebo_ros_pkgs"
- **Can run on**: Tier 1 (via AWS RoboMaker) or Tier 2 (local)
- **Action**: Classify as **Tier 1** if cloud option provided, else **Tier 2**

---

### Rule 4: Browser/Cloud Accessibility

**Keywords that indicate Tier 1**:
- "browser-based", "cloud simulation", "AWS RoboMaker", "Google Cloud"
- "MockROS", "Pyodide", "WebGL", "Replit", "Google Colab"
- "no installation required", "online environment"
- "ROS 2 concepts" (theory without 3D sim)

**Action**: Classify as **Tier 1**

**Principle**: If lesson can be completed with only a laptop and browser, it's Tier 1

---

### Rule 5: Conservative Classification

**When uncertain**:
- No explicit simulation tool mentioned → Assume **Tier 1** (ROS 2 concepts, code examples)
- Simulation tool mentioned but GPU requirement unclear → **Tier 1** (provide cloud alternative)
- Multiple simulation options → Classify by **lowest tier** that achieves learning objectives

**Example**:
- Lesson says "Create a ROS 2 publisher" without mentioning visualization
- **Classification**: Tier 1 (no 3D sim needed, can use MockROS or cloud)

---

### Rule 6: Multi-Tier Lessons

Some lessons support multiple tiers with different paths:

**Format**: `hardware_tier: X` (use lowest tier)

**Alternative paths in content**:
```markdown
**For Tier 1 (Laptop Only)**:
- Use Gazebo Classic on AWS RoboMaker

**For Tier 2 (RTX GPU)**:
- Use Isaac Sim locally
```

**Classification**: Assign `hardware_tier: 1` (lowest tier), note alternatives in content

---

## Step-by-Step Classification Workflow

### Step 1: Extract Keywords

Scan lesson content or requirements for:
1. **Hardware mentions**: Robot names, Jetson, GPU models
2. **Simulation tools**: Gazebo Classic/Sim, Isaac Sim, Unity
3. **Deployment targets**: Cloud, local, edge, physical
4. **ROS operations**: Pub/sub only, sensors, actuators

### Step 2: Apply Decision Tree

Follow the decision tree from top to bottom:
1. Physical robot? → Tier 4
2. Jetson/edge? → Tier 3
3. GPU simulation? → Tier 2
4. Browser/cloud? → Tier 1
5. Uncertain? → Tier 1 (default)

### Step 3: Verify Against Tier Definitions

Cross-check with `knowledge/hardware-tiers/tier-definitions.md`:
- Does the equipment list match the tier?
- Are the capabilities aligned?
- Is universal access principle honored? (Tier 1 alternative exists?)

### Step 4: Check Simulation Tool Requirements

Reference `knowledge/physical-ai/simulation-tools.md`:
- Does Isaac Sim really need Tier 2? (Yes, RTX 2070+)
- Can Gazebo Classic run on Tier 1? (Yes, via cloud)
- Is Unity WebGL Tier 1? (Yes, browser-based)

### Step 5: Assign Tier

Output the classification with justification:

```yaml
hardware_tier: 2
justification: "Lesson uses Isaac Sim for training VLA model, requires RTX GPU (minimum RTX 2070, 8GB VRAM). Tier 1 alternative: Use pre-trained model instead of training."
```

## Common Classification Scenarios

### Scenario 1: ROS 2 Publisher/Subscriber Lesson

**Content**: "Learn to create ROS 2 publishers and subscribers. No 3D visualization."

**Keywords**: ROS 2 concepts, no simulation tool

**Decision**:
- No GPU simulation mentioned → Can use MockROS or cloud
- Classification: **Tier 1**
- Justification: "Conceptual ROS 2 lesson, no 3D sim required. Can run in browser with MockROS or Pyodide."

---

### Scenario 2: Gazebo Sim Navigation Lesson

**Content**: "Implement ROS 2 navigation stack in Gazebo Sim with TurtleBot 3. Test with LiDAR and cameras."

**Keywords**: Gazebo Sim, sensors (LiDAR, cameras)

**Decision**:
- Gazebo Sim + sensors → Needs GPU for realistic sensor simulation
- Classification: **Tier 2**
- Tier 1 alternative: "Use Gazebo Classic on AWS RoboMaker (reduced sensor realism)"

---

### Scenario 3: Isaac Sim Training Lesson

**Content**: "Train a reinforcement learning policy for pick-and-place using Isaac Sim. Generate synthetic data with domain randomization."

**Keywords**: Isaac Sim, RL training, synthetic data

**Decision**:
- Isaac Sim requires RTX 2070+ (from simulation-tools.md)
- Classification: **Tier 2**
- Tier 1 alternative: "Use pre-trained policy, skip training step"

---

### Scenario 4: Jetson Deployment Lesson

**Content**: "Deploy trained model to Jetson Orin Nano. Optimize with TensorRT. Test with real camera."

**Keywords**: Jetson Orin, edge deployment, TensorRT, real camera

**Decision**:
- Jetson + real sensors → Edge AI deployment
- Classification: **Tier 3**
- Tier 2 alternative: "Simulate camera with Isaac Sim instead of real camera"
- Tier 1 alternative: "Skip deployment, understand concept only"

---

### Scenario 5: Physical Robot Lesson

**Content**: "Program TurtleBot 4 to navigate your room autonomously. Tune SLAM parameters on real hardware."

**Keywords**: TurtleBot 4, real hardware, autonomous navigation

**Decision**:
- Physical robot mentioned explicitly
- Classification: **Tier 4**
- Tier 2 alternative: "Test navigation in Gazebo Sim first"
- Tier 1 alternative: "Use pre-recorded bag files to visualize navigation"

---

## Edge Cases and Ambiguities

### Edge Case 1: "Use Gazebo" (No Version Specified)

**Ambiguity**: Could be Gazebo Classic (Tier 1 possible) or Gazebo Sim (Tier 2)

**Resolution**:
- Check ROS 2 version in lesson:
  - ROS 2 Humble+ → Likely Gazebo Sim → **Tier 2**
  - ROS 2 Foxy/earlier → Likely Gazebo Classic → **Tier 1** (with cloud option)
- If uncertain → Assume **Tier 1** (conservative, recommend cloud Gazebo Classic)

---

### Edge Case 2: "Train AI Model" (No Tool Specified)

**Ambiguity**: Could be cloud-based (Colab, Tier 1) or local (Isaac Sim, Tier 2)

**Resolution**:
- If "Isaac Sim", "Omniverse", or "PhysX" mentioned → **Tier 2**
- If "Google Colab", "Kaggle", "cloud GPU" mentioned → **Tier 1**
- If unspecified → **Tier 1** (assume cloud training option exists)

---

### Edge Case 3: "Use ROS 2 with Sensors" (Simulation vs Real)

**Ambiguity**: Could be simulated sensors (Tier 2) or real sensors (Tier 3)

**Resolution**:
- Look for "simulation", "Gazebo", "Isaac" → **Tier 2** (simulated sensors)
- Look for "camera module", "real LiDAR", "Jetson" → **Tier 3** (real sensors)
- If unclear → **Tier 2** (assume simulation)

---

## Validation Checklist

After classification, verify:

- [ ] **Tier matches equipment**: If Tier 2, does lesson actually need GPU?
- [ ] **Universal access**: Is Tier 1 alternative provided or possible?
- [ ] **Simulation tool alignment**: Does tool requirement match tier? (See: `simulation-tools.md`)
- [ ] **Conservative principle**: When uncertain, did you classify lower?
- [ ] **Justification clear**: Can you explain why this tier to a student?

## Principles

1. **Conservative Classification**: When uncertain, choose lower tier (maximize accessibility)
2. **Universal Access First**: Every lesson should have Tier 1 path when possible
3. **Simulation Tool Accuracy**: Cross-reference `simulation-tools.md` for GPU requirements
4. **Equipment-Based, Not Complexity-Based**: Tier reflects hardware, not difficulty (use proficiency_level for difficulty)
5. **Multi-Tier Support**: Provide alternatives for multiple tiers when feasible
6. **Transparent Justification**: Always explain tier assignment reasoning

## Knowledge References

This skill references:

- `knowledge/hardware-tiers/tier-definitions.md` - Complete tier descriptions with equipment lists
- `knowledge/physical-ai/simulation-tools.md` - Simulation tool hardware requirements and capabilities

Read these files when:
- Uncertain about tier boundaries
- Need to verify simulation tool GPU requirements
- Planning multi-tier lesson alternatives

## Example Usage

**User**: "I'm writing a lesson on creating ROS 2 action servers. No visualization needed, just code."

**Assistant Classification**:
1. Extract keywords: "ROS 2 action servers", "no visualization", "code"
2. Decision tree:
   - Physical robot? No
   - Jetson? No
   - GPU simulation? No ("no visualization")
   - Browser/cloud possible? Yes (code-only, can run in Pyodide or cloud)
3. Verify: ROS 2 concepts without 3D sim → Tier 1 confirmed
4. Assign: `hardware_tier: 1`
5. Justification: "Code-focused ROS 2 lesson without 3D visualization. Can run in browser (Pyodide) or cloud environment. No GPU required."

**Result**: Tier 1 ✅
