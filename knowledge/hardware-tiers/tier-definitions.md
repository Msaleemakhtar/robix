# Hardware Tier Definitions
## Physical AI & Humanoid Robotics Equipment Classification

**Version**: 1.0.0
**Last Updated**: 2025-12-27
**Purpose**: Define clear hardware requirements for educational content to enable personalized learning based on student equipment access

---

## Overview

The hardware tier system classifies educational content by minimum equipment requirements. This enables:
- **Inclusive Education**: All students can participate regardless of equipment access
- **Progressive Learning**: Students can upgrade through tiers as they gain access to more advanced hardware
- **Personalized Content**: Platform filters content based on student's hardware tier
- **Clear Expectations**: Authors know what equipment each lesson requires

### Core Principle: Tier 1 Universal Access

**Every lesson MUST have a Tier 1 path.** This ensures all students can complete the curriculum using only cloud-based tools and browser access. Higher-tier content provides enhanced experiences but is never mandatory.

---

## Tier Definitions

### Tier 1: Laptop/Cloud (Universal Access)
**Target**: All students, anywhere in the world

#### Equipment Requirements
- **Minimum**: Laptop or desktop computer (any OS: Windows, Mac, Linux)
- **Internet**: Stable broadband connection
- **Browser**: Modern web browser (Chrome, Firefox, Edge, Safari)
- **Storage**: ~5GB for development tools
- **RAM**: 8GB minimum (16GB recommended)

#### Capabilities
- **Cloud Simulation**: Browser-based robotics simulation
  - MockROS (browser-based ROS 2 emulator)
  - Pyodide (Python in browser for code execution)
  - Cloud-hosted Isaac Sim (streaming via browser)
  - Web-based Gazebo (ros2djs visualization)
- **Development**: Full software development without local installation
  - VS Code in browser (github.dev)
  - GitHub Codespaces
  - Google Colab for Python notebooks
- **Learning**: All theoretical concepts, code examples, exercises

#### Content Examples
- ROS 2 concepts and architecture
- Python programming fundamentals
- Robot kinematics and dynamics (theory)
- Sensor data analysis (using sample datasets)
- Path planning algorithms (2D visualization)
- Cloud-based simulation exercises
- Code-along tutorials with in-browser execution

#### Limitations
- **No local hardware**: Cannot test on physical sensors/robots
- **Performance**: Dependent on internet connection quality
- **Latency**: Real-time control has network delays
- **GPU acceleration**: Limited or unavailable

#### Implementation Strategy
- Use cloud services with free tiers
- Provide sample datasets for offline analysis
- Focus on conceptual understanding and code comprehension
- Offer browser-based visualizations

---

### Tier 2: RTX GPU (Local Simulation)
**Target**: Students with gaming PCs or professional workstations

#### Equipment Requirements (Beyond Tier 1)
- **GPU**: NVIDIA RTX 2060 or better (6GB+ VRAM)
- **RAM**: 16GB minimum (32GB recommended)
- **Storage**: 100GB+ SSD for simulation environments
- **OS**: Ubuntu 22.04 (native or dual-boot preferred)
- **CPU**: 8+ cores for physics simulation

#### Capabilities (Beyond Tier 1)
- **Local Isaac Sim**: NVIDIA's photorealistic robotics simulator
  - Real-time physics simulation
  - High-fidelity rendering
  - GPU-accelerated training
  - Synthetic data generation
- **Gazebo Classic/Fortress**: Local 3D robot simulation
  - Multi-robot scenarios
  - Complex environments
  - Plugin development
- **ML Training**: Local model training
  - PyTorch/TensorFlow with CUDA
  - Reinforcement learning experiments
  - Vision-language model fine-tuning

#### Content Examples
- Advanced Isaac Sim tutorials (photorealistic simulation)
- Multi-robot coordination in Gazebo
- Local RL training for robot control
- Custom sensor simulation
- Performance optimization for real-time systems

#### Limitations
- **No physical testing**: Still simulation-only
- **Hardware cost**: ~$1000-2000 for capable system
- **Linux requirement**: Best experience requires Ubuntu

#### Implementation Strategy
- Assume students have completed Tier 1 foundation
- Provide installation guides for simulators
- Include performance benchmarks
- Offer cloud fallback for students without RTX GPU

---

### Tier 3: Jetson Edge (Real Sensors + Edge AI)
**Target**: Students with embedded AI development kits

#### Equipment Requirements (Beyond Tier 2)
- **Edge Device**: NVIDIA Jetson Nano, Orin Nano, or Orin NX
  - Jetson Nano: $99-149 (entry-level, 4GB RAM)
  - Orin Nano: $499 (128 CUDA cores, 8GB RAM)
  - Orin NX: $599 (1024 CUDA cores, 16GB RAM)
- **Sensors** (any of):
  - **Camera**: Raspberry Pi Camera Module v2 ($25)
  - **Lidar**: RPLidar A1 ($99) or Slamtec A2 ($299)
  - **IMU**: MPU6050 ($5-10)
  - **Depth Camera**: Intel RealSense D435 ($299)
- **Accessories**:
  - Power supply (5V/4A for Nano, barrel jack for Orin)
  - microSD card (64GB+, UHS-1 or better)
  - Cooling fan (recommended for continuous use)
  - USB peripherals (keyboard, mouse for setup)

#### Capabilities (Beyond Tier 2)
- **Real Sensor Integration**: Physical hardware data collection
  - Camera-based computer vision
  - Lidar-based SLAM (Simultaneous Localization and Mapping)
  - IMU-based state estimation
  - Depth perception with RealSense
- **Edge AI Deployment**: On-device inference
  - TensorRT optimization
  - YOLOv8 object detection at 30+ FPS
  - VLA (Vision-Language-Action) models
  - Real-time decision making
- **ROS 2 on Edge**: Production robot software stack
  - Sensor drivers (camera, lidar, IMU)
  - Perception pipelines
  - Navigation stack (Nav2)
  - Edge-cloud coordination

#### Content Examples
- Setting up Jetson development environment
- Camera calibration and image processing
- Lidar-based mapping and localization
- TensorRT model optimization
- Real-time object detection and tracking
- Building autonomous navigation systems
- Edge AI for robotics applications

#### Limitations
- **No full robot**: Still need to integrate with robot platform
- **Hardware cost**: $300-1000 depending on sensors
- **Deployment constraints**: Power, thermal, compute limits

#### Implementation Strategy
- Assume Tier 1 & 2 foundations (theory + simulation)
- Focus on bridging simulation to reality
- Provide Tier 1 fallback using sample sensor data
- Include troubleshooting guides for hardware issues

---

### Tier 4: Physical Robot (Full System Integration)
**Target**: Students with access to physical robot platforms

#### Equipment Requirements (Beyond Tier 3)
- **Robot Platform** (one of):
  - **Unitree Go2**: $1600 quadruped robot
    - 12 DOF, max speed 5 m/s
    - IMU, foot force sensors, depth cameras
    - ROS 2 SDK, Sport/AI mode
  - **Unitree G1**: ~$16,000 humanoid robot
    - 23-43 DOF (arm variants)
    - Force-torque sensors, vision system
    - Whole-body control, teleoperation
  - **TurtleBot 4**: $1295 mobile robot
    - Differential drive, lidar, camera
    - Create 3 base, ROS 2 native
  - **Custom Build**: Varies ($500-5000)
    - Chassis, motors, wheels
    - Motor controllers, battery
    - Onboard computer (Jetson)
- **Safety Equipment**:
  - Protective barriers or safety zone
  - Emergency stop button (physical)
  - First aid kit
  - Safety glasses (for workshop environments)
- **Workspace**:
  - Dedicated robot testing area (10x10 ft minimum)
  - Flat, obstacle-free floor
  - Proper lighting for vision systems
  - Charging station

#### Capabilities (Beyond Tier 3)
- **Full System Integration**: Complete robot operation
  - Hardware-software integration
  - Motor control and actuation
  - Real-world perception
  - Physical manipulation (for humanoids/arms)
- **Real-World Testing**: Actual deployment scenarios
  - Navigation in real environments
  - Human-robot interaction
  - Fail-safe and recovery behaviors
  - Performance benchmarking
- **Advanced Robotics**: Cutting-edge applications
  - Whole-body motion planning (humanoids)
  - Quadruped locomotion (rough terrain)
  - Object manipulation and grasping
  - Multi-modal perception (vision + tactile)

#### Content Examples
- Robot platform setup and calibration
- Low-level motor control
- Whole-body motion planning for humanoids
- Quadruped gait generation and terrain adaptation
- Vision-based manipulation
- Human-robot collaboration
- Safety-critical system design
- Real-world deployment and field testing

#### Limitations
- **High cost**: $1600-$50,000+ depending on platform
- **Space requirements**: Need dedicated workspace
- **Safety risks**: Requires proper training and precautions
- **Maintenance**: Ongoing hardware upkeep and repairs

#### Implementation Strategy
- Assume all prior tiers mastered (theory, simulation, edge AI)
- Focus on practical deployment and troubleshooting
- Provide extensive Tier 1-3 fallbacks (video demos, simulation)
- Emphasize safety protocols and risk mitigation
- Partner with institutions for shared robot access

---

## Tier Transition Guidelines

### For Content Authors

#### When to Use Each Tier

| Content Type | Recommended Tier | Justification |
|--------------|------------------|---------------|
| **Conceptual Learning** | Tier 1 | Theory works anywhere |
| **Code Tutorials** | Tier 1 | Pyodide/Colab sufficient |
| **Simulation Basics** | Tier 1 | Use cloud simulators |
| **Advanced Simulation** | Tier 2 | GPU acceleration needed |
| **Sensor Integration** | Tier 3 | Real hardware required |
| **Robot Deployment** | Tier 4 | Physical platform needed |

#### Tier 1 Fallback Strategy

Every higher-tier lesson MUST provide one of:

1. **Sample Data**: Pre-recorded sensor data for analysis
   - Example: Lidar scans from real environment
   - Example: Camera images with ground truth labels

2. **Simulation Equivalent**: Cloud-based alternative
   - Example: MockROS for ROS 2 concepts
   - Example: Web-based Gazebo for navigation

3. **Video Demonstration**: Show real hardware in action
   - Example: Record Jetson running inference
   - Example: Demo robot performing task

4. **Conceptual Explanation**: Understand principles without hardware
   - Example: Explain sensor fusion algorithms
   - Example: Diagram motor control loops

#### Marking Tier-Specific Content

Use frontmatter metadata:

```yaml
---
title: "Advanced Isaac Sim Rendering"
hardware_tier: 2  # Minimum tier required
tier1_fallback: "cloud-isaac-sim"  # How Tier 1 students access this
tier1_fallback_url: "/lessons/cloud-isaac-sim-setup"
---
```

Use inline markers for optional content:

```markdown
## Local Setup (Tier 2+)

<HardwareGate minTier={2}>

If you have an RTX GPU, you can run Isaac Sim locally for better performance.

[Local installation instructions...]

</HardwareGate>

<CloudFallback>

**Don't have an RTX GPU?** Use [NVIDIA's cloud streaming](link) instead.

</CloudFallback>
```

### For Platform Developers

#### Personalization Filter Logic

```python
# User profile
user_tier = user.hardware_tier  # 1-4

# Query Qdrant with tier filter
results = qdrant.search(
    collection="lessons",
    query_vector=embedding,
    query_filter={
        "must": [
            {"key": "hardware_tier", "range": {"lte": user_tier}}
        ]
    }
)
# Returns only content user's hardware can support
```

#### UI Tier Indicators

```tsx
<LessonCard lesson={lesson}>
  <TierBadge tier={lesson.hardware_tier}>
    {tier === 1 && "☁️ Cloud"}
    {tier === 2 && "🖥️ RTX GPU"}
    {tier === 3 && "🔌 Jetson"}
    {tier === 4 && "🤖 Physical Robot"}
  </TierBadge>
</LessonCard>
```

### For Students

#### How to Know Your Tier

**Tier 1**: You have
- ✅ Laptop or desktop computer
- ✅ Internet connection
- ✅ Web browser
→ **You can complete the entire course!**

**Tier 2**: You additionally have
- ✅ NVIDIA RTX GPU (2060+ or better)
- ✅ Ubuntu 22.04 or Linux VM
- ✅ 100GB+ storage
→ **You can run advanced simulations locally**

**Tier 3**: You additionally have
- ✅ NVIDIA Jetson (Nano, Orin Nano/NX)
- ✅ Camera, Lidar, or depth sensor
- ✅ Basic electronics knowledge
→ **You can work with real sensors and edge AI**

**Tier 4**: You additionally have
- ✅ Physical robot (Unitree, TurtleBot, or custom)
- ✅ Safe testing workspace
- ✅ Budget for maintenance/repairs
→ **You can deploy to real robots**

#### Upgrading Your Tier

Students can progress through tiers as they gain access to equipment. Recommended upgrade path:

1. **Start Tier 1**: Master fundamentals using cloud tools (FREE)
2. **Add Tier 2**: Upgrade PC or rent cloud GPU (~$1-2/hour or $1000-2000 PC)
3. **Add Tier 3**: Get Jetson starter kit (~$300-600)
4. **Add Tier 4**: Access institution robot or purchase platform ($1600+)

---

## Tier Validation Checklist

### For Authors (Before Publishing)

- [ ] **Tier classification correct?**
  - Hardware requirements clearly stated
  - Minimum tier matches actual requirements

- [ ] **Tier 1 fallback exists?** (for Tier 2-4 content)
  - Sample data provided, OR
  - Cloud alternative available, OR
  - Video demonstration included, OR
  - Conceptual explanation sufficient

- [ ] **Frontmatter complete?**
  - `hardware_tier: 1-4` specified
  - `tier1_fallback:` method documented (if > Tier 1)

- [ ] **Content tested?**
  - Verified on target tier hardware
  - Fallback path tested by Tier 1 tester

### For Platform (Automated Checks)

- [ ] All lessons have `hardware_tier` field
- [ ] Tier 2-4 lessons have `tier1_fallback` method
- [ ] Qdrant indexes include `hardware_tier` for fast filtering
- [ ] User profiles capture hardware tier during onboarding
- [ ] Search results filter by user's tier
- [ ] Analytics track tier distribution

---

## Examples in Practice

### Example 1: ROS 2 Nodes Tutorial

**Tier 1 Version** (Universal):
```markdown
---
title: "Creating ROS 2 Nodes"
hardware_tier: 1
---

# Creating ROS 2 Nodes

Learn ROS 2 publisher-subscriber pattern using MockROS in your browser.

## Setup

1. Open MockROS Playground: [link]
2. No installation required!

## Code

```python
# Runs in browser via Pyodide
import mockros as rclpy
# ... rest of tutorial
```
```

**Tier 2 Enhancement**:
```markdown
<HardwareGate minTier={2}>

## Local ROS 2 Setup (Optional)

If you have Ubuntu 22.04, install native ROS 2:

```bash
sudo apt install ros-humble-desktop
```

Performance benefits: Native execution, better debugging tools.

</HardwareGate>
```

### Example 2: Lidar SLAM Lesson

**Tier 3 Content with Fallbacks**:
```markdown
---
title: "Lidar-Based SLAM"
hardware_tier: 3  # Requires Jetson + Lidar
tier1_fallback: "sample-data"
tier1_fallback_url: "/datasets/slam-sample-scans"
---

# Lidar-Based SLAM

## For Tier 3 Students (Jetson + Lidar)

Connect your RPLidar A1 to Jetson and run live SLAM:

[Hardware setup instructions...]

<CloudFallback>

## For Tier 1-2 Students

Download our sample lidar scans and run SLAM on the data:

1. Get sample data: [download link to .bag file]
2. Use cloud-based ROS 2: [link]
3. Visualize in browser: [rviz.js link]

You'll learn the same algorithms without hardware!

</CloudFallback>
```

### Example 3: Humanoid Walking Control

**Tier 4 Content with Full Fallback Chain**:
```markdown
---
title: "Humanoid Whole-Body Walking"
hardware_tier: 4  # Requires Unitree G1
tier1_fallback: "simulation-demo"
tier2_fallback: "isaac-sim"
tier3_fallback: "recorded-data"
---

# Humanoid Whole-Body Walking

## Tier 4: Real Robot (Unitree G1)

Deploy walking controller to real humanoid:

[Safety protocols, hardware setup...]

## Tier 2-3: Simulation

Practice in Isaac Sim with humanoid model:

- Tier 2: Local Isaac Sim (RTX GPU)
- Tier 3: Deploy controller to Jetson, test with simulated sensors

## Tier 1: Watch & Learn

Watch video demonstration: [embedded video]
Study the code: [GitHub repo]
Analyze recorded data: [dataset link]
Answer conceptual questions: [quiz]
```

---

## Hardware Acquisition Resources

### Budget-Conscious Tier Upgrades

**Tier 1 → Tier 2** ($0-50/month):
- **Cloud GPU rental**: RunPod, Vast.ai (~$0.50-2/hour)
- **Google Colab Pro**: $10/month (GPU access)
- **Paperspace Gradient**: Free tier + $8/month for GPU

**Tier 2 → Tier 3** ($300-600):
- **Jetson Nano 4GB**: $99-149 (refurbished)
- **Camera Module**: $25
- **RPLidar A1**: $99
- **Accessories**: ~$50 (SD card, power, fan)

**Tier 3 → Tier 4** ($1600-3000):
- **Unitree Go2**: $1600 (edu discount available)
- **TurtleBot 4**: $1295 (standard model)
- **Custom robot build**: $500-2000 (DIY)

### Institutional Access

Many students can access Tier 4 equipment through:
- **University robotics labs**: Free for enrolled students
- **Makerspaces**: Shared robot platforms
- **Robotics clubs**: Group purchases
- **Research projects**: Grant-funded equipment

### Financial Aid

- **Course scholarships**: Cover cloud compute costs
- **Hardware loans**: Borrow Jetson/robots during course
- **Group projects**: Share physical robot among 3-5 students

---

## Tier Distribution Analytics

**Expected Distribution** (based on RoboLearn data):
- **Tier 1**: 70-80% of students (primary target)
- **Tier 2**: 15-20% of students (gaming PCs, grad students)
- **Tier 3**: 5-10% of students (hobbyists, researchers)
- **Tier 4**: 1-5% of students (institutions, companies, enthusiasts)

**Content Allocation**:
- 100% of lessons must work for Tier 1
- 30-40% offer Tier 2 enhancements
- 10-15% include Tier 3 integration
- 5-10% feature Tier 4 deployment

---

## Revision History

| Version | Date | Changes |
|---------|------|---------|
| 1.0.0 | 2025-12-27 | Initial release - extracted from RoboLearn reference |

---

## References

- RoboLearn `.cursorrules` file (Hardware Tier section)
- NVIDIA Jetson documentation (hardware specs)
- Unitree robotics specifications (Go2, G1 platforms)
- NVIDIA Isaac Sim system requirements

---

**Next Steps**: Use this tier system when:
1. Creating lesson content (classify by minimum tier)
2. Building skills (lesson-generator, content-hardware-classifier)
3. Implementing personalization (filter by user's tier)
4. Designing user onboarding (collect hardware tier)
