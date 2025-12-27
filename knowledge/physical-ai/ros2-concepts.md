# ROS 2 Core Concepts
## Architecture and Fundamental Concepts Reference

**Version**: 1.0.0
**Last Updated**: 2025-12-27
**Purpose**: Structured reference for ROS 2 architecture and core concepts
**Target Audience**: Content authors, students (B1+)

---

## Overview

This document provides a structured reference for ROS 2 (Robot Operating System 2) core concepts. Use this when:
- **Teaching ROS 2**: Ensure conceptual accuracy
- **Creating skills**: Reference correct terminology and patterns
- **Debugging**: Understand system architecture for troubleshooting

---

## 1. ROS 2 Architecture

### System Overview

```
┌─────────────────────────────────────────────────────┐
│              ROS 2 Application Layer                │
│  ┌──────────┐  ┌──────────┐  ┌──────────┐          │
│  │  Node 1  │  │  Node 2  │  │  Node N  │          │
│  └──────────┘  └──────────┘  └──────────┘          │
│       ↓             ↓             ↓                  │
└─────────────────────────────────────────────────────┘
          ↓             ↓             ↓
┌─────────────────────────────────────────────────────┐
│           RCL (ROS Client Library Layer)            │
│  ┌─────────┐  ┌─────────┐  ┌─────────┐             │
│  │  rclpy  │  │ rclcpp  │  │ rclnodejs│             │
│  │ (Python)│  │  (C++)  │  │  (JS)   │             │
│  └─────────┘  └─────────┘  └─────────┘             │
└─────────────────────────────────────────────────────┘
                    ↓
┌─────────────────────────────────────────────────────┐
│         RMW (ROS Middleware Interface)              │
│  Abstract interface for DDS implementations         │
└─────────────────────────────────────────────────────┘
                    ↓
┌─────────────────────────────────────────────────────┐
│          DDS (Data Distribution Service)            │
│  ┌──────────┐  ┌───────────┐  ┌──────────┐         │
│  │ Fast DDS │  │ CycloneDDS│  │RTI Connext│         │
│  │(default) │  │           │  │           │         │
│  └──────────┘  └───────────┘  └──────────┘         │
└─────────────────────────────────────────────────────┘
                    ↓
┌─────────────────────────────────────────────────────┐
│              Network Transport Layer                │
│  UDP/TCP, Shared Memory, Intra-process              │
└─────────────────────────────────────────────────────┘
```

### Key Layers

**1. Application Layer**: User code (nodes)
- Your robot logic, perception, control algorithms
- Composed of multiple independent nodes
- Language: Python (rclpy), C++ (rclcpp), others

**2. RCL Layer**: Language-specific client libraries
- Provides node, publisher, subscriber, service APIs
- Hides complexity of middleware layer
- Common interface across languages

**3. RMW Layer**: Middleware abstraction
- Allows swapping DDS implementations without code changes
- Standardizes communication patterns
- Enables vendor neutrality

**4. DDS Layer**: Underlying communication system
- Discovery (automatic node finding)
- Message transport (reliable/best-effort)
- QoS enforcement
- Standard: OMG DDS specification

**5. Transport Layer**: Network and shared memory
- UDP/TCP for network
- Shared memory for same-process communication
- Intra-process for same-node communication (zero-copy)

---

## 2. Core Concepts

### Nodes

**Definition**: Single-purpose executable process in ROS 2 graph

**Characteristics**:
- **Single Responsibility**: One node = one job
- **Independent**: Can start/stop without affecting others
- **Communicating**: Via topics, services, actions
- **Discoverable**: Automatically found by other nodes

**Lifecycle**:
```python
# 1. Initialize ROS 2
rclpy.init()

# 2. Create node
node = MyNode()

# 3. Spin (process callbacks)
rclpy.spin(node)

# 4. Shutdown
rclpy.shutdown()
```

**Best Practices**:
- ✅ Small, focused nodes (single purpose)
- ✅ Meaningful names: `camera_driver`, `object_detector`
- ✅ Configurable via parameters
- ❌ Don't make "god nodes" (do everything)
- ❌ Don't hardcode values (use parameters)

**Example**:
```python
from rclpy.node import Node

class CameraPublisher(Node):
    def __init__(self):
        super().__init__('camera_publisher')  # Node name
        # Setup publishers, subscribers, timers...
```

---

### Topics (Publish-Subscribe)

**Definition**: Named bus for streaming messages

**Pattern**: Publish-Subscribe (many-to-many)
```
Publisher 1  ──┐
Publisher 2  ──┼──> Topic (/camera/image) ──┬──> Subscriber 1
Publisher N  ──┘                             ├──> Subscriber 2
                                             └──> Subscriber M
```

**Characteristics**:
- **Asynchronous**: Publishers don't wait for subscribers
- **Decoupled**: Publishers/subscribers don't know about each other
- **Many-to-many**: Multiple publishers AND subscribers allowed
- **Continuous**: Stream of messages over time

**When to Use**:
- ✅ Sensor data streams (camera, lidar, IMU)
- ✅ Continuous state (robot pose, velocity)
- ✅ High-frequency data (100+ Hz)
- ❌ Request-response interactions (use → Services)
- ❌ Long-running tasks (use → Actions)

**Message Flow**:
```
1. Publisher creates message
2. Publisher.publish(msg)
3. DDS distributes to all subscribers
4. Subscriber callbacks execute with message data
```

**Example**:
```python
# Publisher
from std_msgs.msg import String

self.pub = self.create_publisher(String, '/topic_name', 10)
msg = String()
msg.data = 'Hello'
self.pub.publish(msg)

# Subscriber
def callback(self, msg):
    self.get_logger().info(f'Received: {msg.data}')

self.sub = self.create_subscription(String, '/topic_name', self.callback, 10)
```

---

### Services (Request-Response)

**Definition**: Synchronous request-response communication

**Pattern**: Client-Server (one-to-one, blocking)
```
Client ──── Request ────> Service Server
       <─── Response ────┘
```

**Characteristics**:
- **Synchronous**: Client blocks until response received
- **One-to-one**: One request → one response
- **Transient**: No persistent state (unlike topics)
- **Blocking**: Client waits for server

**When to Use**:
- ✅ Quick operations (< 1 second)
- ✅ Need immediate result (get parameter, compute sum)
- ✅ State queries ("what is battery level?")
- ❌ Long-running tasks (> 1 second, use → Actions)
- ❌ Streaming data (use → Topics)

**Message Flow**:
```
1. Client sends request
2. Client blocks (waits)
3. Server receives request
4. Server processes (executes callback)
5. Server sends response
6. Client receives response, unblocks
```

**Example**:
```python
# Service definition (.srv file)
# AddTwoInts.srv
int64 a
int64 b
---
int64 sum

# Server
def add_callback(self, request, response):
    response.sum = request.a + request.b
    return response

self.srv = self.create_service(AddTwoInts, 'add_two_ints', self.add_callback)

# Client
client = self.create_client(AddTwoInts, 'add_two_ints')
request = AddTwoInts.Request()
request.a = 5
request.b = 3
future = client.call_async(request)
rclpy.spin_until_future_complete(self, future)
result = future.result()  # result.sum == 8
```

---

### Actions (Long-Running Goals)

**Definition**: Long-running, goal-oriented tasks with feedback and preemption

**Pattern**: Client-Server with Feedback
```
Client ──── Goal ────────────> Action Server
       <─── Accepted/Rejected ─┘
       <──── Feedback ──────────┘ (periodic updates)
       ──── Cancel ────────────> (optional)
       <──── Result ────────────┘ (final outcome)
```

**Characteristics**:
- **Asynchronous**: Client doesn't block (non-blocking)
- **Goal-oriented**: Task has defined objective
- **Feedback**: Progress updates while executing
- **Preemptable**: Can cancel mid-execution
- **Result**: Final outcome (success/failure + data)

**When to Use**:
- ✅ Long-running tasks (> 1 second): navigation, grasping
- ✅ Need progress feedback (percent complete, ETA)
- ✅ Ability to cancel (user abort, timeout)
- ❌ Simple request-response (< 1 second, use → Services)
- ❌ Continuous streaming (use → Topics)

**Components**:
```
Action = Goal + Feedback + Result

# Goal: What to achieve
# Feedback: Progress updates
# Result: Final outcome
```

**Message Flow**:
```
1. Client sends goal
2. Server accepts/rejects
3. Server executes (may take minutes)
4. Server sends periodic feedback
5. (Optional) Client cancels
6. Server sends final result
```

**Example**:
```python
# Action definition (.action file)
# Navigate.action
geometry_msgs/PoseStamped target_pose
---
bool success
---
float32 distance_remaining

# Server (simplified)
def execute_callback(self, goal_handle):
    feedback = Navigate.Feedback()
    while navigating:
        feedback.distance_remaining = calculate_distance()
        goal_handle.publish_feedback(feedback)
        # ... navigation logic ...
    result = Navigate.Result()
    result.success = True
    return result

# Client
client = ActionClient(self, Navigate, 'navigate')
goal = Navigate.Goal()
goal.target_pose = target
future = client.send_goal_async(goal, feedback_callback=self.on_feedback)
```

---

### Quality of Service (QoS)

**Definition**: Policies controlling message delivery behavior

**Why QoS Matters**:
- Different use cases need different guarantees
- Sensors: Speed over reliability
- Commands: Reliability over speed
- Legacy ROS 1: No QoS control

**Key Policies**:

#### 1. Reliability
- **RELIABLE**: Guaranteed delivery (retransmits if lost)
  - Use for: Commands, critical data
  - Trade-off: Slower, more network traffic
- **BEST_EFFORT**: Fast, no guarantees (no retransmits)
  - Use for: Sensors, high-frequency streams
  - Trade-off: May drop messages

#### 2. Durability
- **VOLATILE**: New subscribers miss old messages
  - Use for: Real-time streams (sensor data)
- **TRANSIENT_LOCAL**: New subscribers get last message
  - Use for: State data (robot status)

#### 3. History
- **KEEP_LAST(N)**: Keep last N messages
  - Typical: KEEP_LAST(10)
- **KEEP_ALL**: Keep all messages (until consumed)
  - Use carefully: can exhaust memory

#### 4. Deadline
- **Period**: Max time between messages
- **Use**: Detect sensor failures
- **Example**: Expect camera at 30 Hz, deadline = 40ms

#### 5. Lifespan
- **Duration**: How long message is valid
- **Use**: Time-sensitive data (traffic light status)

**QoS Profiles (Presets)**:
```python
from rclpy.qos import QoSProfile, QoSReliabilityPolicy, QoSDurabilityPolicy

# Sensor data (fast, lossy OK)
sensor_qos = QoSProfile(
    reliability=QoSReliabilityPolicy.BEST_EFFORT,
    durability=QoSDurabilityPolicy.VOLATILE,
    depth=10
)

# Commands (reliable, critical)
command_qos = QoSProfile(
    reliability=QoSReliabilityPolicy.RELIABLE,
    durability=QoSDurabilityPolicy.TRANSIENT_LOCAL,
    depth=10
)

# Use in publisher/subscriber
self.pub = self.create_publisher(LaserScan, '/scan', sensor_qos)
self.sub = self.create_subscription(Twist, '/cmd_vel', self.callback, command_qos)
```

**Compatibility**:
- Publisher and subscriber QoS must be compatible
- Incompatible = no connection
- Rule: RELIABLE can't publish to BEST_EFFORT subscriber

---

### Parameters

**Definition**: Configuration values that modify node behavior at runtime

**Characteristics**:
- **Typed**: int, float, string, bool, array
- **Dynamic**: Can change while node running
- **Hierarchical**: Organized by node namespace
- **Discoverable**: Can query available parameters

**Declaration**:
```python
# Declare parameter with default value
self.declare_parameter('max_speed', 1.0)

# Get parameter value
max_speed = self.get_parameter('max_speed').value

# Set parameter (from command line or launch file)
# Command line: ros2 run package node --ros-args -p max_speed:=2.0
# Launch file: Node(parameters=[{'max_speed': 2.0}])
```

**Parameter Callbacks** (react to changes):
```python
def parameter_callback(self, params):
    for param in params:
        if param.name == 'max_speed':
            self.max_speed = param.value
            self.get_logger().info(f'Updated max_speed to {param.value}')
    return SetParametersResult(successful=True)

self.add_on_set_parameters_callback(self.parameter_callback)
```

**Best Practices**:
- ✅ Use parameters for configuration (not hardcoded values)
- ✅ Provide sensible defaults
- ✅ Validate parameter values (range checks)
- ✅ Document parameters (what they do, valid ranges)
- ❌ Don't use parameters for high-frequency data (use topics)

---

## 3. Communication Patterns

### Publisher-Subscriber (Topics)

**Use cases**:
- Sensor data: `/camera/image`, `/scan`, `/imu`
- Robot state: `/odom`, `/battery_state`, `/joint_states`
- Control commands: `/cmd_vel`

**Characteristics**:
- Unidirectional (one-way)
- Continuous stream
- Asynchronous (non-blocking)
- Many-to-many

**Example scenario**: Camera publishes images, multiple nodes subscribe (display, object detection, recording)

---

### Request-Response (Services)

**Use cases**:
- Get state: "What is battery level?"
- Trigger action: "Start recording", "Save map"
- Compute: "Add two numbers", "Plan path"

**Characteristics**:
- Bidirectional (request + response)
- One-time transaction
- Synchronous (blocking)
- One-to-one

**Example scenario**: Request current map from mapping service

---

### Goal-Feedback-Result (Actions)

**Use cases**:
- Navigation: Move to waypoint (feedback: distance remaining)
- Grasping: Pick object (feedback: gripper closing)
- Task execution: Multi-step mission (feedback: current step)

**Characteristics**:
- Bidirectional (goal + feedback + result)
- Long-running (seconds to minutes)
- Asynchronous with feedback
- Preemptable (cancelable)

**Example scenario**: Navigate robot to goal, receive progress updates, can cancel mid-navigation

---

## 4. Namespace and Naming

### Hierarchical Names

**Format**: `/namespace/topic_name`

```
/
├─ robot1/
│  ├─ camera/
│  │  ├─ image
│  │  └─ camera_info
│  └─ cmd_vel
└─ robot2/
   ├─ camera/
   │  ├─ image
   │  └─ camera_info
   └─ cmd_vel
```

**Benefits**:
- **Organization**: Group related topics
- **Multi-robot**: Unique names per robot
- **Modularity**: Swap components without conflicts

**Remapping** (change names at launch):
```python
# Launch file
Node(
    package='my_package',
    executable='camera_node',
    remappings=[
        ('/camera/image', '/robot1/camera/image')  # Remap to namespace
    ]
)
```

---

### Naming Conventions

**Topics**: Lowercase, underscores
- ✅ `/camera/image`, `/cmd_vel`, `/scan`
- ❌ `/Camera/Image`, `/cmdVel`

**Nodes**: Lowercase, underscores
- ✅ `camera_driver`, `object_detector`
- ❌ `CameraDriver`, `objectDetector`

**Packages**: Lowercase, underscores
- ✅ `my_robot_bringup`, `sensor_msgs`
- ❌ `MyRobotBringup`, `SensorMsgs`

---

## 5. Message Types

### Standard Messages

**std_msgs**: Basic types
- `String`, `Int32`, `Float64`, `Bool`
- Use for simple data

**geometry_msgs**: Geometric primitives
- `Point`, `Pose`, `Twist`, `Transform`
- Most common in robotics

**sensor_msgs**: Sensor data
- `Image`, `LaserScan`, `Imu`, `PointCloud2`
- Standard sensor interfaces

**nav_msgs**: Navigation
- `Odometry`, `Path`, `OccupancyGrid`

### Custom Messages

**Definition** (.msg file):
```
# Person.msg
string name
uint8 age
float32 height
```

**Usage**:
```python
from my_package.msg import Person

person = Person()
person.name = 'Alice'
person.age = 30
person.height = 1.65
```

---

## 6. Launch System

**Purpose**: Start multiple nodes with configuration

**Launch file** (Python):
```python
from launch import LaunchDescription
from launch_ros.actions import Node

def generate_launch_description():
    return LaunchDescription([
        Node(
            package='my_package',
            executable='camera_node',
            name='camera',
            parameters=[{'fps': 30}],
            remappings=[('/image', '/camera/image')]
        ),
        Node(
            package='my_package',
            executable='detector_node',
            name='detector'
        )
    ])
```

**Execution**:
```bash
ros2 launch my_package my_launch.py
```

---

## 7. Tools and CLI

### Common Commands

**Nodes**:
```bash
ros2 node list                  # List running nodes
ros2 node info /node_name       # Node details (topics, services, actions)
```

**Topics**:
```bash
ros2 topic list                 # List active topics
ros2 topic echo /topic_name     # Print messages
ros2 topic hz /topic_name       # Measure frequency
ros2 topic info /topic_name     # Topic details (type, publishers, subscribers)
```

**Services**:
```bash
ros2 service list               # List available services
ros2 service call /service_name ServiceType "{request_data}"
```

**Parameters**:
```bash
ros2 param list                 # List parameters
ros2 param get /node_name param_name   # Get value
ros2 param set /node_name param_name value  # Set value
```

**Bag (Record/Playback)**:
```bash
ros2 bag record -a              # Record all topics
ros2 bag play my_bag            # Playback recording
```

---

## 8. Best Practices

### Node Design

1. **Single Responsibility**: One node = one job
2. **Configurable**: Use parameters, not hardcoded values
3. **Robust**: Handle errors gracefully
4. **Observable**: Log important events
5. **Testable**: Design for unit and integration tests

### Communication

1. **Choose Appropriate Pattern**:
   - Streaming → Topics
   - Quick request-response → Services
   - Long-running goals → Actions

2. **QoS Matching**:
   - Sensors: BEST_EFFORT
   - Commands: RELIABLE
   - Ensure publisher-subscriber compatibility

3. **Naming**:
   - Descriptive names: `/front_camera/image` not `/img1`
   - Use namespaces for organization

### Performance

1. **Intra-process Communication**: Zero-copy for same-process nodes
2. **Message Size**: Keep messages reasonably sized
3. **Frequency**: Match to actual need (don't publish at 1000 Hz if 10 Hz suffices)

---

## Revision History

| Version | Date | Changes |
|---------|------|---------|
| 1.0.0 | 2025-12-27 | Initial release - ROS 2 core concepts |

---

## References

- ROS 2 Documentation: https://docs.ros.org/
- ROS 2 Design: https://design.ros2.org/
- DDS Specification: OMG Data Distribution Service
- vocabulary.md - Detailed term definitions

---

**Usage**: Reference this document when teaching ROS 2 concepts, creating lessons, or designing skills. Ensure conceptual accuracy and use correct terminology.
