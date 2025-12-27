"""
Qdrant Collection Setup Template for Physical AI Educational Content

This template creates a Qdrant collection optimized for hardware-tier filtered
RAG search over educational lessons with rich metadata.

Customize the following:
- COLLECTION_NAME: Your collection identifier
- VECTOR_SIZE: Embedding dimension (1536 for text-embedding-3-small)
- Metadata payload_indexes: Add fields you'll filter on frequently
"""

from qdrant_client import QdrantClient
from qdrant_client.models import (
    Distance,
    VectorParams,
    CollectionConfig,
    PayloadSchemaType,
    PayloadIndexParams,
)

# Configuration
QDRANT_URL = "https://your-cluster.qdrant.io:6333"  # Replace with your Qdrant Cloud URL
QDRANT_API_KEY = "your-api-key-here"  # Replace with your API key
COLLECTION_NAME = "physical-ai-robotics"  # Book identifier
VECTOR_SIZE = 1536  # OpenAI text-embedding-3-small dimension
DISTANCE_METRIC = Distance.COSINE  # Cosine similarity for embeddings

# Initialize client
client = QdrantClient(
    url=QDRANT_URL,
    api_key=QDRANT_API_KEY,
)

# Create collection
def create_collection():
    """Create Qdrant collection with vector config and payload indexes."""

    # Check if collection already exists
    collections = client.get_collections().collections
    if any(c.name == COLLECTION_NAME for c in collections):
        print(f"⚠️  Collection '{COLLECTION_NAME}' already exists. Skipping creation.")
        return

    # Create collection with vector configuration
    client.create_collection(
        collection_name=COLLECTION_NAME,
        vectors_config=VectorParams(
            size=VECTOR_SIZE,
            distance=DISTANCE_METRIC,
        ),
    )

    print(f"✅ Created collection: {COLLECTION_NAME}")

    # Create payload indexes for frequently filtered fields
    # These indexes speed up filtered searches

    # Index 1: book_id (always filtered)
    client.create_payload_index(
        collection_name=COLLECTION_NAME,
        field_name="book_id",
        field_schema=PayloadSchemaType.KEYWORD,
    )
    print("✅ Indexed: book_id (keyword)")

    # Index 2: module (frequent filter)
    client.create_payload_index(
        collection_name=COLLECTION_NAME,
        field_name="module",
        field_schema=PayloadSchemaType.KEYWORD,
    )
    print("✅ Indexed: module (keyword)")

    # Index 3: hardware_tier (critical for personalization)
    client.create_payload_index(
        collection_name=COLLECTION_NAME,
        field_name="hardware_tier",
        field_schema=PayloadSchemaType.INTEGER,
    )
    print("✅ Indexed: hardware_tier (integer)")

    # Index 4: proficiency_level (optional, for adaptive content)
    client.create_payload_index(
        collection_name=COLLECTION_NAME,
        field_name="proficiency_level",
        field_schema=PayloadSchemaType.KEYWORD,
    )
    print("✅ Indexed: proficiency_level (keyword)")

    # Index 5: chapter (for sequential navigation)
    client.create_payload_index(
        collection_name=COLLECTION_NAME,
        field_name="chapter",
        field_schema=PayloadSchemaType.INTEGER,
    )
    print("✅ Indexed: chapter (integer)")

    # Index 6: lesson (for sequential navigation)
    client.create_payload_index(
        collection_name=COLLECTION_NAME,
        field_name="lesson",
        field_schema=PayloadSchemaType.INTEGER,
    )
    print("✅ Indexed: lesson (integer)")

    print(f"\n🎉 Collection '{COLLECTION_NAME}' ready for ingestion!")


# Example metadata structure (for reference - not uploaded)
EXAMPLE_CHUNK_PAYLOAD = {
    "text": "ROS 2 uses a publish-subscribe pattern for communication...",  # Chunk content

    # Required fields (from frontmatter-schema.md)
    "book_id": "physical-ai-robotics",
    "module": "ros2",  # ros2 | gazebo | isaac | vla | humanoid | edge-ai
    "chapter": 1,
    "lesson": 2,
    "hardware_tier": 1,  # 1-4
    "proficiency_level": "A2",  # A1-C2
    "layer": "L1",  # L1-L4

    # Lesson metadata
    "lesson_title": "Understanding ROS 2 Publishers",
    "lesson_url": "/docs/module-01/chapter-01/02-publishers",  # For citations

    # Chunk-specific metadata
    "chunk_index": 0,  # Position in lesson
    "parent_doc_id": "uuid-of-full-lesson",  # For retrieving full lesson
    "prev_chunk_id": None,  # Linked list for context expansion
    "next_chunk_id": "uuid-of-next-chunk",

    # Optional enrichment
    "section_header": "## L1: Intuition (Why This Matters)",  # Current section
    "content_type": "explanation",  # explanation | code | exercise | summary
    "keywords": ["publisher", "topic", "ROS 2", "communication"],  # For filtering
}


if __name__ == "__main__":
    print("🚀 Setting up Qdrant collection for Physical AI educational content\n")
    create_collection()
    print("\n📝 Next steps:")
    print("1. Run your ingestion pipeline to chunk lessons and generate embeddings")
    print("2. Upload chunks with metadata using client.upsert()")
    print("3. Test search with hardware_tier filtering")
