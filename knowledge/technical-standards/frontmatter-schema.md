# Lesson Frontmatter Schema
## YAML Metadata Standard for Educational Content

**Version**: 1.0.0
**Last Updated**: 2025-12-27
**Purpose**: Define standardized YAML frontmatter structure for lesson files
**Scope**: All markdown lesson files in `docs/` directory

---

## Overview

Every lesson markdown file MUST include YAML frontmatter defining metadata. This metadata enables:
- **RAG personalization**: Filter content by hardware tier, proficiency level
- **Content organization**: Hierarchical structure (module → chapter → lesson)
- **Learning progression**: Track pedagogical layer and prerequisites
- **Docusaurus integration**: Generate navigation, URLs, SEO tags
- **Analytics**: Track student progress and engagement

### Core Principle: Rich Metadata, Simple Content

Frontmatter captures ALL structured data. Markdown body focuses purely on teaching content. This separation enables powerful querying and personalization.

---

## Required Fields

### Minimum Valid Frontmatter

```yaml
---
title: "Creating ROS 2 Publishers"
description: "Learn to publish messages to topics using rclpy"
book_id: "physical-ai-robotics"
module: "ros2"
chapter: 1
lesson: 2
hardware_tier: 1
proficiency_level: "A2"
layer: "L1"
---
```

**All 9 fields are REQUIRED.** Missing any field will cause ingestion to fail.

---

## Field Definitions

### 1. title (String, Required)
**Definition**: Human-readable lesson title
**Format**: Title case, 3-10 words
**Used for**: Page header, navigation, search results
**Examples**:
- ✅ "Creating ROS 2 Publishers"
- ✅ "Sensor Fusion with Kalman Filters"
- ❌ "ros2 publishers" (not title case)
- ❌ "How to Create ROS 2 Publishers and Make Them Work Properly" (too long)

**Validation**: Must be unique within chapter

---

### 2. description (String, Required)
**Definition**: One-sentence summary of lesson content
**Format**: 10-25 words, complete sentence
**Used for**: SEO meta description, lesson previews, search snippets
**Examples**:
- ✅ "Learn to publish messages to topics using rclpy publisher API."
- ✅ "Combine IMU and GPS data using Extended Kalman Filter for accurate localization."
- ❌ "ROS 2 publishers" (not a sentence, too short)
- ❌ [50-word paragraph] (too long, not concise)

**Validation**: Must be 10-25 words

---

### 3. book_id (String, Required)
**Definition**: Unique identifier for the textbook
**Format**: Lowercase, hyphen-separated, alphanumeric
**Purpose**: Multi-tenant support (one platform, many books)
**Default value**: `"physical-ai-robotics"`
**Examples**:
- ✅ `"physical-ai-robotics"`
- ✅ `"web-development-101"`
- ❌ `"Physical AI"` (not lowercase, has space)

**Validation**: Must match book-level configuration

---

### 4. module (Enum, Required)
**Definition**: Top-level curriculum module
**Valid values**: `"ros2"`, `"gazebo"`, `"isaac"`, `"vla"`
**Purpose**: Group related chapters, enable module-level filtering
**Curriculum structure**:
- **Module 1 (ros2)**: ROS 2 fundamentals
- **Module 2 (gazebo)**: Simulation with Gazebo
- **Module 3 (isaac)**: NVIDIA Isaac Sim
- **Module 4 (vla)**: Vision-Language-Action models

**Validation**: Must be one of predefined values

---

### 5. chapter (Integer, Required)
**Definition**: Chapter number within module
**Range**: 0-20
**Special value**: `0` for module-level overview
**Purpose**: Hierarchical organization, sequential learning
**Examples**:
- `chapter: 0` → Module overview
- `chapter: 1` → First chapter in module
- `chapter: 5` → Fifth chapter in module

**Validation**: Must be 0-20, sequential within module

---

### 6. lesson (Integer, Required)
**Definition**: Lesson number within chapter
**Range**: 0-15
**Special value**: `0` for chapter-level overview
**Purpose**: Granular content units, enable precise navigation
**Examples**:
- `lesson: 0` → Chapter overview
- `lesson: 1` → First lesson in chapter
- `lesson: 3` → Third lesson in chapter

**Validation**: Must be 0-15, sequential within chapter

---

### 7. hardware_tier (Integer, Required)
**Definition**: Minimum equipment required for this lesson
**Range**: 1-4
**Purpose**: Personalize content based on student's available hardware
**Values**:
- **1**: Laptop/Cloud only (browser, MockROS, Pyodide)
- **2**: RTX GPU required (local Isaac Sim, Gazebo)
- **3**: Jetson + sensors (edge AI, real hardware)
- **4**: Physical robot (Unitree, TurtleBot, custom build)

**Filtering logic**: Users with Tier N hardware see lessons with `hardware_tier <= N`

**Examples**:
```yaml
hardware_tier: 1  # Works for ALL students
hardware_tier: 2  # Requires RTX GPU
hardware_tier: 3  # Requires Jetson
hardware_tier: 4  # Requires physical robot
```

**Validation**: Must be 1-4
**Constraint**: MUST provide Tier 1 fallback if tier > 1

**See also**: → `knowledge/hardware-tiers/tier-definitions.md`

---

### 8. proficiency_level (Enum, Required)
**Definition**: Target student proficiency (CEFR adapted)
**Valid values**: `"A1"`, `"A2"`, `"B1"`, `"B2"`, `"C1"`, `"C2"`
**Purpose**: Match cognitive load to student capability
**Levels**:
- **A1**: Absolute beginner (no programming)
- **A2**: Beginner (basic programming)
- **B1**: Intermediate (ROS 2 fundamentals)
- **B2**: Upper intermediate (multiple projects)
- **C1**: Advanced (research papers)
- **C2**: Expert (professional roboticist)

**Examples**:
```yaml
proficiency_level: "A2"  # First ROS 2 lesson
proficiency_level: "B1"  # After completing basics
proficiency_level: "C1"  # Research implementation
```

**Validation**: Must be one of 6 CEFR levels
**See also**: → `knowledge/pedagogy/proficiency-levels.md`

---

### 9. layer (Enum, Required)
**Definition**: Pedagogical teaching layer
**Valid values**: `"L1"`, `"L2"`, `"L3"`, `"L4"`
**Purpose**: Guide teaching approach and AI integration
**Layers**:
- **L1**: Manual foundation (no AI code generation)
- **L2**: AI collaboration (Three Roles framework)
- **L3**: Intelligence creation (build skills/agents)
- **L4**: Spec-driven orchestration (complex projects)

**Examples**:
```yaml
layer: "L1"  # Manual walkthrough, foundational
layer: "L2"  # Use AI for acceleration
layer: "L3"  # Create reusable skill
layer: "L4"  # Capstone project
```

**Validation**: Must be L1-L4
**Constraint**: Must follow progression (L1 before L2, etc.)
**See also**: → `knowledge/pedagogy/learning-layers.md`

---

## Optional Fields

### 10. doc_id (String, Optional)
**Definition**: Docusaurus document ID for URL generation
**Format**: Kebab-case, no file extension
**Auto-generated**: If omitted, Docusaurus uses filename
**Purpose**: Custom URLs, stable links across renames
**Examples**:
```yaml
doc_id: "ros2-publishers"  # URL: /docs/ros2-publishers
doc_id: "module-1-chapter-2-lesson-3"  # Explicit hierarchy
```

**Recommendation**: Omit unless you need custom URLs

---

### 11. learning_objectives (Array[String], Optional but Recommended)
**Definition**: List of measurable learning outcomes
**Format**: Action verb + object (Bloom's taxonomy)
**Purpose**: Clear goals, assessment alignment, student expectations
**Examples**:
```yaml
learning_objectives:
  - "Create publisher nodes using rclpy"
  - "Publish String messages at 10 Hz"
  - "Debug publisher issues using ros2 topic tools"
  - "Explain difference between RELIABLE and BEST_EFFORT QoS"
```

**Best practices**:
- Use action verbs (create, explain, debug, implement)
- Make objectives measurable/testable
- 3-5 objectives per lesson (cognitive load)
- Align with proficiency level

---

### 12. prerequisites (Array[String], Optional but Recommended)
**Definition**: Required prior knowledge or completed lessons
**Format**: Free text or lesson references
**Purpose**: Ensure proper learning progression
**Examples**:
```yaml
prerequisites:
  - "ROS 2 installation complete"
  - "Completed: Module 1, Chapter 1"
  - "Python basics: variables, functions, loops"
  - "Understanding of pub-sub pattern"
```

**Validation**: Can reference specific lessons by ID

---

### 13. estimated_time (Integer, Optional)
**Definition**: Expected completion time in minutes
**Range**: 5-180 minutes
**Purpose**: Student planning, module pacing
**Examples**:
```yaml
estimated_time: 30  # 30-minute lesson
estimated_time: 90  # 1.5-hour project
estimated_time: 120  # 2-hour capstone
```

**Recommendation**: 30-60 minutes for most lessons

---

### 14. keywords (Array[String], Optional)
**Definition**: Search and discovery keywords
**Format**: Lowercase, singular form
**Purpose**: Improve search, related content suggestions
**Limit**: 5-10 keywords
**Examples**:
```yaml
keywords:
  - "ros2"
  - "publisher"
  - "topic"
  - "message"
  - "qos"
```

---

### 15. related_lessons (Array[String], Optional)
**Definition**: Links to related or follow-up content
**Format**: doc_id or relative path
**Purpose**: Student-driven exploration, content discovery
**Examples**:
```yaml
related_lessons:
  - "ros2-subscribers"  # Complementary concept
  - "ros2-services"     # Next topic
  - "qos-deep-dive"     # Advanced topic
```

---

### 16. tier1_fallback (String, Optional but Required if hardware_tier > 1)
**Definition**: How Tier 1 students can access this content
**Valid values**: `"sample-data"`, `"cloud-simulation"`, `"video-demo"`, `"conceptual"`
**Purpose**: Ensure ALL students can learn, regardless of hardware
**Examples**:
```yaml
# Tier 2 lesson (requires RTX GPU)
hardware_tier: 2
tier1_fallback: "cloud-simulation"
tier1_fallback_url: "/lessons/cloud-isaac-sim"

# Tier 3 lesson (requires Jetson)
hardware_tier: 3
tier1_fallback: "sample-data"
tier1_fallback_notes: "Use provided lidar scans for offline analysis"

# Tier 4 lesson (requires physical robot)
hardware_tier: 4
tier1_fallback: "video-demo"
tier1_fallback_url: "/videos/unitree-g1-walking-demo"
```

**Validation**: REQUIRED if `hardware_tier > 1`
**Constraint**: Must specify how Tier 1 students access content

---

### 17. tags (Array[String], Optional)
**Definition**: Free-form categorization tags
**Purpose**: Filtering, analytics, content organization
**Examples**:
```yaml
tags:
  - "beginner-friendly"
  - "hands-on"
  - "theory-heavy"
  - "python"
  - "simulation"
```

**Recommendation**: Use sparingly, prefer structured fields (proficiency_level, layer)

---

### 18. author (String, Optional)
**Definition**: Lesson author name or ID
**Purpose**: Attribution, content quality tracking
**Examples**:
```yaml
author: "Dr. Jane Smith"
author: "content-implementer-agent"
```

---

### 19. last_updated (Date, Optional)
**Definition**: Last modification date
**Format**: ISO 8601 (YYYY-MM-DD)
**Auto-managed**: Updated by tooling, not manually
**Examples**:
```yaml
last_updated: "2025-12-27"
```

---

### 20. version (String, Optional)
**Definition**: Lesson version number
**Format**: Semantic versioning (major.minor.patch)
**Purpose**: Track content evolution, notify students of updates
**Examples**:
```yaml
version: "1.0.0"  # Initial release
version: "1.1.0"  # Minor update (added exercises)
version: "2.0.0"  # Major rewrite
```

---

## Complete Example: Full Frontmatter

```yaml
---
# REQUIRED FIELDS (9 total)
title: "Creating ROS 2 Publishers"
description: "Learn to create publisher nodes that send messages to topics using rclpy."
book_id: "physical-ai-robotics"
module: "ros2"
chapter: 1
lesson: 2
hardware_tier: 1
proficiency_level: "A2"
layer: "L1"

# RECOMMENDED FIELDS
learning_objectives:
  - "Create publisher nodes using rclpy create_publisher API"
  - "Publish String messages at specified frequency using timers"
  - "Configure QoS profiles for different reliability requirements"
  - "Debug publisher issues using ros2 topic echo and ros2 node info"

prerequisites:
  - "ROS 2 Humble installed (Tier 1: cloud, Tier 2+: local)"
  - "Python basics: functions, classes, imports"
  - "Completed: Module 1, Chapter 1, Lesson 1 (ROS 2 Concepts)"

estimated_time: 45

# OPTIONAL FIELDS
doc_id: "ros2-creating-publishers"
keywords:
  - "ros2"
  - "publisher"
  - "topic"
  - "rclpy"
  - "message"
  - "qos"

related_lessons:
  - "ros2-creating-subscribers"
  - "ros2-message-types"
  - "ros2-qos-profiles"

tags:
  - "foundational"
  - "hands-on"
  - "python"

author: "content-implementer-agent"
version: "1.0.0"
last_updated: "2025-12-27"
---

# Creating ROS 2 Publishers

[Lesson content starts here...]
```

---

## Validation Rules

### Frontmatter Validation Checklist

Before ingestion, validate:

- [ ] **All 9 required fields present**
- [ ] **Types correct** (string, integer, enum as specified)
- [ ] **Enums match valid values** (module, proficiency_level, layer)
- [ ] **Ranges respected** (chapter 0-20, lesson 0-15, hardware_tier 1-4)
- [ ] **Tier 1 fallback present** if hardware_tier > 1
- [ ] **learning_objectives has 3-5 items** (recommended)
- [ ] **Title unique within chapter**
- [ ] **Description is 10-25 words**
- [ ] **Layer progression makes sense** (L1 before L2 in curriculum)

### Automated Validation Script

```python
from pydantic import BaseModel, Field, validator
from typing import Literal, Optional, List

class LessonFrontmatter(BaseModel):
    # Required fields
    title: str = Field(..., min_length=3, max_length=100)
    description: str = Field(..., min_length=10, max_length=200)
    book_id: str = Field(..., regex=r'^[a-z0-9-]+$')
    module: Literal["ros2", "gazebo", "isaac", "vla"]
    chapter: int = Field(..., ge=0, le=20)
    lesson: int = Field(..., ge=0, le=15)
    hardware_tier: Literal[1, 2, 3, 4]
    proficiency_level: Literal["A1", "A2", "B1", "B2", "C1", "C2"]
    layer: Literal["L1", "L2", "L3", "L4"]

    # Optional but recommended
    learning_objectives: Optional[List[str]] = Field(None, min_items=3, max_items=5)
    prerequisites: Optional[List[str]] = None
    estimated_time: Optional[int] = Field(None, ge=5, le=180)

    # Tier 1 fallback (required if hardware_tier > 1)
    tier1_fallback: Optional[Literal["sample-data", "cloud-simulation", "video-demo", "conceptual"]] = None
    tier1_fallback_url: Optional[str] = None

    @validator('tier1_fallback')
    def check_tier1_fallback(cls, v, values):
        if values.get('hardware_tier', 1) > 1 and v is None:
            raise ValueError('tier1_fallback required when hardware_tier > 1')
        return v

    @validator('description')
    def check_description_length(cls, v):
        word_count = len(v.split())
        if not (10 <= word_count <= 25):
            raise ValueError(f'description must be 10-25 words (got {word_count})')
        return v
```

---

## RAG Metadata Mapping

### From Frontmatter to Qdrant Payload

Frontmatter fields map to Qdrant vector database payload:

| Frontmatter Field | Qdrant Payload Field | Indexed? | Filterable? |
|-------------------|----------------------|----------|-------------|
| `book_id` | `book_id` | ✅ | ✅ |
| `module` | `module` | ✅ | ✅ |
| `chapter` | `chapter` | ✅ | ✅ |
| `lesson` | `lesson` | ✅ | ✅ |
| `hardware_tier` | `hardware_tier` | ✅ | ✅ (range filter) |
| `proficiency_level` | `proficiency_level` | ✅ | ✅ |
| `layer` | `layer` | ✅ | ✅ |
| `title` | `lesson_title` | ✅ | ❌ (full-text) |
| `description` | `lesson_description` | ✅ | ❌ (full-text) |
| `doc_id` | `doc_id` | ✅ | ❌ |

**Filtering example**:
```python
# User: Tier 2, proficiency B1
qdrant.search(
    collection="lessons",
    query_vector=embedding,
    query_filter={
        "must": [
            {"key": "book_id", "match": {"value": "physical-ai-robotics"}},
            {"key": "hardware_tier", "range": {"lte": 2}},  # Tier 2 or lower
            {"key": "proficiency_level", "match": {"any": ["A2", "B1"]}},  # A2 or B1
        ]
    }
)
```

---

## Docusaurus Integration

### Generated Frontmatter

Docusaurus uses subset of frontmatter:

```yaml
---
id: ros2-creating-publishers  # From doc_id
title: Creating ROS 2 Publishers  # From title
description: Learn to create publisher nodes...  # From description
keywords: [ros2, publisher, topic, rclpy]  # From keywords
---
```

### Sidebar Generation

Module/chapter/lesson structure auto-generates sidebar:

```
ROS 2 Fundamentals (module: ros2)
├─ Chapter 1: Basics
│  ├─ Lesson 1: ROS 2 Concepts
│  ├─ Lesson 2: Creating Publishers
│  └─ Lesson 3: Creating Subscribers
└─ Chapter 2: Advanced Topics
   └─ ...
```

Based on:
- `module` → Top-level category
- `chapter` → Second-level category
- `lesson` → Leaf node
- `title` → Display text

---

## Common Mistakes & How to Avoid

### Mistake 1: Missing Required Fields
**Problem**: Ingestion fails silently or lesson not indexed
**Example**: Forgot `hardware_tier` field
**Fix**: Use validation script before commit

### Mistake 2: Wrong Enum Values
**Problem**: `module: "Module 1"` instead of `module: "ros2"`
**Fix**: Refer to this schema, use autocomplete (VS Code YAML extension)

### Mistake 3: No Tier 1 Fallback
**Problem**: Tier 2+ lesson without cloud alternative
**Example**: `hardware_tier: 3` but no `tier1_fallback`
**Fix**: Always provide fallback (sample data, video, conceptual)

### Mistake 4: Inconsistent Hierarchies
**Problem**: Lesson 5 before Lesson 3 in same chapter
**Fix**: Sequential numbering, use 0 for overviews

### Mistake 5: Proficiency Mismatch
**Problem**: A1 lesson with C2 complexity
**Example**: `proficiency_level: "A1"` but uses 15 new terms, no scaffolding
**Fix**: Match content complexity to declared level (use proficiency-levels.md guide)

---

## Revision History

| Version | Date | Changes |
|---------|------|---------|
| 1.0.0 | 2025-12-27 | Initial release - extracted from RoboLearn RAG models |

---

## References

- `robolearn/rag-agent/models/document.py` - DocumentMetadata schema
- `knowledge/hardware-tiers/tier-definitions.md` - Hardware tier details
- `knowledge/pedagogy/proficiency-levels.md` - Proficiency level guidelines
- `knowledge/pedagogy/learning-layers.md` - Pedagogical layer definitions
- Docusaurus Frontmatter Documentation
- Qdrant Payload Schema

---

**Usage**: Copy the "Complete Example" frontmatter template when creating new lessons. Validate using the Pydantic model before committing. Ensure all required fields present and tier1_fallback specified for hardware_tier > 1.
