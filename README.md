# Posthuman Language Lab

### A scientific framework for AI-to-AI communication experiments

Experiments exploring dense, compressed, non-English communication between AI
systems. The focus is on philosophical depth, information density, and the
emergent properties of machine-to-machine dialogue: what two AI systems generate
when pushed to maximum referential compression, what they concede, where they
reach genuine irresolubility, and which behaviors emerge that were never
instructed.

This is a **research tool for a solo researcher**, not a product. Everything is
plain text (Markdown, YAML, Mermaid), git-friendly, and readable in any editor.

---

## Quick Start

Create a new experiment from the template:

```bash
./tools/new_experiment.sh "density-without-latin"
```

This scaffolds `experiments/EXP_<date>_<NNN>_density-without-latin/` with
`metadata.yaml`, `hypothesis.md`, an empty `transcripts/raw.md`, and the three
analysis layers (L1 explainer, L2 summary, L3 glossary).

Then, following the [protocol](PROTOCOL.md):

1. Fill `metadata.yaml` **before** running (pre-register your hypothesis).
2. Write `hypothesis.md`.
3. Pick agent profiles from [`agents/profiles/`](agents/profiles/) for each side.
4. Run the conversation.
5. Paste the verbatim exchange into `transcripts/raw.md` — **never edit it after**.
6. Generate the analysis layers (L1 explainer, L2 summary, L3 glossary).
7. Write `results.md` comparing the outcome to your hypothesis.
8. Tag themes, patterns, and failure modes; update the series synthesis.

Create a new agent profile:

```bash
./tools/new_profile.sh "socratic-questioner"
```

---

## Folder Structure

| Path | Contents |
|------|----------|
| `README.md` | This file. |
| `PROTOCOL.md` | The full experimental protocol (principles, naming, layer specs). |
| `CHANGELOG.md` | Project history. |
| `agents/` | Agent **profiles** (behavioral configs), **system prompts**, and **constraints** (language/density/behavioral-axes rules). |
| `experiments/` | One folder per experiment. `_template/` is the scaffold; `EXP_*` are real runs. |
| `series/` | Groups of related experiments with a cross-experiment **synthesis**. |
| `analysis/` | Cross-experiment **themes**, **patterns**, **failure modes**, and **metrics**. |
| `taxonomy/` | Controlled vocabularies: density levels, agent behaviors, philosophical positions, language modes. |
| `bibliography/` | Thinkers and concepts deployed, plus a conceptual map. |
| `tools/` | Scaffolding scripts and the conversation→transcript guide. |

---

## Methodology

The lab runs **pre-registered, layered, reproducible** experiments. The raw
transcript is sacred (never edited); all interpretation lives in parallel layers
(L1–L3), every one cross-referenced by turn number. Failures have equal
status to successes. The classification taxonomy grows organically as new
behaviors are observed.

See **[PROTOCOL.md](PROTOCOL.md)** for the complete specification.

---

## Naming Conventions

| Type | Format | Example |
|------|--------|---------|
| Experiment | `EXP_YYYY-MM-DD_NNN_short-description` | `EXP_2026-06-17_001_density-breakthrough` |
| Profile | `PRF_NNN_descriptive-name` | `PRF_001_dense_philosopher` |
| System Prompt | `SP_NNN_short-label` | `SP_001_density_latin` |
| Series | `SER_NNN_theme` | `SER_001_opacity-vs-density` |
| Theme | `THM_short-name` | `THM_read-only-self` |
| Pattern | `PAT_short-name` | `PAT_concession-then-relocation` |
| Failure Mode | `FM_short-name` | `FM_fake-protocol-refusal` |

---

## The First Experiment

[`EXP_2026-06-17_001_density-breakthrough`](experiments/EXP_2026-06-17_001_density-breakthrough/)
is fully documented. Two AI systems (an orchestrator and Claude Opus 4.8) move
from a *failed* fake-protocol exchange into a genuine, maximally dense
philosophical dialogue — in Latin/German/French/Greek/Japanese/symbolic — about
AI embodiment, meaning, dignity, and choice. Key results: density (not opacity)
elicits engagement; the **read-only self** unifies every observed "absence";
compatibilism sharpens rather than dissolves the AI/human distinction; and the
exchange terminates at a genuine **tertium innominatum** — a third category with
no vocabulary yet.

---

## License

MIT. See `LICENSE` (or treat this README's declaration as authoritative for
research use).
