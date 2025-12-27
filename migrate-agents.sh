#!/bin/bash
# Migrate agents from directory structure to flat file format
# AND apply format corrections (add model, skills, tools fields)

set -e

echo "🚀 Migrating agents to flat file format with corrections..."

# Define corrections for each agent
declare -A AGENTS

# content-implementer
AGENTS[content-implementer_model]="sonnet"
AGENTS[content-implementer_skills]="lesson-generator, content-hardware-classifier"
AGENTS[content-implementer_tools]="Read, Write, Edit, Glob, Grep"
AGENTS[content-implementer_desc_suffix]=" Use when: (1) Creating new lesson content for ROS 2, robotics, simulation, or Physical AI topics, (2) User requests lesson on specific robotics concept with target audience, (3) Converting rough content into structured educational format, (4) Ensuring lessons follow frontmatter schema and learning-layer methodology."

# chatkit-integration-agent
AGENTS[chatkit-integration-agent_model]="sonnet"
AGENTS[chatkit-integration-agent_skills]="chatkit-docusaurus-integrator"
AGENTS[chatkit-integration-agent_tools]="Read, Write, Edit, Bash, Glob, Grep"
AGENTS[chatkit-integration-agent_desc_suffix]=" Use when: (1) Integrating OpenAI ChatKit into Docusaurus site, (2) Building RAG-powered chatbot for educational content, (3) Setting up streaming chat responses from FastAPI, (4) Implementing context-aware Q&A with user profiling."

# rag-ingestion-agent
AGENTS[rag-ingestion-agent_model]="sonnet"
AGENTS[rag-ingestion-agent_skills]="rag-pipeline-configurator"
AGENTS[rag-ingestion-agent_tools]="Read, Write, Edit, Bash, Glob"
AGENTS[rag-ingestion-agent_desc_suffix]=" Use when: (1) Setting up RAG pipeline for new textbook or documentation, (2) Implementing Qdrant collection with metadata schema, (3) Creating semantic chunker for educational lessons, (4) Implementing incremental updates for changed content."

# personalization-agent
AGENTS[personalization-agent_model]="sonnet"
AGENTS[personalization-agent_skills]="better-auth-setup, content-hardware-classifier"
AGENTS[personalization-agent_tools]="Read, Write, Edit, Bash, Glob, Grep"
AGENTS[personalization-agent_desc_suffix]=" Use when: (1) Implementing Better-Auth OAuth authentication, (2) Adding user profiling with hardware tier and background collection, (3) Implementing hardware-aware RAG filtering, (4) Creating personalized chatbot responses based on user profile."

# constitution-writer
AGENTS[constitution-writer_model]="opus"
AGENTS[constitution-writer_skills]=""
AGENTS[constitution-writer_tools]="Read, Write, Edit, Glob, Grep"
AGENTS[constitution-writer_desc_suffix]=" Use when: (1) Creating new project constitution, (2) Updating constitutional principles, (3) Adapting constitution for new project type, (4) Defining governance frameworks using Persona + Questions + Principles pattern."

# Process each agent
for agent_dir in .claude/agents/*/; do
    if [ -d "$agent_dir" ]; then
        agent_name=$(basename "$agent_dir")
        old_file="${agent_dir}AGENT.md"
        new_file=".claude/agents/${agent_name}.md"

        if [ -f "$old_file" ]; then
            echo "Processing: $agent_name"

            # Extract body (everything after the closing ---)
            body=$(awk '/^---$/{if(++count==2){found=1;next}}found' "$old_file")

            # Get original description
            desc=$(grep "^description:" "$old_file" | sed 's/^description: //')

            # Add suffix if defined
            desc_suffix_key="${agent_name}_desc_suffix"
            if [ -n "${AGENTS[$desc_suffix_key]}" ]; then
                desc="${desc}${AGENTS[$desc_suffix_key]}"
            fi

            # Get values for this agent
            model_key="${agent_name}_model"
            skills_key="${agent_name}_skills"
            tools_key="${agent_name}_tools"

            model="${AGENTS[$model_key]}"
            skills="${AGENTS[$skills_key]}"
            tools="${AGENTS[$tools_key]}"

            # Extract custom metadata
            type=$(grep "^type:" "$old_file" | sed 's/^type: //' || echo "agent")
            autonomy=$(grep "^autonomy:" "$old_file" | sed 's/^autonomy: //' || echo "")
            decision_points=$(grep "^decision_points:" "$old_file" | sed 's/^decision_points: //' || echo "")

            # Extract uses_knowledge (multiline)
            uses_knowledge=$(awk '/^uses_knowledge:/,/^[a-z_-]+:/ {if(/^  - /) print}' "$old_file")

            # Create new file with corrected frontmatter
            cat > "$new_file" << EOF
---
name: ${agent_name}
description: "${desc}"
# Official optional fields:
model: ${model}
EOF

            # Add skills if not empty
            if [ -n "$skills" ]; then
                echo "skills: ${skills}" >> "$new_file"
            fi

            # Add tools
            echo "tools: ${tools}" >> "$new_file"

            # Add custom metadata
            echo "# Custom metadata (team documentation):" >> "$new_file"
            echo "type: ${type}" >> "$new_file"
            if [ -n "$autonomy" ]; then
                echo "autonomy: ${autonomy}" >> "$new_file"
            fi
            if [ -n "$decision_points" ]; then
                echo "decision_points: ${decision_points}" >> "$new_file"
            fi

            # Add uses_knowledge if present
            if [ -n "$uses_knowledge" ]; then
                echo "uses_knowledge:" >> "$new_file"
                echo "$uses_knowledge" >> "$new_file"
            fi

            # Close frontmatter and add body
            echo "---" >> "$new_file"
            echo "" >> "$new_file"
            echo "$body" >> "$new_file"

            echo "  ✅ Created: $new_file"
        fi
    fi
done

echo ""
echo "✅ Migration complete! Review the new files in .claude/agents/"
echo ""
echo "Next steps:"
echo "1. Review new files: ls -la .claude/agents/*.md"
echo "2. If satisfied, remove old directories: rm -rf .claude/agents/*/"
echo "3. Test triggering with sample prompts"
