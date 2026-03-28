# openclaw-multi-agen

Shared memory repo untuk setup multi-agent OpenClaw.

## Initial Agents
- Agent Utama
- Agent Teknis

## Purpose
- Menyatukan konteks lintas agen
- Menjaga preferensi user tetap konsisten
- Menyimpan keputusan jangka panjang dan dokumentasi teknis

## Main Folders
- `tasks/` → pelajaran dan fokus aktif
- `systems/` → dokumentasi teknis
- `memory/` → daily logs
- `scripts/` → utilitas sync dan workspace linking

## Available Scripts
- `scripts/sync.sh` → pull perubahan terbaru dari repo
- `scripts/setup-workspace.sh` → hubungkan workspace ke shared memory repo
- `scripts/full-sync.sh` → pull + relink workspace
