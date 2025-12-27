---
name: rag-pipeline-configurator
description: "Design and configure RAG (Retrieval-Augmented Generation) ingestion pipelines for educational content including Qdrant collection setup, semantic chunking strategies, metadata schema design, embedding selection, and incremental update workflows. Use when: (1) Setting up a new RAG system for textbook or documentation content, (2) User needs to configure vector database for filtered search, (3) Designing chunk strategy for educational lessons, (4) Planning metadata schema for hardware-tier or proficiency-level filtering, (5) Implementing incremental updates for changed content, (6) Optimizing RAG search quality or performance."
---

# RAG Pipeline Configurator

## Overview

Design and configure complete RAG (Retrieval-Augmented Generation) ingestion pipelines optimized for educational content with hardware-tier filtering, proficiency-level targeting, and rich metadata.

**Goal**: Create a RAG system where students get personalized, context-aware answers filtered by their hardware availability and skill level.

## Configuration Decision Tree

```
START: Designing RAG pipeline
│
├─ What's the content type?
│  ├─ Educational lessons (structured) → Semantic chunking by headers
│  ├─ API docs (hierarchical) → Chunk by endpoints/methods
│  └─ General text → Fixed-size overlapping chunks
│
├─ What filters will users need?
│  ├─ Hardware tier → Index hardware_tier field
│  ├─ Proficiency level → Index proficiency_level field
│  ├─ Module/topic → Index module field
│  └─ Chapter/lesson → Index chapter + lesson fields
│
├─ What's the update frequency?
│  ├─ Frequent updates → Implement incremental ingestion (hash-based)
│  ├─ Occasional updates → Full re-ingestion acceptable
│  └─ Static content → One-time ingestion
│
├─ What's the content size?
│  ├─ Large (1000+ docs) → Optimize chunking, use payload indexes
│  ├─ Medium (100-1000 docs) → Standard approach
│  └─ Small (<100 docs) → Simple chunking, minimal indexes
│
└─ Proceed to: Step 1 (Design Metadata Schema)
```

## Step 1: Design Metadata Schema

### Required Metadata Fields

Based on `knowledge/technical-standards/frontmatter-schema.md`, include:

**Document-Level Fields** (from lesson frontmatter):
```python
{
    # Identifiers
    "book_id": "physical-ai-robotics",  # Collection identifier
    "module": "ros2",                    # ros2 | gazebo | isaac | vla | humanoid | edge-ai
    "chapter": 1,                        # 0-20
    "lesson": 2,                         # 0-15

    # Personalization filters
    "hardware_tier": 1,                  # 1-4 (critical for filtering)
    "proficiency_level": "A2",           # A1-C2
    "layer": "L1",                       # L1-L4

    # Lesson metadata
    "lesson_title": "Understanding ROS 2 Publishers",
    "lesson_url": "/docs/module-01/chapter-01/02-publishers",  # For citations
}
```

**Chunk-Level Fields** (generated during ingestion):
```python
{
    # Chunk content
    "text": "The actual chunk text that will be embedded...",

    # Chunk navigation (linked-list structure)
    "chunk_index": 0,                    # Position in lesson (0-based)
    "parent_doc_id": "uuid-of-full-lesson",  # Retrieve full lesson if needed
    "prev_chunk_id": None,               # Previous chunk UUID (or None)
    "next_chunk_id": "uuid-of-next",     # Next chunk UUID (or None)

    # Context preservation
    "section_header": "## L1: Intuition",  # Current section heading
    "content_type": "explanation",       # explanation | code | exercise | summary
}
```

**Optional Enrichment Fields**:
```python
{
    # For advanced filtering
    "keywords": ["publisher", "topic", "ROS 2"],  # Extracted keywords
    "has_code": True,                    # Contains code examples
    "estimated_reading_time": 3,         # Minutes

    # For state tracking (incremental updates)
    "content_hash": "sha256-hash",       # Detect changes
    "ingestion_timestamp": "2025-12-27T12:00:00Z",
    "version": 2,                        # Content version number
}
```

### Index Strategy

**Always index these fields** (frequent filters):
- `book_id` (keyword) - Always filter by book
- `hardware_tier` (integer) - Core personalization feature
- `module` (keyword) - Topic filtering
- `chapter` (integer) - Sequential navigation
- `lesson` (integer) - Sequential navigation

**Optionally index**:
- `proficiency_level` (keyword) - If adaptive difficulty needed
- `layer` (keyword) - If filtering by teaching approach
- `content_type` (keyword) - If filtering by explanation vs code vs exercise

**Why indexing matters**: Qdrant performs filtered searches faster when fields are indexed. Unindexed filters require scanning all vectors.

## Step 2: Choose Chunking Strategy

### Semantic Chunking (Recommended for Educational Content)

**Approach**: Split by `##` headers (preserve semantic boundaries)

**Rationale**:
- Educational lessons have clear section structure (L1/L2/L3, exercises, summary)
- Headers mark topic transitions
- Preserves context better than fixed-size chunking

**Implementation**:
```python
import re

def chunk_by_headers(markdown_content: str, max_tokens: int = 400) -> list[dict]:
    """
    Split markdown by ## headers, keeping chunks under max_tokens.
    If a section exceeds max_tokens, split further by paragraphs.
    """
    chunks = []
    sections = re.split(r'(^##\s+.+$)', markdown_content, flags=re.MULTILINE)

    current_header = None
    current_text = []

    for section in sections:
        if re.match(r'^##\s+', section):
            # Save previous section
            if current_text:
                chunk_text = '\n'.join(current_text)
                if count_tokens(chunk_text) <= max_tokens:
                    chunks.append({
                        "text": chunk_text,
                        "section_header": current_header,
                    })
                else:
                    # Section too long, split by paragraphs
                    chunks.extend(split_large_section(chunk_text, current_header, max_tokens))

            # Start new section
            current_header = section.strip()
            current_text = []
        else:
            current_text.append(section)

    # Don't forget last section
    if current_text:
        chunk_text = '\n'.join(current_text)
        # ... (same logic)

    return chunks
```

**Chunk Size Guidelines**:
- **Target**: 300-500 tokens per chunk
- **Why**: Balance between context (longer is better) and retrieval precision (shorter is better)
- **OpenAI embeddings**: text-embedding-3-small supports up to 8191 tokens, but 400 tokens is optimal

---

### Fixed-Size Chunking (Fallback for Unstructured Content)

**Approach**: Split every N tokens with overlap

**When to use**:
- Content lacks clear structure
- API reference docs with no headers
- Generated text without semantic boundaries

**Implementation**:
```python
def chunk_fixed_size(text: str, chunk_size: int = 400, overlap: int = 50) -> list[str]:
    """Split text into fixed-size chunks with overlap."""
    tokens = tokenize(text)  # Use tiktoken for accurate token count
    chunks = []

    for i in range(0, len(tokens), chunk_size - overlap):
        chunk_tokens = tokens[i:i + chunk_size]
        chunks.append(detokenize(chunk_tokens))

    return chunks
```

**Overlap**: 50-100 tokens prevents information loss at chunk boundaries

---

### Hybrid Chunking (Best of Both)

**Approach**: Split by headers, then apply max token limit with overlap

**When to use**: Educational content with some very long sections

**Flow**:
1. Split by `##` headers (semantic boundaries)
2. If section > 500 tokens → Split by paragraphs
3. If paragraph > 500 tokens → Split with fixed overlap

## Step 3: Configure Qdrant Collection

### Collection Setup

Use the template in `assets/qdrant-collection-template.py`:

**Key Decisions**:

1. **Vector Dimension**:
   - OpenAI `text-embedding-3-small`: 1536 dimensions
   - OpenAI `text-embedding-3-large`: 3072 dimensions
   - Recommendation: Use `text-embedding-3-small` (cheaper, faster, 99% quality of large)

2. **Distance Metric**:
   - **Cosine** (recommended): Measures angular similarity, normalized by vector length
   - **Euclidean**: Measures absolute distance, sensitive to vector magnitude
   - **Dot Product**: Fast but requires normalized vectors
   - Recommendation: Use **Cosine** (standard for semantic search)

3. **Payload Indexes**:
   - Index **all frequently filtered fields**
   - For Physical AI textbook:
     - `book_id` (keyword) - Always filtered
     - `hardware_tier` (integer) - Core feature
     - `module` (keyword) - Topic filtering
     - `chapter`, `lesson` (integer) - Navigation
     - `proficiency_level` (keyword) - Optional

### Collection Creation Code

```python
from qdrant_client import QdrantClient
from qdrant_client.models import Distance, VectorParams, PayloadSchemaType

client = QdrantClient(url="...", api_key="...")

# Create collection
client.create_collection(
    collection_name="physical-ai-robotics",
    vectors_config=VectorParams(
        size=1536,  # text-embedding-3-small
        distance=Distance.COSINE,
    ),
)

# Create indexes for filtered search
client.create_payload_index(
    collection_name="physical-ai-robotics",
    field_name="hardware_tier",
    field_schema=PayloadSchemaType.INTEGER,
)
# Repeat for module, chapter, lesson, etc.
```

## Step 4: Embedding Selection

### Recommended: OpenAI text-embedding-3-small

**Specs**:
- Dimension: 1536
- Max input: 8191 tokens
- Cost: $0.02 / 1M tokens
- Quality: Excellent for educational content

**Advantages**:
- Fast embedding generation
- Low cost
- Good semantic understanding of technical content
- Official OpenAI SDK support

**Code**:
```python
from openai import OpenAI

client = OpenAI(api_key="...")

def embed_text(text: str) -> list[float]:
    response = client.embeddings.create(
        model="text-embedding-3-small",
        input=text,
    )
    return response.data[0].embedding
```

### Alternative: OpenAI text-embedding-3-large

**When to use**:
- Need highest possible search quality
- Cost is not a concern
- Content has subtle semantic differences

**Specs**:
- Dimension: 3072 (2x storage)
- Cost: $0.13 / 1M tokens (6.5x more expensive)
- Quality: ~1-2% better than small

## Step 5: Incremental Update Strategy

### Hash-Based Change Detection

**Goal**: Only re-embed changed content

**Workflow**:
```
For each lesson:
1. Read lesson file
2. Compute content hash (SHA-256 of markdown)
3. Check if hash exists in Qdrant metadata
   - If hash matches → Skip (content unchanged)
   - If hash differs → Delete old chunks + ingest new chunks
   - If hash missing → New lesson, ingest
4. Store hash in chunk metadata
```

**Implementation**:
```python
import hashlib

def compute_content_hash(markdown: str) -> str:
    """Compute SHA-256 hash of content."""
    return hashlib.sha256(markdown.encode()).hexdigest()

def should_reingest(lesson_path: str, client: QdrantClient, collection: str) -> bool:
    """Check if lesson needs re-ingestion."""
    content = read_file(lesson_path)
    new_hash = compute_content_hash(content)

    # Search for existing chunks from this lesson
    results = client.scroll(
        collection_name=collection,
        scroll_filter={
            "must": [
                {"key": "lesson_url", "match": {"value": lesson_path}}
            ]
        },
        limit=1,
    )

    if not results[0]:  # No existing chunks
        return True

    old_hash = results[0][0].payload.get("content_hash")
    return old_hash != new_hash  # Re-ingest if hash changed
```

### Deletion Strategy

**Before re-ingesting changed lesson**:
```python
# Delete all chunks from old version
client.delete(
    collection_name="physical-ai-robotics",
    points_selector={
        "filter": {
            "must": [
                {"key": "parent_doc_id", "match": {"value": lesson_uuid}}
            ]
        }
    }
)
```

## Step 6: Query Configuration

### Hardware-Tier Filtered Search

**Core feature**: Only return content compatible with user's hardware

**Query Pattern**:
```python
def search_with_tier_filter(query: str, user_hardware_tier: int, top_k: int = 5):
    """Search with hardware tier filtering."""
    query_vector = embed_text(query)

    results = client.search(
        collection_name="physical-ai-robotics",
        query_vector=query_vector,
        query_filter={
            "must": [
                {"key": "book_id", "match": {"value": "physical-ai-robotics"}},
                {"key": "hardware_tier", "range": {"lte": user_hardware_tier}},  # ≤ user's tier
            ]
        },
        limit=top_k,
    )

    return results
```

**Filter Logic**: `hardware_tier <= user_hardware_tier`
- User with Tier 3 (Jetson) sees Tier 1, 2, 3 content (not Tier 4)
- User with Tier 1 (laptop) sees only Tier 1 content

### Context Expansion (Linked-List Retrieval)

**Goal**: Retrieve adjacent chunks for more context

**Pattern**:
```python
def expand_context(chunk_id: str, before: int = 1, after: int = 1):
    """Retrieve N chunks before and after the matched chunk."""
    chunks = []

    # Get original chunk
    current = client.retrieve(collection_name="...", ids=[chunk_id])[0]
    chunks.append(current)

    # Get previous chunks
    for _ in range(before):
        if current.payload.get("prev_chunk_id"):
            prev = client.retrieve(collection_name="...", ids=[current.payload["prev_chunk_id"]])[0]
            chunks.insert(0, prev)
            current = prev
        else:
            break

    # Get next chunks
    current = chunks[-1]
    for _ in range(after):
        if current.payload.get("next_chunk_id"):
            next_chunk = client.retrieve(collection_name="...", ids=[current.payload["next_chunk_id"]])[0]
            chunks.append(next_chunk)
            current = next_chunk
        else:
            break

    return chunks
```

## Principles

1. **Semantic Chunking First**: Preserve educational structure (L1/L2/L3 sections)
2. **Rich Metadata**: Include all filters needed for personalization (hardware_tier, proficiency_level, module)
3. **Index Frequently Filtered Fields**: Speed up searches with payload indexes
4. **Conservative Chunk Size**: 300-500 tokens balances context and precision
5. **Incremental Updates**: Use hash-based change detection to avoid re-embedding unchanged content
6. **Linked-List Structure**: Connect chunks via prev/next IDs for context expansion
7. **Hardware-Aware Filtering**: Always filter by hardware_tier <= user's tier
8. **Citation-Ready**: Include lesson_url in metadata for source attribution

## Knowledge References

This skill references:

- `knowledge/technical-standards/frontmatter-schema.md` - Metadata field definitions
- `knowledge/hardware-tiers/tier-definitions.md` - Hardware tier filtering logic

## Assets

- `assets/qdrant-collection-template.py` - Ready-to-use Qdrant collection setup script

## Example Usage

**User**: "I need to set up a RAG pipeline for my Physical AI textbook. Students have different hardware (laptops to robots) and I want personalized search."

**Assistant Configuration**:

1. **Metadata Schema**:
   - Required fields: book_id, module, chapter, lesson, hardware_tier, proficiency_level, layer, lesson_title, lesson_url
   - Chunk fields: text, chunk_index, parent_doc_id, prev_chunk_id, next_chunk_id, section_header

2. **Chunking Strategy**:
   - Semantic chunking by `##` headers (preserves L1/L2/L3 structure)
   - Target 400 tokens per chunk
   - Linked-list structure for context expansion

3. **Qdrant Configuration**:
   - Collection: "physical-ai-robotics"
   - Vectors: text-embedding-3-small (1536 dimensions, cosine distance)
   - Indexes: book_id, hardware_tier, module, chapter, lesson

4. **Search Query**:
   - Filter: `hardware_tier <= user_tier` (Tier 1 user sees only Tier 1 content)
   - Top-k: 5 chunks
   - Context expansion: Retrieve prev_chunk_id and next_chunk_id for full context

5. **Incremental Updates**:
   - Compute SHA-256 hash of each lesson
   - Compare with stored hash
   - Re-ingest only if hash changed

**Result**: RAG system that delivers hardware-appropriate, context-rich answers with source citations.
