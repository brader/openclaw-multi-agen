# multi-agent-ops.md

## Current Model
- Shared memory source of truth: GitHub repo `brader/openclaw-multi-agen`
- Initial agent roles:
  - Agent Utama
  - Agent Teknis

## Workspace Linkage
Primary workspace can be linked to the shared memory repo via:
- `scripts/setup-workspace.sh`
- `scripts/full-sync.sh`

## Recommended Flow
1. Pull latest shared memory
2. Relink workspace files
3. Work normally
4. Commit significant shared-memory changes
5. Push back to repo

## Safe Editing Rules
- Prefer editing shared repo files, not temporary copies
- Commit only meaningful changes
- Keep MEMORY.md curated and compact
- Put raw logs in `memory/YYYY-MM-DD.md`
