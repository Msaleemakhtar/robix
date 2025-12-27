# Physical AI & Humanoid Robotics Vocabulary
## Comprehensive Glossary of Key Terms

**Version**: 1.0.0
**Last Updated**: 2025-12-27
**Purpose**: Define essential terminology for Physical AI and robotics education
**Target Audience**: Students (A1-C2 proficiency levels)

---

## How to Use This Glossary

- **Terms are alphabetized** within each category for easy lookup
- **Cross-references** are indicated with → pointing to related terms
- **Proficiency tags**: [A1] Beginner, [B1] Intermediate, [C2] Advanced
- **Examples** provided for complex concepts
- **See also** links connect related concepts

---

## A. ROS 2 (Robot Operating System 2) Terminology

### Action [B1]
**Definition**: Long-running, goal-oriented task with feedback and ability to cancel.
**Example**: Navigating to a waypoint (can take minutes, provides progress updates)
**Components**: Goal, Feedback, Result
**See also**: → Service, → Topic
**Usage**: Use actions when operation takes time and you need progress feedback.

### Action Client [B1]
**Definition**: Node that sends goals to an action server and receives feedback/results.
**Relationship**: Complementary to → Action Server
**Example**: Navigation controller sending goal to move_base action server

### Action Server [B1]
**Definition**: Node that executes action goals and provides feedback/results.
**Responsibilities**: Accept/reject goals, execute tasks, send feedback, return results
**Example**: move_base node navigating robot to goal pose

### Bag File [A2]
**Definition**: Recorded ROS 2 messages stored in a file for playback.
**Format**: `.bag` or `.db3` (SQLite database)
**Use cases**: Testing with real data, debugging, sharing datasets
**Command**: `ros2 bag record /topic_name`
**See also**: → rosbag2

### Build System [B1]
**Definition**: Tools that compile ROS 2 packages (colcon, ament).
**Primary tool**: `colcon` (collective construction)
**Commands**: `colcon build`, `colcon test`
**See also**: → Workspace, → Package

###Callback [B1]
**Definition**: Function automatically called when message/service/timer triggers.
**Pattern**: Event-driven programming
**Example**: `timer_callback()` executes every 100ms when timer fires
**See also**: → Timer, → Subscriber

### Client [A2]
**Definition**: Node that requests service from a → Service Server.
**Pattern**: Request-response communication
**Example**: Client sends "add(2, 3)" request, server returns "5"
**See also**: → Service, → Service Server

### DDS (Data Distribution Service) [C2]
**Definition**: Underlying middleware that handles ROS 2 communication.
**Standard**: OMG DDS specification
**Implementations**: Fast DDS (default), CycloneDDS, RTI Connext
**Responsibility**: Discovery, message transport, QoS enforcement
**See also**: → QoS, → Discovery

### Discovery [B1]
**Definition**: Automatic process where ROS 2 nodes find each other on network.
**Mechanism**: DDS participant discovery via multicast
**Result**: Nodes learn about available topics, services, actions
**Configuration**: Can configure discovery via environment variables
**See also**: → DDS, → Node

### Domain ID [B1]
**Definition**: Network isolation identifier (0-232) for ROS 2 systems.
**Purpose**: Multiple ROS 2 systems on same network without interference
**Default**: Domain 0
**Configuration**: `export ROS_DOMAIN_ID=5`
**Use case**: Running multiple robots or simulations simultaneously

### Executor [C2]
**Definition**: Component that manages callback execution for one or more nodes.
**Types**: SingleThreadedExecutor, MultiThreadedExecutor
**Responsibility**: Schedules and executes callbacks (subscriptions, timers, services)
**Advanced**: Custom executors for real-time or priority-based scheduling
**See also**: → Callback, → Node

### Interface [B1]
**Definition**: Message/service/action type definition (.msg, .srv, .action files).
**Components**: Field name + data type
**Example**: `geometry_msgs/msg/Twist` defines velocity command structure
**Code generation**: Interfaces compiled into language bindings (Python, C++)
**See also**: → Message, → Service, → Action

### Launch File [A2]
**Definition**: Python script that starts multiple nodes with configuration.
**Format**: Python file using `launch` API
**Benefits**: Start complex systems with one command, configure parameters
**Example**: `ros2 launch my_package my_launch.py`
**See also**: → Node, → Parameter

### Lifecycle Node [C2]
**Definition**: Node with managed states (Unconfigured, Inactive, Active, Finalized).
**Use case**: Deterministic startup/shutdown for production systems
**State transitions**: configure → activate → deactivate → cleanup
**Example**: Camera driver that initializes hardware in configure state
**See also**: → Node, → State Machine

### Message [A1]
**Definition**: Data structure passed between nodes via topics.
**Format**: Defined in .msg files (field name + type)
**Example**: `std_msgs/msg/String` contains single string field
**Standard types**: `std_msgs`, `geometry_msgs`, `sensor_msgs`, `nav_msgs`
**See also**: → Topic, → Publisher, → Subscriber

### Namespace [B1]
**Definition**: Hierarchical name prefix for nodes/topics (like folder paths).
**Format**: `/robot1/camera/image`
**Purpose**: Organize resources, enable multi-robot systems
**Remapping**: Can change namespaces at launch time
**Example**: Two robots use `/robot1/cmd_vel` and `/robot2/cmd_vel`

### Node [A1]
**Definition**: Single-purpose executable that communicates via ROS 2 graph.
**Principle**: One node = one responsibility (modularity)
**Communication**: Via → Topics, → Services, → Actions
**Lifecycle**: Created, spins (processes callbacks), destroyed
**Example**: `camera_node` publishes images, `detector_node` subscribes and detects objects

### Package [A2]
**Definition**: Organizational unit containing related nodes, launch files, configs.
**Structure**: CMakeLists.txt or setup.py, package.xml, src/, launch/
**Installation**: Built with `colcon build`, sourced from workspace
**Discovery**: ROS 2 finds packages via `ROS_PACKAGE_PATH`
**See also**: → Workspace, → Build System

### Parameter [A2]
**Definition**: Configurable value that modifies node behavior at runtime.
**Types**: int, float, string, bool, array
**Access**: Get/set via command line or launch file
**Dynamic**: Can change while node is running
**Example**: `camera_fps` parameter controls capture rate
**See also**: → Node, → Launch File

### Publisher [A1]
**Definition**: Node component that sends messages to a → Topic.
**Pattern**: One-to-many broadcast (multiple subscribers can receive)
**Declaration**: `create_publisher(MessageType, 'topic_name', qos_profile)`
**Publishing**: `publisher.publish(msg)`
**See also**: → Topic, → Subscriber, → Message

### QoS (Quality of Service) [B1]
**Definition**: Policies controlling message delivery reliability and performance.
**Key policies**:
- **Reliability**: RELIABLE (guaranteed) vs BEST_EFFORT (fast but lossy)
- **Durability**: VOLATILE (new subscribers miss old) vs TRANSIENT_LOCAL (get last message)
- **History**: KEEP_LAST(N) vs KEEP_ALL
**Compatibility**: Publisher and subscriber QoS must be compatible
**Use case**: Sensors use BEST_EFFORT (speed), commands use RELIABLE (safety)
**See also**: → Publisher, → Subscriber, → DDS

### rclcpp [B1]
**Definition**: ROS 2 C++ client library.
**Namespace**: `rclcpp::`
**Classes**: Node, Publisher, Subscription, Service, etc.
**Usage**: `#include <rclcpp/rclcpp.hpp>`
**See also**: → rclpy (Python equivalent)

### rclpy [A2]
**Definition**: ROS 2 Python client library.
**Module**: `import rclpy`
**Classes**: Node, Publisher, Subscription, Service, etc.
**Ease of use**: Simpler syntax than C++, good for prototyping
**Performance**: Slower than C++ but sufficient for many applications
**See also**: → rclcpp (C++ equivalent)

### rosbag2 [B1]
**Definition**: Tool for recording and replaying ROS 2 messages.
**Commands**:
- Record: `ros2 bag record -a` (all topics) or `ros2 bag record /topic`
- Play: `ros2 bag play my_bag`
**Storage**: SQLite database (.db3) or MCAP format
**Use cases**: Testing, debugging, dataset collection, offline analysis
**See also**: → Bag File

### Service [A2]
**Definition**: Synchronous request-response communication pattern.
**Characteristics**: Blocks until response received, one-to-one
**Format**: .srv file defines Request and Response message types
**Example**: `add_two_ints` service takes two ints, returns sum
**When to use**: Quick operations (< 1 second), need immediate result
**See also**: → Service Server, → Client, → Action

### Service Server [A2]
**Definition**: Node that provides a service and responds to requests.
**Declaration**: `create_service(ServiceType, 'service_name', callback)`
**Callback**: Function that processes request and returns response
**Example**: Calculator service that adds/subtracts numbers
**See also**: → Service, → Client

### Subscriber [A1]
**Definition**: Node component that receives messages from a → Topic.
**Declaration**: `create_subscription(MessageType, 'topic_name', callback, qos)`
**Callback**: Function executed when message arrives
**Pattern**: Asynchronous, non-blocking
**See also**: → Topic, → Publisher, → Message

### Timer [A2]
**Definition**: Component that triggers callback at fixed rate.
**Declaration**: `create_timer(period_seconds, callback)`
**Use case**: Periodic tasks (sensor polling, control loops, heartbeats)
**Example**: 10 Hz timer (`period=0.1`) for control loop
**See also**: → Callback, → Node

### Topic [A1]
**Definition**: Named bus for message streaming (pub-sub pattern).
**Naming**: Hierarchical (e.g., `/robot/camera/image`)
**Cardinality**: Many publishers, many subscribers allowed
**Discovery**: Nodes automatically discover available topics
**Inspection**: `ros2 topic list`, `ros2 topic echo /topic_name`
**See also**: → Publisher, → Subscriber, → Message

### Transform (tf2) [B1]
**Definition**: Coordinate frame transformations over time.
**Purpose**: Track relationships between robot parts (base → camera → gripper)
**Library**: tf2 (Transform Library 2)
**Broadcast**: `TransformBroadcaster` publishes frame relationships
**Lookup**: `TransformListener` queries transforms at specific times
**Example**: Convert object position from camera frame to robot base frame
**See also**: → URDF, → Coordinate Frame

### URDF (Unified Robot Description Format) [B1]
**Definition**: XML format describing robot's physical structure.
**Contains**: Links (parts), joints (connections), visual/collision geometry, inertia
**Use case**: Gazebo simulation, MoveIt motion planning, RViz visualization
**Generation**: Often generated from CAD (SolidWorks, Fusion 360)
**See also**: → Transform, → Simulation

### Workspace [A2]
**Definition**: Directory containing ROS 2 packages for development.
**Structure**: `src/` (source code), `build/` (compiled), `install/` (installed)
**Creation**: `mkdir -p my_ws/src && cd my_ws && colcon build`
**Sourcing**: `source install/setup.bash` (activates workspace)
**Overlay**: Can overlay multiple workspaces (local overrides system packages)
**See also**: → Package, → Build System

---

## B. Robotics Concepts

### Actuator [A2]
**Definition**: Device that produces motion or force (motor, servo, pneumatic).
**Types**: Electric motors (DC, stepper, servo), pneumatic cylinders, hydraulic actuators
**Characteristics**: Torque, speed, power consumption, control interface
**Example**: Servo motor rotating robot arm joint
**See also**: → Sensor, → Control Loop

### Autonomous Navigation [B1]
**Definition**: Robot's ability to move from A to B without human control.
**Components**: Localization, mapping, path planning, obstacle avoidance
**Example**: Warehouse robot navigating to shelf location
**Stack**: ROS 2 Nav2 (Navigation 2)
**See also**: → SLAM, → Path Planning, → Localization

### Collision Detection [B1]
**Definition**: Identifying when robot would hit obstacle or itself.
**Types**: Self-collision (robot parts touching), environment collision (hitting objects)
**Methods**: Geometric (distance checking), physics simulation
**Application**: Motion planning, safety systems
**See also**: → Motion Planning, → Obstacle Avoidance

### Control Loop [B1]
**Definition**: Continuous cycle of sensing, computing, and acting.
**Steps**: 1) Read sensors, 2) Compute control command, 3) Send to actuators, 4) Repeat
**Frequency**: 10-1000 Hz depending on application
**Types**: Open-loop (no feedback), closed-loop (feedback control)
**Example**: Balance controller reads IMU 100 Hz, adjusts motor torques
**See also**: → Actuator, → Sensor, → PID Control

### Coordinate Frame [B1]
**Definition**: Reference system for describing positions and orientations.
**Components**: Origin point + 3 axes (X, Y, Z)
**Common frames**: `world` (global), `base_link` (robot base), `camera_link`
**Transforms**: Convert between frames (e.g., object in camera → object in world)
**See also**: → Transform (tf2), → Pose

### Degrees of Freedom (DOF) [B1]
**Definition**: Number of independent motions a robot can make.
**Examples**:
- 2-DOF: X-Y planar robot
- 6-DOF: Full 3D position + 3D orientation (typical arm)
- 12-DOF: Quadruped leg (3 DOF × 4 legs)
**Rule**: DOF = number of actuated joints
**See also**: → Joint, → Kinematics

### End Effector [A2]
**Definition**: Tool at the end of robot arm (gripper, tool, sensor).
**Types**: Parallel gripper, suction cup, welding torch, camera
**Purpose**: Interact with environment (grasp, weld, inspect)
**Mounting**: Attached to wrist/last joint of arm
**See also**: → Manipulator, → Inverse Kinematics

### Forward Kinematics (FK) [B2]
**Definition**: Calculate end effector pose from joint angles.
**Input**: Joint positions [θ1, θ2, ..., θn]
**Output**: End effector position (x, y, z) + orientation
**Math**: Matrix multiplications (DH parameters, transformation matrices)
**Use case**: "Where is the gripper if joints are at these angles?"
**See also**: → Inverse Kinematics, → Kinematics

### Gait [B1]
**Definition**: Pattern of leg movements for walking (quadruped/humanoid).
**Types**:
- **Trot**: Diagonal legs move together (fast, stable)
- **Walk**: Three legs always on ground (slow, stable)
- **Gallop**: Legs move in sequence (very fast, unstable)
**Parameters**: Stride length, frequency, duty cycle
**Example**: Unitree Go2 uses trot gait at 3 m/s
**See also**: → Locomotion, → Quadruped

### Humanoid [A2]
**Definition**: Robot with human-like form (head, torso, two arms, two legs).
**Examples**: Unitree G1, Tesla Optimus, Boston Dynamics Atlas
**DOF**: Typically 20-40 (arms, legs, torso, head)
**Challenges**: Balance, coordination, dexterity
**Applications**: Manufacturing, caregiving, human environments
**See also**: → Bipedal, → Whole-Body Control

### IMU (Inertial Measurement Unit) [A2]
**Definition**: Sensor measuring acceleration and rotation rate.
**Components**: 3-axis accelerometer + 3-axis gyroscope (6-DOF IMU)
**Advanced**: 9-DOF includes magnetometer for absolute heading
**Applications**: Orientation estimation, balance control, dead reckoning
**Limitations**: Drift over time (needs sensor fusion)
**See also**: → Sensor Fusion, → Sensor

### Inverse Kinematics (IK) [B2]
**Definition**: Calculate joint angles needed to reach target end effector pose.
**Input**: Desired position (x, y, z) + orientation
**Output**: Joint angles [θ1, θ2, ..., θn]
**Challenge**: Multiple solutions, no solution, or singular configurations
**Solvers**: Numerical (iterative), analytical (closed-form for specific robots)
**Use case**: "What joint angles move gripper to pick up object?"
**See also**: → Forward Kinematics, → End Effector

### Joint [A2]
**Definition**: Connection between robot links allowing relative motion.
**Types**:
- **Revolute**: Rotational (like elbow, shoulder)
- **Prismatic**: Linear (like telescope, piston)
- **Fixed**: No motion (structural connection)
**Properties**: Range of motion, torque limits, speed limits
**See also**: → Degrees of Freedom, → Link

### Kinematics [B1]
**Definition**: Study of motion without considering forces.
**Branches**:
- → Forward Kinematics: Joint angles → end effector pose
- → Inverse Kinematics: Desired pose → joint angles
**Contrasts with**: Dynamics (which includes forces, torques, masses)
**Application**: Motion planning, control, simulation
**See also**: → Dynamics, → Joint

### Lidar (Light Detection and Ranging) [A2]
**Definition**: Sensor that measures distances using laser light.
**Output**: 2D or 3D point cloud (distances + angles)
**Range**: Typically 0.1m - 100m
**Applications**: Mapping, localization, obstacle detection
**Types**: Rotating (360°), solid-state (fixed field of view)
**Examples**: RPLidar A1 (2D, $99), Velodyne VLP-16 (3D, $4000)
**See also**: → Point Cloud, → Sensor, → SLAM

### Link [A2]
**Definition**: Rigid body part of robot (like bone in skeleton).
**Properties**: Mass, inertia, geometry, material
**Connection**: Links connected by → Joints
**Example**: Robot arm has base link, upper arm link, forearm link, wrist link
**See also**: → Joint, → URDF

### Localization [B1]
**Definition**: Determining robot's position and orientation in environment.
**Methods**:
- GPS (outdoor, 1-10m accuracy)
- Lidar + map matching (indoor, cm accuracy)
- Visual odometry (camera-based)
- IMU dead reckoning (short term, drifts)
**Output**: Pose (x, y, θ) or (x, y, z, roll, pitch, yaw)
**See also**: → SLAM, → Autonomous Navigation

### Locomotion [B1]
**Definition**: How robot moves through environment.
**Types**:
- **Wheeled**: Differential drive, omnidirectional, Ackermann steering
- **Legged**: Bipedal, quadrupedal, hexapod
- **Aerial**: Multirotor, fixed-wing
- **Other**: Tracked, snake-like, swimming
**Trade-offs**: Speed vs terrain adaptability vs energy efficiency
**See also**: → Gait, → Quadruped, → Humanoid

### Manipulator [A2]
**Definition**: Robot arm designed for grasping and moving objects.
**Components**: Base, links, joints, → End Effector
**DOF**: Typically 6 or 7 for general manipulation
**Applications**: Assembly, welding, pick-and-place, surgery
**Examples**: UR5 (Universal Robots), Kinova Gen3, Franka Emika Panda
**See also**: → End Effector, → Inverse Kinematics

### Mapping [B1]
**Definition**: Creating representation of environment from sensor data.
**Outputs**:
- **Occupancy grid**: 2D grid (free/occupied/unknown cells)
- **Point cloud**: 3D points
- **Semantic map**: Objects labeled (chair, table, door)
**Methods**: Lidar SLAM, visual SLAM, RGB-D mapping
**See also**: → SLAM, → Lidar, → Occupancy Grid

### Motion Planning [B2]
**Definition**: Computing collision-free path for robot to reach goal.
**Input**: Start pose, goal pose, obstacle map
**Output**: Sequence of poses (trajectory)
**Algorithms**: RRT, PRM, A*, Dijkstra
**Types**: Global (full path), local (reactive obstacle avoidance)
**Application**: Navigation, manipulation, multi-robot coordination
**See also**: → Path Planning, → Collision Detection

### Obstacle Avoidance [B1]
**Definition**: Real-time adjustment to avoid collisions while moving.
**Methods**:
- **Reactive**: Dynamic Window Approach (DWA), potential fields
- **Predictive**: Local costmap, model predictive control
**Sensor input**: Lidar, depth camera, ultrasonic
**See also**: → Motion Planning, → Autonomous Navigation

### Occupancy Grid [B1]
**Definition**: 2D grid map where each cell is free, occupied, or unknown.
**Resolution**: Typically 5-10 cm per cell
**Representation**: 0 (free), 100 (occupied), -1 (unknown) or probabilities
**Use case**: Navigation, path planning
**Construction**: Built from lidar or depth camera scans
**See also**: → Mapping, → Costmap

### Odometry [A2]
**Definition**: Estimating robot motion from wheel encoders or sensors.
**Sources**:
- **Wheel odometry**: Encoder ticks → distance traveled
- **Visual odometry**: Camera frame-to-frame motion
- **Lidar odometry**: Lidar scan matching
**Error**: Accumulates over time (drift), needs correction from absolute localization
**Output**: Relative pose change (Δx, Δy, Δθ)
**See also**: → Localization, → SLAM

### Path Planning [B1]
**Definition**: Computing sequence of waypoints from start to goal.
**Distinguished from motion planning**: Path planning finds route, motion planning adds timing/velocities
**Algorithms**: A*, Dijkstra (graph-based), RRT (sampling-based)
**Constraints**: Avoid obstacles, minimize distance/time, respect robot dynamics
**See also**: → Motion Planning, → Autonomous Navigation

### PID Control [B1]
**Definition**: Feedback control using Proportional, Integral, Derivative terms.
**Formula**: `u(t) = Kp*e(t) + Ki*∫e(t)dt + Kd*de(t)/dt`
- **P**: Proportional to error (immediate response)
- **I**: Integral of error (eliminate steady-state offset)
- **D**: Derivative of error (dampen oscillations)
**Tuning**: Adjust Kp, Ki, Kd gains for desired performance
**Applications**: Motor speed control, line following, temperature control
**See also**: → Control Loop, → Feedback Control

### Point Cloud [B1]
**Definition**: Collection of 3D points representing object or environment.
**Format**: Each point has (x, y, z) coordinates, often + color or intensity
**Sources**: Lidar, depth camera (RealSense, Kinect), stereo vision
**Processing**: Filtering, downsampling, segmentation, registration
**Library**: PCL (Point Cloud Library)
**See also**: → Lidar, → Depth Camera, → 3D Vision

### Pose [A2]
**Definition**: Position + orientation of object in space.
**2D Pose**: (x, y, θ) - position (x,y) + heading angle (θ)
**3D Pose**: (x, y, z, roll, pitch, yaw) or (x, y, z, quaternion)
**Representation**: Transformation matrix, axis-angle, quaternion
**Example**: Robot at position (1.5, 2.0, 0.0) facing 45° right
**See also**: → Transform, → Coordinate Frame

### Quadruped [A2]
**Definition**: Four-legged robot.
**Examples**: Unitree Go2/B2, Boston Dynamics Spot, ANYmal
**Advantages**: Stable (can balance on 3 legs), versatile terrain
**Gaits**: Walk, trot, gallop
**DOF**: Typically 12 (3 joints × 4 legs)
**See also**: → Gait, → Locomotion

### Sensor [A1]
**Definition**: Device that measures physical property and outputs data.
**Categories**:
- **Proprioceptive**: Measure internal state (encoders, IMU, force sensors)
- **Exteroceptive**: Measure environment (camera, lidar, ultrasonic)
**Characteristics**: Range, accuracy, update rate, power consumption
**See also**: → Lidar, → IMU, → Camera

### Sensor Fusion [B2]
**Definition**: Combining data from multiple sensors for better estimate.
**Example**: IMU + GPS + wheel odometry → accurate robot pose
**Algorithms**: Kalman filter, particle filter, complementary filter
**Benefits**: Reduces individual sensor weaknesses, increases robustness
**See also**: → IMU, → Localization, → SLAM

### SLAM (Simultaneous Localization and Mapping) [B2]
**Definition**: Building map while localizing within that map.
**Chicken-egg problem**: Need map to localize, need localization to map
**Solutions**: Probabilistic approaches (EKF-SLAM, GraphSLAM, FastSLAM)
**Types**:
- **Lidar SLAM**: Cartographer, GMapping, SLAM Toolbox
- **Visual SLAM**: ORB-SLAM, RTAB-Map
**Output**: Map + robot trajectory
**See also**: → Mapping, → Localization, → Lidar

### State Estimation [B2]
**Definition**: Inferring robot's internal state from noisy sensor measurements.
**States**: Position, velocity, acceleration, orientation, angular velocity
**Methods**: Kalman Filter (linear), Extended Kalman Filter (nonlinear), Particle Filter
**Challenge**: Sensors are noisy, models are imperfect
**Application**: Localization, tracking, control
**See also**: → Sensor Fusion, → Localization

### Whole-Body Control [C2]
**Definition**: Coordinating all robot joints simultaneously for complex tasks.
**Application**: Humanoids (balance + walk + manipulate), quadrupeds on rough terrain
**Optimization**: Minimize joint torques while satisfying task + stability constraints
**Methods**: Quadratic Programming (QP), Model Predictive Control (MPC)
**Example**: Humanoid maintaining balance while reaching for object
**See also**: → Humanoid, → Inverse Kinematics

---

## C. Simulation & Tools

### Depth Camera [A2]
**Definition**: Camera that measures distance to each pixel (RGB + Depth).
**Technologies**:
- **Structured light**: Intel RealSense D435 ($299)
- **Time-of-flight**: Azure Kinect ($399)
- **Stereo vision**: ZED 2 ($449)
**Output**: RGB image + depth image (range 0.3m - 10m typically)
**Applications**: 3D reconstruction, obstacle detection, grasping
**See also**: → Point Cloud, → Sensor, → 3D Vision

### Gazebo [A2]
**Definition**: Open-source 3D robot simulator.
**Versions**: Gazebo Classic (sunset 2025), Gazebo Sim (new, modular)
**Features**: Physics simulation, sensor simulation, plugins, multi-robot
**Physics engines**: ODE, Bullet, DART, Simbody
**ROS integration**: gazebo_ros package for ROS 2 communication
**Use case**: Test algorithms before deploying to real robot
**See also**: → Isaac Sim, → Simulation

### Gazebo Classic [B1]
**Definition**: Original Gazebo (versions 1-11), sunset in 2025.
**Replaced by**: Gazebo Sim (Ignition → Gazebo)
**Legacy**: Most tutorials still use Gazebo Classic
**Migration**: Need to convert worlds and plugins to new format

### Gazebo Sim (Ignition Gazebo) [B1]
**Definition**: Next-generation Gazebo, modular architecture.
**Advantages**: Better performance, modern C++, plugin system, scalable
**Ignition → Gazebo**: Rebranded from "Ignition" to "Gazebo" in 2022
**Current version**: Gazebo Harmonic (2024)
**See also**: → Gazebo

### Isaac Sim [B1]
**Definition**: NVIDIA's photorealistic robot simulator based on Omniverse.
**Key features**:
- **RTX ray tracing**: Photorealistic rendering
- **PhysX**: High-fidelity physics (contact, friction, deformables)
- **Synthetic data**: Generate training data for ML
- **ROS 2 integration**: Native pub/sub with ROS 2
**Requirements**: RTX GPU (Tier 2), Ubuntu or cloud streaming (Tier 1)
**Applications**: Training vision models, sim-to-real transfer, digital twins
**See also**: → Simulation, → Gazebo, → Omniverse

### Mock ROS [A1]
**Definition**: Browser-based ROS 2 emulator for learning (no installation).
**Purpose**: Tier 1 (cloud) students can learn ROS 2 concepts
**Limitations**: Simplified, no real physics, limited features
**Use case**: Introductory lessons, testing code snippets
**See also**: → ROS 2, → Tier 1

### Omniverse [B2]
**Definition**: NVIDIA's platform for 3D collaboration and simulation.
**Foundation**: USD (Universal Scene Description) format
**Components**: Isaac Sim, Replicator (synthetic data), OmniGraph (visual scripting)
**Use case**: Robotics, autonomous vehicles, digital twins
**See also**: → Isaac Sim

### Pyodide [A1]
**Definition**: Python running in web browser (compiled to WebAssembly).
**Use case**: Tier 1 students run Python code without local installation
**Capabilities**: Most Python standard library, scientific packages (NumPy)
**Limitations**: Slower than native Python, no true multithreading
**Integration**: Embedded in Docusaurus for interactive code blocks
**See also**: → Mock ROS, → Tier 1

### RViz [A2]
**Definition**: ROS visualization tool (3D view of robot, sensors, data).
**Displays**: Robot model, point clouds, camera images, transforms, paths
**Plugins**: Extensible with custom visualizations
**Usage**: `ros2 run rviz2 rviz2`
**Purpose**: Debugging, development, demonstrations
**See also**: → ROS 2, → Visualization

### Simulation [A2]
**Definition**: Virtual environment for testing robots before physical deployment.
**Benefits**: Safe, fast iteration, no hardware damage, reproducible
**Types**: Physics-based (Gazebo, Isaac), kinematic-only, data-driven (ML)
**Sim-to-real gap**: Simulations imperfect; real world has friction, delays, noise
**See also**: → Gazebo, → Isaac Sim

### Unity [B1]
**Definition**: Game engine used for robot simulation (Unity Robotics Hub).
**Advantages**: High-quality graphics, large asset library, C# scripting
**ROS integration**: Unity Robotics Hub package
**Use case**: Human-robot interaction, VR teleoperation, training data generation
**Alternative to**: Gazebo, Isaac Sim
**See also**: → Simulation

---

## D. Physical AI & Machine Learning

### Edge AI [B1]
**Definition**: Running AI models on device (robot) instead of cloud.
**Hardware**: NVIDIA Jetson, Google Coral, Intel Neural Compute Stick
**Benefits**: Low latency, works offline, privacy
**Trade-off**: Limited compute vs cloud, must optimize models
**Deployment**: TensorRT, ONNX Runtime, TensorFlow Lite
**See also**: → Jetson, → TensorRT

### Embodied AI [B2]
**Definition**: AI that interacts with physical world through robot body.
**Contrast**: Traditional AI (text, images) vs embodied (sensors, actions, physics)
**Challenges**: Real-time control, uncertainty, safety, long-horizon tasks
**Examples**: Robot navigation, manipulation, human-robot interaction
**See also**: → Physical AI, → VLA

### Imitation Learning [B2]
**Definition**: Robot learns by watching human demonstrations.
**Process**: Collect human demos → train policy → robot mimics behavior
**Methods**: Behavioral cloning, inverse reinforcement learning
**Applications**: Manipulation (pick-and-place), locomotion (gait learning)
**Challenge**: Distribution shift (demo scenarios ≠ real scenarios)
**See also**: → Reinforcement Learning, → VLA

### Jetson [A2]
**Definition**: NVIDIA's embedded AI computing platform.
**Models**:
- **Nano**: 4GB RAM, 128 CUDA cores, $99-149 (Tier 3 entry)
- **Orin Nano**: 8GB RAM, 1024 CUDA cores, $499 (Tier 3 recommended)
- **Orin NX**: 16GB RAM, 1024 CUDA cores, $599
**Use case**: Edge AI for robots (vision, planning, control)
**Software**: JetPack (Ubuntu + CUDA + TensorRT + libraries)
**See also**: → Edge AI, → TensorRT, → Tier 3

### Physical AI [A2]
**Definition**: AI systems that understand and interact with physical world.
**Scope**: Robotics, autonomous vehicles, IoT, drones
**Distinction**: Digital AI (software-only) → Physical AI (embodied)
**Components**: Perception (sensors), planning (AI), actuation (motors)
**Trend**: Foundation models (VLAs) for generalist robots
**See also**: → Embodied AI, → VLA

### Reinforcement Learning (RL) [B2]
**Definition**: AI learns through trial-and-error with reward signal.
**Process**: Agent tries actions → environment gives rewards → agent learns policy
**Applications**: Robot control, game playing, resource optimization
**Algorithms**: PPO, SAC, TD3, DDPG
**Challenge**: Sample inefficiency (millions of trials), sim-to-real transfer
**See also**: → Imitation Learning, → Simulation

### Sim-to-Real Transfer [B2]
**Definition**: Applying policies trained in simulation to real robot.
**Challenge**: Simulation doesn't perfectly match reality (physics, sensors)
**Techniques**:
- **Domain randomization**: Vary simulation parameters to generalize
- **System identification**: Measure real robot, tune simulation
- **Fine-tuning**: Train in sim, fine-tune on real robot
**Goal**: Reduce "reality gap"
**See also**: → Simulation, → Reinforcement Learning

### TensorRT [B2]
**Definition**: NVIDIA's inference optimizer for deep learning models.
**Purpose**: Optimize trained models for fast deployment on GPUs
**Optimizations**: Layer fusion, precision calibration (FP16/INT8), kernel auto-tuning
**Speed-up**: Typically 2-10x faster than unoptimized models
**Workflow**: Train (PyTorch/TF) → Convert to ONNX → Optimize with TensorRT → Deploy on Jetson
**See also**: → Jetson, → Edge AI

### VLA (Vision-Language-Action) Model [C2]
**Definition**: Foundation model that maps visual input + language to robot actions.
**Architecture**: Vision encoder + LLM + action decoder
**Examples**: RT-2 (Google), PaLM-E, Octo
**Input**: Camera image + text instruction ("pick up the red block")
**Output**: Robot action (joint positions, gripper state)
**Training**: Large-scale robot data + internet vision-language data
**Trend**: Toward generalist robots (one model, many tasks)
**See also**: → Physical AI, → Imitation Learning

---

## E. Hardware & Equipment

### Battery Management [B1]
**Definition**: Monitoring and controlling robot battery charge/discharge.
**Metrics**: Voltage, current, state of charge (%), temperature
**Safety**: Over-discharge protection, over-current protection, thermal management
**Autonomy**: Return to charger at low battery (e.g., 20%)
**Chemistry**: LiPo (high power, requires care), Li-ion (safer, lower power)
**See also**: → Power Management

### BLDC Motor (Brushless DC Motor) [B2]
**Definition**: Electric motor with electronic commutation (no brushes).
**Advantages**: High efficiency (90%+), high power density, long life
**Control**: Requires ESC (Electronic Speed Controller)
**Applications**: Quadcopters, robot joints, wheels
**Feedback**: Often paired with encoder for position/velocity control
**See also**: → Actuator, → Servo Motor

### Encoder [B1]
**Definition**: Sensor that measures rotation angle or position.
**Types**:
- **Incremental**: Counts pulses (relative position)
- **Absolute**: Knows exact angle (absolute position)
**Resolution**: Pulses per revolution (PPR), e.g., 2048 PPR
**Applications**: Wheel odometry, joint angle measurement, motor control
**See also**: → Sensor, → Odometry

### Emergency Stop (E-Stop) [A2]
**Definition**: Safety mechanism to immediately halt robot motion.
**Types**: Physical button, wireless kill switch, software watchdog
**Behavior**: Cut power to motors, trigger fault state, require manual reset
**Requirement**: Mandatory for any robot that could cause injury
**Testing**: Test E-Stop regularly, ensure it works in all modes
**See also**: → Safety

### Force/Torque Sensor [B2]
**Definition**: Measures forces (Fx, Fy, Fz) and torques (Tx, Ty, Tz) at sensor location.
**Placement**: Typically at robot wrist or foot
**Applications**: Compliant control, contact detection, grasping force regulation
**Expensive**: $1000-10,000 depending on range and accuracy
**Example**: ATI Mini40 (40N range, 6-DOF, ~$3000)
**See also**: → Sensor, → Compliance

### GPU (Graphics Processing Unit) [A2]
**Definition**: Processor optimized for parallel computation (originally for graphics).
**AI use**: Deep learning training and inference (matrix operations)
**NVIDIA**: Dominant in AI (CUDA, cuDNN, TensorRT)
**Tiers**:
- **Tier 2**: RTX 2060+ (local simulation)
- **Tier 3**: Jetson (embedded GPU for robots)
**See also**: → Edge AI, → TensorRT

### Servo Motor [A2]
**Definition**: Motor with built-in position feedback and control.
**Components**: Motor + encoder + control board
**Interface**: PWM signal (pulse width → position)
**Types**: Hobby servo (RC, limited range), industrial servo (high torque, expensive)
**Applications**: Robot joints, grippers, camera gimbals
**See also**: → Actuator, → BLDC Motor

### Ultrasonic Sensor [A1]
**Definition**: Measures distance using sound waves (like echolocation).
**Range**: Typically 2cm - 4m
**Principle**: Emit ultrasonic pulse, measure time for echo to return
**Cheap**: $1-5 per sensor (e.g., HC-SR04)
**Limitations**: Affected by temperature, soft surfaces absorb sound
**Use case**: Simple obstacle detection, not for mapping
**See also**: → Sensor, → Lidar

---

## F. Spec-Driven Development & Platform Terms

### Acceptance Criteria [B1]
**Definition**: Testable conditions that must be met for task to be "done".
**Format**: Given-When-Then or checklist
**Example**: "Given robot at (0,0), when navigate to (5,5), then arrive within 10cm"
**Purpose**: Clear definition of done, enables validation
**See also**: → Spec, → Task

### ADR (Architecture Decision Record) [B2]
**Definition**: Document explaining significant architectural decisions.
**Format**: Context, decision, consequences, alternatives considered
**When to create**: Major technical choices (framework, database, pattern)
**Example**: "ADR-001: Use FastAPI for backend (chosen over Flask/Django)"
**Location**: `specs/<feature>/adr-*.md`
**See also**: → Spec, → Plan

### Agent [B1]
**Definition**: Autonomous AI that executes multi-step workflows.
**Characteristics**: 5+ decision points, reads specs, writes code, tests
**Examples**: content-implementer, rag-ingestion-agent
**Invocation**: Via SDD commands (`/sp.implement`)
**Location**: `.claude/agents/`
**See also**: → Skill, → SDD-RI

### Constitution [C2]
**Definition**: Platform governance document defining principles and decision frameworks.
**Purpose**: Activate reasoning mode in AI, ensure quality and consistency
**Contents**: Stakeholders, principles, workflows, anti-patterns
**Location**: `.specify/memory/constitution.md`
**Authority**: Single source of truth for platform decisions
**See also**: → SDD-RI, → Principles

### Feature [A2]
**Definition**: Unit of functionality delivered to users.
**Scope**: Larger than task, smaller than module
**Artifacts**: spec.md, plan.md, tasks.md in `specs/<feature>/`
**Example**: "RAG chatbot", "user authentication", "content personalization"
**See also**: → Spec, → Plan, → Task

### Intelligence Harvesting [C2]
**Definition**: Extracting reusable patterns (skills/agents) from completed work.
**Trigger**: Pattern recurs 2+ times, 5+ decision points
**Process**: Identify pattern → create skill/agent → validate → document
**Benefit**: Future work faster (reuse vs rebuild)
**See also**: → Skill, → Agent, → Reusable Intelligence

### Knowledge Artifact [B1]
**Definition**: Reference document capturing domain expertise.
**Types**: Vocabulary, hardware tiers, design patterns, standards
**Location**: `knowledge/<domain>/`
**Usage**: Loaded into agent context as needed, referenced by skills
**Examples**: This vocabulary.md, hardware-tiers/tier-definitions.md
**See also**: → Skill, → Progressive Disclosure

### PHR (Prompt History Record) [B2]
**Definition**: Record of AI collaboration (prompt + response + outcome).
**Purpose**: Learning from past interactions, traceability, debugging
**Format**: YAML frontmatter + markdown body
**Location**: `history/prompts/<feature>/` or `history/prompts/general/`
**Fields**: Stage, title, date, model, prompt, response, files changed
**See also**: → SDD-RI, → Documentation

### Plan [A2]
**Definition**: Architecture and design document (`plan.md`).
**Contents**: Tech stack, data model, component breakdown, integration points
**Created by**: `/sp.plan` command
**Follows**: spec.md (what) → plan.md (how)
**See also**: → Spec, → Tasks, → SDD

### Progressive Disclosure [B2]
**Definition**: Loading context only when needed (not all upfront).
**Pattern**: Metadata always loaded → details loaded on demand
**Example**: Skill shows name/description, loads full instructions when triggered
**Benefit**: Efficient context window usage, scales to large knowledge bases
**See also**: → Skill, → Knowledge Artifact

### Reusable Intelligence [B2]
**Definition**: Artifacts that compound capability across projects.
**Types**: Specs, skills, agents, knowledge
**Contrast**: Traditional development reuses code; SDD-RI reuses intelligence
**Benefit**: Building second book as fast as first (intelligence accumulates)
**See also**: → SDD-RI, → Skill, → Agent

### SDD (Spec-Driven Development) [B1]
**Definition**: Methodology where specifications drive implementation.
**Workflow**: Write spec → plan → tasks → implement
**Principle**: "Specs are the new syntax" - clarity determines quality
**Benefits**: Predictable, testable, AI-friendly
**See also**: → SDD-RI, → Spec

### SDD-RI (Spec-Driven Development with Reusable Intelligence) [B2]
**Definition**: SDD + intelligence accumulation (skills, agents, knowledge).
**Philosophy**: Specifications, agent architectures, skills are units of reuse
**Workflow**: Context → Specify → Plan → Tasks → Implement → Harvest Intelligence
**Platform**: RoboLearn embodies SDD-RI methodology
**See also**: → SDD, → Reusable Intelligence

### Skill [A2]
**Definition**: Reusable guidance framework for specific tasks (2-4 decision points).
**Structure**: YAML (name, description) + markdown (Persona, Questions, Principles, Examples)
**Location**: `.claude/skills/<skill-name>/SKILL.md`
**Examples**: lesson-generator, content-hardware-classifier
**See also**: → Agent (more complex), → Progressive Disclosure

### Spec (Specification) [A2]
**Definition**: Document defining what to build and why (`spec.md`).
**Contents**: Problem, solution, success criteria, constraints, non-goals
**Created by**: `/sp.specify` command
**Purpose**: Clear intent before implementation
**See also**: → Plan (how), → Tasks (steps), → SDD

### Stakeholder [B1]
**Definition**: Party that benefits from or is affected by the platform.
**RoboLearn stakeholders**:
- **Students**: Personalized learning
- **Authors**: AI-assisted book creation
- **Institutions**: White-label platform
**Design principle**: Every feature must serve at least one stakeholder
**See also**: → Platform Architecture

### Task [A2]
**Definition**: Single, testable unit of work with acceptance criteria.
**Format**: Title + description + acceptance criteria + dependencies
**Collection**: tasks.md contains all tasks for a feature
**Created by**: `/sp.tasks` command
**Executed by**: Agents during `/sp.implement`
**See also**: → Acceptance Criteria, → Plan

---

## G. Proficiency Levels (CEFR Adapted for Technical Content)

### A1 (Absolute Beginner) [A1]
**Student profile**: Never programmed, no robotics exposure
**Complexity**: 3-5 concepts per lesson, heavy scaffolding, 1-2 options
**Examples**: "What is a robot?", "First Python program"
**Teaching**: Step-by-step walkthroughs, fill-in-the-blank exercises
**See also**: → Proficiency Levels

### A2 (Beginner) [A1]
**Student profile**: Basic programming (variables, loops), some ROS 2 exposure
**Complexity**: 5-7 concepts, moderate scaffolding, 2 options
**Examples**: "Creating ROS 2 publisher node", "Reading sensor data"
**Teaching**: Guided exercises, error correction practice
**See also**: → Proficiency Levels

### B1 (Intermediate) [A2]
**Student profile**: Comfortable with programming, understands ROS 2 basics
**Complexity**: 7-10 concepts, light scaffolding, 3-4 options
**Examples**: "Sensor fusion with Kalman filter", "Path planning with A*"
**Teaching**: Problem-solving exercises, debugging challenges
**See also**: → Proficiency Levels

### B2 (Upper Intermediate) [B1]
**Student profile**: Proficient programmer, completed several ROS 2 projects
**Complexity**: 10-15 concepts, minimal scaffolding, 4-5 options
**Examples**: "Custom ROS 2 plugin", "Multi-robot coordination"
**Teaching**: Open-ended projects, optimization challenges
**See also**: → Proficiency Levels

### C1 (Advanced) [B2]
**Student profile**: Expert programmer, deep ROS 2 knowledge, some research experience
**Complexity**: 15+ concepts, no scaffolding, 5+ options
**Examples**: "Real-time control with ROS 2", "Custom motion planning algorithm"
**Teaching**: Research papers, cutting-edge techniques, trade-off analysis
**See also**: → Proficiency Levels

### C2 (Professional/Expert) [B2]
**Student profile**: Professional roboticist, can read research papers, contribute to ROS 2
**Complexity**: No artificial limits, production-grade complexity
**Examples**: "Safety-critical system design", "Formal verification of robot behavior"
**Teaching**: White papers, production case studies, architectural patterns
**See also**: → Proficiency Levels

---

## Revision History

| Version | Date | Changes |
|---------|------|---------|
| 1.0.0 | 2025-12-27 | Initial release - 150+ terms across 7 categories |

---

## References

- ROS 2 Documentation: https://docs.ros.org/
- NVIDIA Isaac Sim: https://developer.nvidia.com/isaac-sim
- RoboLearn Constitution & CLAUDE.md
- Robotics: Vision and Control (Peter Corke)
- Modern Robotics (Lynch & Park)

---

**Usage Note**: When creating lessons, reference specific terms from this vocabulary in your content. Use the proficiency tags to match terminology difficulty to target audience (A1-C2).
