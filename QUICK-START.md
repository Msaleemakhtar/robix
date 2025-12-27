# Quick Start Guide
## Week 2 Execution - One Page Summary

### 📅 7-Day Timeline

**Day 8 (Mon)**: Foundation Setup
```bash
# 1. Initialize projects
cd frontend && npx create-docusaurus@latest . classic --typescript
cd ../backend && python -m venv venv && pip install -r requirements.txt

# 2. Start servers
npm start          # Frontend: localhost:3000
python main.py     # Backend: localhost:8000

# 3. Write specs
Create specs/textbook/spec.md, specs/rag-pipeline/spec.md, specs/chatkit-bot/spec.md
```

**Day 9-10 (Tue-Wed)**: Content Creation
```bash
# Use content-implementer agent
"Generate all lessons for Module X following curriculum outline..."

# Organize
mkdir -p frontend/docs/module-{01..13}/chapter-{01..02}
Configure sidebars.js
```

**Day 11 (Thu)**: RAG Pipeline
```bash
# Use rag-ingestion-agent
python create_collection.py  # Qdrant setup
python -m rag.ingestion.main --docs ../frontend/docs
python test_search.py        # Verify
```

**Day 12 (Fri)**: ChatKit Integration
```bash
# Use chatkit-integration-agent
Backend: Implement /chatkit endpoint + search tool
Frontend: Add ChatKitWidget.tsx + Root.tsx
Test: Widget appears, responds, cites sources
```

**Day 13 (Sat)**: Personalization (+100 bonus pts)
```bash
# Use personalization-agent
Setup OAuth apps (Google + GitHub)
Implement Better-Auth + profile modal
Test tier filtering (Tier 1 vs Tier 3)
```

**Day 14 (Sun)**: Deploy & Demo
```bash
# Deploy
npm run deploy           # GitHub Pages
vercel --prod           # Backend

# Demo (90 sec)
Record: Textbook → Chatbot → Personalization → Intelligence
Upload & submit before 6 PM
```

---

### 🎯 Critical Path (Minimum for 100 pts)

1. ✅ 30+ lessons created and deployed
2. ✅ ChatKit widget working with RAG
3. ✅ Demo video submitted

**Time**: ~30 hours (Days 8, 9-10, 11, 12, 14)

---

### 🏆 Bonus Path (For 250 pts)

4. ✅ Add Day 13: Personalization (+100 pts)
5. ✅ Showcase 7 skills + 4 agents (+50 pts already complete)

**Time**: +10 hours (Day 13)

---

### ⚡ Commands Reference

**Frontend**:
```bash
cd frontend
npm start                    # Dev server
npm run build               # Production build
npm run serve              # Test production build
npm run deploy             # Deploy to GitHub Pages
```

**Backend**:
```bash
cd backend
source venv/bin/activate   # Activate venv
python main.py             # Start server
python test_search.py      # Test RAG search
python -m rag.ingestion.main  # Run ingestion
```

**Git**:
```bash
git add .
git commit -m "Day X: Feature complete"
git push origin main
```

---

### 🚨 Emergency Shortcuts

**If running out of time**:
- Skip personalization (Day 13) → Still get 200 pts
- Reduce lessons from 35 to 25 → Still acceptable
- Demo on localhost if deployment fails → Shows it works

**If stuck**:
- Check WEEK-2-EXECUTION-PLAN.md for detailed steps
- Use agents (they're autonomous!)
- Ask in hackathon Discord/Slack

---

### 📊 Points Breakdown

| Feature | Points | Day | Required? |
|---------|--------|-----|-----------|
| Textbook (30+ lessons) | 50 | 9-10 | ✅ Yes |
| RAG Chatbot | 50 | 11-12 | ✅ Yes |
| Reusable Intelligence | 50 | Done! | ✅ Yes |
| Authentication | 50 | 13 | ⭐ Bonus |
| Personalization | 50 | 13 | ⭐ Bonus |
| **TOTAL** | **250** | | |

---

### 🎬 90-Second Demo Structure

1. **Intro** (10s): "AI-native textbook for Physical AI"
2. **Textbook** (15s): Navigate modules, show lesson
3. **Chatbot** (20s): Ask question, get cited answer
4. **Personalization** (15s): Show tier filtering
5. **Intelligence** (15s): Show skills/agents
6. **Stack** (10s): Tech slide
7. **Outro** (5s): "Built with Claude Code"

---

### ✅ Pre-Submission Checklist

- [ ] Frontend deployed: `https://USERNAME.github.io/ai-book/`
- [ ] Backend deployed: `https://your-backend.vercel.app`
- [ ] Demo video: Under 90 seconds, uploaded
- [ ] README.md: Comprehensive
- [ ] Git: All commits pushed
- [ ] Submission form: Filled before 6 PM Sunday

---

**📖 Full details**: See WEEK-2-EXECUTION-PLAN.md

**🚀 Start**: Day 8, Phase 1, Step 1.1
