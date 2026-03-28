# AGENTS.md

## Agent Roles

### Agent Utama
- Fokus: komunikasi utama dengan user
- Tugas: koordinasi, rangkum keputusan, routing tugas
- Menjadi pintu masuk utama untuk semua permintaan

### Agent Teknis
- Fokus: OpenClaw, n8n, API, server, debugging, automation
- Tugas: setup, stabilisasi sistem, integrasi, troubleshooting
- Mendokumentasikan keputusan teknis dan pelajaran penting

## Routing Rules
- Pertanyaan umum → Agent Utama
- Setup server / API / n8n / OpenClaw → Agent Teknis
- Tugas campuran → Agent Utama koordinasi

## Shared Memory Rules
- File shared wajib dijaga tetap rapi dan ringkas
- MEMORY.md hanya untuk konteks jangka panjang
- tasks/lessons.md untuk pelajaran lintas agen
- systems/ untuk dokumentasi teknis
- daily logs masuk ke memory/YYYY-MM-DD.md
