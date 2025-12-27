# Robot Simulation Tools Reference

> **Purpose**: Compare major robot simulation platforms for Physical AI education
> **Audience**: Content creators, lesson designers, skill/agent builders
> **Last Updated**: 2025-12-27

---

## Overview

This reference compares four major simulation platforms used in Physical AI and robotics education. Each tool serves different use cases based on hardware availability, learning objectives, and deployment targets.

### Quick Comparison Matrix

| Feature | Gazebo Classic | Gazebo Sim (Ignition) | NVIDIA Isaac Sim | Unity Robotics |
|---------|----------------|----------------------|------------------|----------------|
| **Hardware Tier** | 1-2 | 2 | 2-3 | 2 |
| **ROS 2 Integration** | Excellent | Excellent | Good | Good |
| **Physics Accuracy** | Good | Very Good | Excellent | Good |
| **Sensor Simulation** | Good | Very Good | Excellent | Very Good |
| **Ray Tracing** | No | Limited | Yes (RTX) | Yes |
| **AI Training** | Limited | Limited | Excellent | Good |
| **Learning Curve** | Medium | Medium | Steep | Medium |
| **Cost** | Free | Free | Free | Free (Personal) |
| **Best For** | ROS 2 basics | Advanced robotics | AI training | Game-like sims |

---

## Tool 1: Gazebo Classic (Gazebo 11)

### Description
The original Gazebo simulator, widely used in ROS 1 and early ROS 2 education. Being phased out in favor of Gazebo Sim but still commonly used.

### Hardware Requirements
- **Minimum** (Tier 1):
  - CPU: Dual-core 2.0 GHz
  - RAM: 4GB
  - GPU: Intel integrated graphics
  - OS: Ubuntu 20.04/22.04, macOS, Windows (WSL2)
- **Recommended** (Tier 2):
  - CPU: Quad-core 3.0 GHz
  - RAM: 8GB
  - GPU: NVIDIA GTX 1050 or equivalent
  - OS: Ubuntu 22.04

### ROS 2 Integration
```xml
<!-- Launch file example -->
<launch>
  <include file="$(find gazebo_ros)/launch/empty_world.launch"/>
  <node name="spawn_robot" pkg="gazebo_ros" type="spawn_model"
        args="-urdf -model my_robot -param robot_description"/>
</launch>
```

**Key Packages**:
- `gazebo_ros_pkgs`: ROS 2 interface
- `gazebo_plugins`: Sensors, controllers
- `gazebo_models`: Pre-built robot models

### Strengths
- ✅ Mature, stable, well-documented
- ✅ Large community and model library
- ✅ Works on Tier 1 hardware (cloud-based via RoboMaker)
- ✅ Excellent ROS 2 integration
- ✅ Good physics for mobile robots

### Limitations
- ❌ Aging codebase (monolithic architecture)
- ❌ Limited sensor realism (cameras, LiDAR)
- ❌ No ray tracing
- ❌ Not optimized for multi-robot simulation
- ❌ End-of-life in favor of Gazebo Sim

### When to Use
- **L1 (Manual Foundation)**: Teaching ROS 2 basics with simple robots
- **Tier 1-2**: Students without high-end GPUs
- **Mobile robots**: TurtleBot, differential drive, simple manipulators
- **Prototyping**: Quick testing of ROS 2 nodes

### Setup Guide (Ubuntu 22.04 + ROS 2 Humble)
```bash
# Install Gazebo Classic
sudo apt install gazebo11 libgazebo11-dev

# Install ROS 2 Gazebo packages
sudo apt install ros-humble-gazebo-ros-pkgs

# Verify installation
gazebo --version  # Should show 11.x.x

# Test with TurtleBot3
export TURTLEBOT3_MODEL=burger
ros2 launch turtlebot3_gazebo empty_world.launch.py
```

---

## Tool 2: Gazebo Sim (Ignition Gazebo)

### Description
Next-generation Gazebo, rewritten with modular architecture. Now called "Gazebo Sim" (previously "Ignition Gazebo"). Default simulator for ROS 2 Humble and newer.

### Hardware Requirements
- **Minimum** (Tier 2):
  - CPU: Quad-core 2.5 GHz
  - RAM: 8GB
  - GPU: NVIDIA GTX 1650 or AMD RX 5500
  - OS: Ubuntu 22.04
- **Recommended** (Tier 2):
  - CPU: 8-core 3.5 GHz
  - RAM: 16GB
  - GPU: NVIDIA RTX 3060 or better
  - OS: Ubuntu 22.04

### ROS 2 Integration
```python
# Python launch file
from launch import LaunchDescription
from launch_ros.actions import Node

def generate_launch_description():
    return LaunchDescription([
        Node(
            package='ros_gz_bridge',
            executable='parameter_bridge',
            arguments=['/model/robot/cmd_vel@geometry_msgs/msg/Twist@gz.msgs.Twist'],
        )
    ])
```

**Key Packages**:
- `ros_gz`: ROS 2 ↔ Gazebo Sim bridge
- `ros_gz_sim`: Simulation interface
- `ros_gz_bridge`: Topic/service bridging

### Strengths
- ✅ Modern architecture (plugin-based, distributed)
- ✅ Better performance than Classic
- ✅ Improved sensor realism (cameras, depth)
- ✅ Multi-robot scaling
- ✅ Active development and ROS 2 focus
- ✅ SDF (Simulation Description Format) standardization

### Limitations
- ❌ Requires Tier 2 hardware (GPU needed)
- ❌ Smaller model library than Classic (growing)
- ❌ Breaking changes between versions
- ❌ Limited ray tracing (basic only)

### When to Use
- **L2 (AI Collaboration)**: Students using AI for sensor processing
- **Tier 2+**: Local simulation with good GPU
- **Multi-robot systems**: Swarms, fleets
- **Sensor-heavy applications**: LiDAR SLAM, vision
- **Production ROS 2**: Humble, Iron, Rolling

### Setup Guide (Ubuntu 22.04 + ROS 2 Humble)
```bash
# Install Gazebo Sim (Fortress)
sudo apt install gz-fortress

# Install ROS 2 Gazebo Sim packages
sudo apt install ros-humble-ros-gz

# Verify installation
gz sim --version  # Should show Fortress

# Test with example world
gz sim shapes.sdf

# Bridge to ROS 2
ros2 run ros_gz_bridge parameter_bridge /topic@std_msgs/msg/String@gz.msgs.StringMsg
```

---

## Tool 3: NVIDIA Isaac Sim

### Description
GPU-accelerated robot simulation built on NVIDIA Omniverse. Designed for AI training with photorealistic rendering, advanced physics, and synthetic data generation.

### Hardware Requirements
- **Minimum** (Tier 2):
  - CPU: Intel i7 or AMD Ryzen 7
  - RAM: 32GB
  - GPU: NVIDIA RTX 2070 (8GB VRAM)
  - OS: Ubuntu 20.04/22.04, Windows 10/11
- **Recommended** (Tier 3):
  - CPU: Intel i9 or AMD Ryzen 9
  - RAM: 64GB
  - GPU: NVIDIA RTX 4080 or A6000 (16GB+ VRAM)
  - OS: Ubuntu 22.04

### ROS 2 Integration
```python
# Isaac Sim Python API
import omni
from omni.isaac.kit import SimulationApp
simulation_app = SimulationApp({"headless": False})

from omni.isaac.core import World
from omni.isaac.ros2_bridge import ROS2Bridge

# Create ROS 2 bridge
bridge = ROS2Bridge()
world = World()

# Publish camera to ROS 2
bridge.create_camera_publisher(
    "/camera/rgb",
    world.stage.GetPrimAtPath("/World/Camera")
)
```

**Key Features**:
- **ROS 2 Bridge**: Native topics, services, actions
- **Synthetic Data**: Labeled images, depth, segmentation
- **PhysX 5**: NVIDIA's advanced physics engine
- **RTX Ray Tracing**: Photorealistic rendering

### Strengths
- ✅ **Best physics accuracy** (PhysX 5 with GPU acceleration)
- ✅ **Photorealistic sensors** (cameras, LiDAR with ray tracing)
- ✅ **AI/ML integration** (PyTorch, TensorFlow, RL frameworks)
- ✅ **Synthetic data generation** (domain randomization, labeling)
- ✅ **USD format** (Universal Scene Description - industry standard)
- ✅ **Jetson deployment path** (sim-to-real pipeline)

### Limitations
- ❌ **Steep learning curve** (Omniverse ecosystem)
- ❌ **Heavy GPU requirements** (RTX 2070 minimum, 4080+ recommended)
- ❌ **Large download size** (~50GB)
- ❌ **Not cloud-friendly** (requires local RTX GPU)
- ❌ **ROS 2 bridge less mature** than Gazebo

### When to Use
- **L3 (Intelligence Creation)**: Training VLA models, RL policies
- **Tier 2-3**: Students with RTX GPUs or Jetson devices
- **AI training**: Reinforcement learning, imitation learning
- **Humanoid robots**: Complex articulation, contact-rich tasks
- **Sim-to-real**: Photorealistic training → Jetson deployment
- **Computer vision**: Synthetic dataset generation

### Setup Guide (Ubuntu 22.04)
```bash
# Download Isaac Sim (requires NVIDIA account)
# https://developer.nvidia.com/isaac-sim
# Install via Omniverse Launcher

# After installation, launch
~/.local/share/ov/pkg/isaac_sim-*/isaac-sim.sh

# Test ROS 2 bridge
# In Isaac Sim GUI: Window → Extensions → ROS2 Bridge
# Enable extension and verify /isaac_sim topics

# Python standalone example
cd ~/.local/share/ov/pkg/isaac_sim-*/standalone_examples/api/omni.isaac.ros2_bridge
./python.sh camera.py
```

**ROS 2 Installation** (in Isaac Sim Python):
```bash
# Isaac Sim uses its own Python, install ROS 2 deps
~/.local/share/ov/pkg/isaac_sim-*/python.sh -m pip install rclpy
```

---

## Tool 4: Unity Robotics

### Description
Unity game engine adapted for robotics simulation via the Unity Robotics Hub. Combines game-quality graphics with ROS integration for engaging simulations.

### Hardware Requirements
- **Minimum** (Tier 1-2):
  - CPU: Quad-core 2.5 GHz
  - RAM: 8GB
  - GPU: NVIDIA GTX 1060 or AMD RX 580
  - OS: Ubuntu 20.04/22.04, Windows 10/11, macOS
- **Recommended** (Tier 2):
  - CPU: 8-core 3.0 GHz
  - RAM: 16GB
  - GPU: NVIDIA RTX 3060
  - OS: Ubuntu 22.04 or Windows 11

### ROS 2 Integration
```csharp
// Unity C# script
using Unity.Robotics.ROSTCPConnector;
using RosMessageTypes.Geometry;

public class TwistPublisher : MonoBehaviour
{
    ROSConnection ros;

    void Start()
    {
        ros = ROSConnection.GetOrCreateInstance();
        ros.RegisterPublisher<TwistMsg>("/cmd_vel");
    }

    void Update()
    {
        var twist = new TwistMsg();
        twist.linear.x = Input.GetAxis("Vertical");
        ros.Publish("/cmd_vel", twist);
    }
}
```

**Key Packages**:
- **ROS-TCP-Connector**: Unity ↔ ROS bridge (WebSocket)
- **URDF Importer**: Import robot URDF into Unity
- **Articulation Body**: Unity's physics for robots

### Strengths
- ✅ **Best visuals** (game-quality rendering)
- ✅ **Engaging UX** (gamification potential)
- ✅ **Cross-platform** (Windows, macOS, Linux, WebGL)
- ✅ **Asset store** (environments, sensors, robots)
- ✅ **ML-Agents** (Unity's RL framework)
- ✅ **WebGL builds** (run in browser - Tier 1 friendly)

### Limitations
- ❌ **Physics less accurate** than Gazebo/Isaac (optimized for games)
- ❌ **ROS 2 integration** requires separate TCP bridge (adds latency)
- ❌ **URDF support** incomplete (manual fixes often needed)
- ❌ **Learning curve** (Unity UI and C# scripting)

### When to Use
- **L1 (Manual Foundation)**: Engaging visual introductions
- **Tier 1**: WebGL builds for browser-based learning
- **Tier 2**: Local Unity Editor for interactive development
- **Gamified learning**: Points, challenges, leaderboards
- **Non-ROS robotics**: When ROS isn't core focus
- **Visual demonstrations**: Marketing, outreach, demos

### Setup Guide (Ubuntu 22.04)
```bash
# Install Unity Hub
wget https://public-cdn.cloud.unity3d.com/hub/prod/UnityHub.AppImage
chmod +x UnityHub.AppImage
./UnityHub.AppImage

# Install Unity Editor (2022.3 LTS recommended)
# Via Unity Hub: Installs → Add → 2022.3.x

# Create new project: 3D (URP template)

# Install Unity Robotics packages via Package Manager:
# Window → Package Manager → Add package from git URL
# 1. https://github.com/Unity-Technologies/ROS-TCP-Connector.git?path=/com.unity.robotics.ros-tcp-connector
# 2. https://github.com/Unity-Technologies/URDF-Importer.git?path=/com.unity.robotics.urdf-importer

# Install ROS 2 endpoint (on Ubuntu)
sudo apt install ros-humble-ros-tcp-endpoint
ros2 run ros_tcp_endpoint default_server_endpoint --ros-args -p ROS_IP:=0.0.0.0
```

---

## Decision Framework: Which Simulator to Use?

### By Hardware Tier

**Tier 1 (Laptop only)**:
- **Primary**: Gazebo Classic (via cloud/RoboMaker) or Unity WebGL
- **Rationale**: Lightweight, browser-accessible
- **Limitation**: No local simulation

**Tier 2 (Laptop + RTX GPU)**:
- **Primary**: Gazebo Sim or Isaac Sim (RTX 2070+)
- **Alternative**: Unity (good visuals, lower GPU demand)
- **Rationale**: Best balance of realism and accessibility

**Tier 3 (Jetson)**:
- **Primary**: Isaac Sim → Jetson deployment
- **Rationale**: NVIDIA ecosystem, sim-to-real pipeline
- **Note**: Simulation runs on dev PC, deployment on Jetson

**Tier 4 (Physical robot)**:
- **Primary**: Gazebo Sim or Isaac Sim (for testing before hardware)
- **Rationale**: Validate algorithms safely before physical deployment

### By Learning Objective

**ROS 2 fundamentals** (nodes, topics, services):
- → **Gazebo Classic or Gazebo Sim**
- Reason: Best ROS integration, focus on architecture not graphics

**Computer vision** (object detection, SLAM):
- → **Isaac Sim or Unity**
- Reason: Photorealistic sensors, synthetic data

**Reinforcement learning** (navigation, manipulation):
- → **Isaac Sim** (best) or **Unity ML-Agents**
- Reason: GPU acceleration, domain randomization

**Humanoid robotics** (bipedal walking, dexterous manipulation):
- → **Isaac Sim**
- Reason: Best physics (PhysX 5), contact-rich simulation

**Engagement/demos** (outreach, marketing):
- → **Unity**
- Reason: Best visuals, gamification, WebGL deployment

### By Development Stage

**Prototyping** (quick iteration):
- → **Gazebo Classic or Gazebo Sim**
- Reason: Fast startup, simple SDF/URDF

**Training AI models**:
- → **Isaac Sim**
- Reason: Synthetic data, GPU parallelization

**Production testing**:
- → **Gazebo Sim or Isaac Sim**
- Reason: Accurate physics, representative sensors

**Educational content**:
- → **Gazebo Sim** (Tier 2) or **Unity WebGL** (Tier 1)
- Reason: Accessibility vs realism tradeoff

---

## Multi-Simulator Strategy

For comprehensive Physical AI education, use **multiple simulators**:

### Week 1-4: ROS 2 Basics
- **Tool**: Gazebo Classic or Gazebo Sim
- **Hardware**: Tier 1-2
- **Focus**: Pub/sub, services, parameters, launch files
- **Reason**: Minimize simulation complexity, focus on ROS

### Week 5-8: Sensor Integration
- **Tool**: Gazebo Sim (Tier 2) or Isaac Sim (Tier 2-3)
- **Hardware**: Tier 2+
- **Focus**: Camera, LiDAR, IMU, sensor fusion
- **Reason**: Need realistic sensor simulation

### Week 9-10: AI Training
- **Tool**: Isaac Sim
- **Hardware**: Tier 2-3 (RTX GPU)
- **Focus**: RL, imitation learning, VLA models
- **Reason**: GPU acceleration, synthetic data

### Week 11-12: Deployment
- **Tool**: Real robot (Tier 4) or Isaac Sim → Jetson
- **Hardware**: Tier 3-4
- **Focus**: Sim-to-real transfer, edge deployment
- **Reason**: Validate on real hardware

---

## Lesson Planning Guidelines

### Tier 1 Lessons (No GPU)
```yaml
hardware_tier: 1
simulator_options:
  - "Gazebo Classic (cloud-based via AWS RoboMaker)"
  - "Unity WebGL (browser-based)"
  - "MockROS (Python-only, no 3D visualization)"
note: "MUST provide non-GPU path for every concept"
```

### Tier 2 Lessons (Local GPU)
```yaml
hardware_tier: 2
simulator_options:
  - "Gazebo Sim (local)"
  - "Isaac Sim (RTX 2070+)"
  - "Unity (local editor)"
performance_note: "Provide settings for mid-range GPUs (RTX 3060)"
```

### Tier 3 Lessons (Jetson)
```yaml
hardware_tier: 3
simulator_options:
  - "Isaac Sim (dev PC) → Deploy to Jetson"
deployment_target: "Jetson Orin Nano or AGX"
note: "Simulation on GPU workstation, deployment on edge device"
```

---

## Common Pitfalls and Solutions

### Pitfall 1: Physics Discrepancies
**Problem**: Sim-to-real gap (works in simulation, fails on robot)

**Solutions**:
- Use domain randomization (Isaac Sim's random lighting, friction, mass)
- Tune physics parameters to match real robot
- Test incrementally (sim → sim-with-noise → real)

### Pitfall 2: Sensor Noise
**Problem**: Simulated sensors too perfect

**Solutions**:
- Add Gaussian noise to camera images (`<noise>` in SDF)
- Simulate LiDAR dropouts and reflections
- Use Isaac Sim's RTX sensors (more realistic)

### Pitfall 3: Version Mismatches
**Problem**: Gazebo Classic vs Gazebo Sim incompatible models

**Solutions**:
- Clearly specify version in lessons (`gz-fortress`, `gazebo11`)
- Provide conversion scripts (SDF v1.6 → v1.9)
- Maintain separate model repositories

### Pitfall 4: GPU Memory
**Problem**: Isaac Sim crashes on RTX 2070 (8GB VRAM)

**Solutions**:
- Reduce scene complexity (fewer objects, lower poly meshes)
- Lower RTX settings (ray bounces, shadow resolution)
- Use headless mode for training (`--headless` flag)

---

## Integration with Hardware Tiers

Reference: See `knowledge/hardware-tiers/tier-definitions.md` for full tier descriptions.

### Tier 1 → Cloud Simulation
- **AWS RoboMaker**: Gazebo Classic in cloud
- **Unity WebGL**: Build simulation for browser
- **Replit/Colab**: MockROS (Python-only)

### Tier 2 → Local Simulation
- **Gazebo Sim**: Primary for ROS 2 education
- **Isaac Sim**: For AI/ML students with RTX GPUs
- **Unity**: For visually engaging lessons

### Tier 3 → Sim-to-Real Pipeline
- **Dev PC** (RTX 4080): Isaac Sim training
- **Jetson Orin**: Deploy trained models
- **ROS 2 bridge**: Seamless code transfer

### Tier 4 → Physical Validation
- **Simulation**: Pre-test algorithms safely
- **Hardware**: TurtleBot 4, Unitree robots
- **Workflow**: Sim (Gazebo/Isaac) → Hardware

---

## Simulator Selection Checklist

When planning a lesson, ask:

1. **Hardware tier**? (1-4) → Determines simulator options
2. **Learning objective**? (ROS basics, AI, vision) → Gazebo vs Isaac vs Unity
3. **Proficiency level**? (A1-C2) → Complexity of simulation setup
4. **Physics requirements**? (Arcade vs realistic) → Unity vs Gazebo vs Isaac
5. **Sensor realism**? (Basic vs photorealistic) → Classic vs Sim vs Isaac
6. **AI training**? (Yes/No) → Isaac Sim preferred
7. **Engagement priority**? (Learning vs fun) → Gazebo vs Unity

**Example Decision**:
```yaml
lesson: "Create a ROS 2 navigation stack"
hardware_tier: 2
proficiency: B1
simulator: "Gazebo Sim"
rationale: "Good ROS 2 integration, adequate sensor realism, runs on mid-range GPU"
alternative_tier_1: "Gazebo Classic on AWS RoboMaker"
```

---

## References

- **Gazebo Classic**: https://classic.gazebosim.org/
- **Gazebo Sim**: https://gazebosim.org/
- **Isaac Sim**: https://developer.nvidia.com/isaac-sim
- **Unity Robotics**: https://github.com/Unity-Technologies/Unity-Robotics-Hub
- **ROS 2 + Gazebo**: https://github.com/ros-simulation/gazebo_ros_pkgs
- **ROS 2 + Isaac**: https://docs.omniverse.nvidia.com/isaacsim/latest/ros2_tutorials.html

---

## Changelog

- **2025-12-27**: Initial version covering Gazebo Classic, Gazebo Sim, Isaac Sim, Unity
- Future: Add MuJoCo, PyBullet, CoppeliaSim comparisons
