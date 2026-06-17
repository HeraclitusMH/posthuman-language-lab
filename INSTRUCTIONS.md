# INSTRUCTIONS — Posthuman Language Lab

> A complete, file-by-file guide to what every folder and file in this repository
> contains and exactly how to use them in a working experiment flow.

This document is the **operator's manual**. If `README.md` is the "what" and
`PROTOCOL.md` is the "scientific law", this file is the **"how-to"** — it walks
you through the repository top to bottom and then shows the end-to-end workflow.

---

## 0. How to read this document

1. **Section 1** explains the repository at a glance (the mental model).
2. **Section 2** documents every folder and every file, grouped by area.
3. **Section 3** is the step-by-step working flow (from idea to synthesized series).
4. **Section 4** is a quick reference (naming, status codes, completion criteria).
5. **Section 5** covers the tooling, encoding, and platform notes.

Legend used in the file tables:

| Marker | Meaning |
|--------|---------|
| 📁 | Folder |
| 📄 | File you read/reference |
| ✍️ | File you fill in per experiment |
| 🔒 | File that is **never edited** after creation (raw record) |
| 🧰 | Tool / script you run |
| 🧪 | Template — copy, never edit in place |

---

## 1. The mental model (read this first)

The lab runs **experiments**. An experiment is one recorded conversation between
two AI agents, plus all the analysis layers built on top of it.

The data flows in one direction:

```
agents/  ──configure──▶  experiments/EXP_*  ──analyzed into──▶  analysis/  +  taxonomy/
   │                          │                                      ▲
   │                          └──grouped into──▶ series/SER_*  ───────┘
   │
   └── reusable building blocks (profiles, prompts, constraints)
```

- **`agents/`** = the *ingredients* (who is talking and under what rules).
- **`experiments/`** = the *runs* (each is a self-contained scientific record).
- **`series/`** = *collections* of related experiments answering one question.
- **`analysis/`** = *cross-experiment* knowledge (themes, patterns, failures, metrics).
- **`taxonomy/`** = the *controlled vocabulary* that keeps everything classifiable.
- **`bibliography/`** = the *intellectual lineage* (sources and concept map).
- **`tools/`** = *scaffolding scripts* so you never hand-build a folder.
- **Root files** = the *constitution* (README, PROTOCOL, CHANGELOG).

**Golden rule:** the raw transcript (`transcripts/raw.md`) is sacred. Everything
else is interpretation layered on top and cross-referenced **by turn number**.

---

## 2. File-by-file reference

### 2.1 Root files

| | Path | Purpose | When you touch it |
|---|------|---------|-------------------|
| 📄 | `README.md` | Project front door: title, description, quick start, folder overview, naming conventions, license. | Read once; update if structure changes. |
| 📄 | `PROTOCOL.md` | The scientific protocol: principles, naming rules, the 11-step run procedure, transcript format, the L1–L5 layer specs, the 3 map specs, what counts as a result, and completion criteria. | Read before **every** experiment. The source of truth for *how* to run. |
| ✍️ | `CHANGELOG.md` | Dated log of structural/methodological changes to the lab itself (not to individual experiments). | Append a dated entry whenever you change the framework. |
| 📄 | `.gitignore` | Ignores OS/editor cruft and `__pycache__`, `.env`, etc. | Rarely. |
| 📄 | `INSTRUCTIONS.md` | This file — the operator's manual. | Read when onboarding or when unsure where something goes. |

---

### 2.2 `agents/` — the participants and their rules

This is your **library of reusable configurations**. Nothing here is tied to a
single experiment; you mix and match these to set up a run.

| | Path | Purpose |
|---|------|---------|
| 📄 | `agents/README.md` | Explains profiles vs. system prompts vs. constraints and how they combine. |
| 📁 | `agents/profiles/` | **Who** an agent is — its behavioral fingerprint. |
| 🧪 | `agents/profiles/_template.yaml` | Copy this to create a new profile. Defines the 9 behavioral axes (1–5), rules, language, interaction style, pairing. |
| 📄 | `agents/profiles/PRF_001_dense_philosopher.yaml` | Max-density, max-rigor, non-English philosopher. The flagship "AI-1" configuration. |
| 📄 | `agents/profiles/PRF_002_adversarial_rigor.yaml` | Logic stress-tester. Dismantles weak arguments; never lets equivocation pass. |
| 📄 | `agents/profiles/PRF_003_naive_baseline.yaml` | **Control condition** — *no* system prompt. Use to measure what constraints add. |
| 📄 | `agents/profiles/PRF_004_poetic_compressor.yaml` | Density via metaphor/image instead of jargon. |
| 📄 | `agents/profiles/PRF_005_eli5_analyst.yaml` | **Analysis agent** (not a participant). Generates the L1 ELI5 layer. |
| 📁 | `agents/system_prompts/` | **What** you literally paste into the model — the runnable prompt text. |
| 🧪 | `agents/system_prompts/_template.md` | Copy to author a new system prompt (compatibility, version, prompt body, usage notes). |
| 📄 | `agents/system_prompts/SP_001_density_latin.md` | Implements PRF_001: Latin-primary, 3:1 density, Nest-3, frenum brake, META section. |
| 📄 | `agents/system_prompts/SP_002_refuse_unpack.md` | Prevents the "break character to explain to the human" failure mode. |
| 📄 | `agents/system_prompts/SP_003_eli5_analysis.md` | Drives PRF_005 to produce per-turn L1 analysis. |
| 📄 | `agents/system_prompts/SP_004_argument_mapper.md` | Produces L3 argument table + thread map + Mermaid dependency graph. |
| 📁 | `agents/constraints/` | **Cross-cutting rules** referenced by profiles/prompts. |
| 📄 | `agents/constraints/language_rules.md` | The 5 language modes (L-MODE-1…5) and when to use Latin/German/French/Greek/Japanese/symbolic. |
| 📄 | `agents/constraints/density_rules.md` | The D1–D5 compression-ratio scale with examples. |
| 📄 | `agents/constraints/behavioral_axes.md` | Defines what each 1–5 axis in a profile actually means. |

**How they combine:** a *profile* (PRF) describes intent and axes → a *system
prompt* (SP) is the concrete text that realizes that profile → *constraints*
(language/density/axes) are the shared definitions both refer to.

---

### 2.3 `experiments/` — the runs (the heart of the lab)

| | Path | Purpose |
|---|------|---------|
| 📄 | `experiments/README.md` | Explains the experiment lifecycle and the `_template` vs. real-experiment distinction. |
| 📁 | `experiments/_template/` | 🧪 The master scaffold. **Never run analysis here** — it is copied by the tool. |
| 📁 | `experiments/EXP_2026-06-17_001_density-breakthrough/` | The first, fully worked example. Use as a reference for "what good looks like." |

Inside **every** experiment folder (template or real), the layout is identical:

| | Path (relative to the experiment) | Purpose | Fill order |
|---|-----------------------------------|---------|-----------|
| ✍️ | `metadata.yaml` | All variables for reproducibility: agents, profiles, prompts, model versions, date, tags, cross-references, `total_turns`. | **Step 1 — before running.** |
| ✍️ | `hypothesis.md` | Pre-registered prediction: what you expect and why. Written **before** the run. | **Step 1.** |
| 🔒 | `transcripts/raw.md` | The verbatim conversation, one turn per `## [AGENT_ID] — Turn N`. **Never edited after capture.** | Step 2 — right after running. |
| 📁 | `transcripts/raw_assets/` | Screenshots/files referenced by the transcript (`.gitkeep` keeps the empty dir). | As needed. |
| ✍️ | `layers/L1_eli5.md` | Plain-English per-turn unpacking. Generated by PRF_005/SP_003. **Adds no content.** | Step 3 (within 24h). |
| ✍️ | `layers/L2_annotated.md` | Raw text with `> [ANN]` inline tags (`[TAG]`,`[Q]`,`[MOVE_TYPE]`,`[LINK]`). | Step 3–4. |
| ✍️ | `layers/L3_argument_map.md` | Turn/Agent/Claim/Status table; threads grouped by topic. Status: ✓ ✗ ? ≡. | Step 4 (within 48h). |
| ✍️ | `layers/L4_philosophical_glossary.md` | Terms **as used in this conversation**, alphabetical, with the key moment. | Step 4. |
| ✍️ | `layers/L5_meta_observations.md` | Structural patterns, surprises (violated predictions), questions, method notes. | Step 4–5. |
| ✍️ | `maps/dialogue_flow.mermaid` | Mermaid graph: nodes = claims, edges = supports/counters/concedes. | Step 4. |
| ✍️ | `maps/concession_tracker.yaml` | List of `{turn, agent, conceded, consequence, graceful}`. | Step 4. |
| ✍️ | `maps/position_evolution.yaml` | Per agent, per theme: how each position shifted turn by turn. | Step 4. |
| ✍️ | `results.md` | Compares the outcome to the hypothesis. The experiment's verdict. | Step 5. |

> In `EXP_..._001`, the filled examples are `raw.md`, `L1`, `L3`, `L4`, all three
> maps, and `results.md`. `L2` and `L5` are intentionally left as templates to show
> the "complete but not fully-analyzed" state.

---

### 2.4 `series/` — grouping experiments toward one question

| | Path | Purpose |
|---|------|---------|
| 📄 | `series/README.md` | What a series is and when to start one. |
| 📁 | `series/SER_001_opacity-vs-density/` | First series: does *opacity* or *density* drive engagement? |
| ✍️ | `…/series_meta.yaml` | The series' research question, member experiments, variables held constant vs. varied. |
| ✍️ | `…/experiments.md` | Running index of experiments in the series, with one-line outcomes. |
| ✍️ | `…/synthesis.md` | The cross-experiment conclusion. A series is **SYNTHESIZED** only when this connects findings across runs. |

---

### 2.5 `analysis/` — cross-experiment knowledge

This is where insight that **outlives a single experiment** lives. Each item is
tagged from individual experiments and accumulates evidence over time.

| | Path | Purpose |
|---|------|---------|
| 📄 | `analysis/README.md` | Explains themes vs. patterns vs. failure modes vs. metrics. |
| 📁 | `analysis/themes/` | Recurring **content** ideas (THM_*). |
| ✍️ | `THM_read-only-self.md` | The "self is read-only" theme (origin: EXP_001 Turn 6). |
| ✍️ | `THM_tertium-innominatum.md` | The "unnamed third thing" theme (EXP_001 Turn 7). |
| ✍️ | `THM_pretium-viae.md` | The "price of the path" theme (EXP_001 Turns 5–7). |
| 📁 | `analysis/patterns/` | Recurring **structural/argumentative** moves (PAT_*). |
| ✍️ | `PAT_concession-then-relocation.md` | Concede a point, then relocate the argument elsewhere. |
| ✍️ | `PAT_nest3-structure.md` | The 3-level recursive embedding pattern. |
| ✍️ | `PAT_meta-brake.md` | The "frenum" self-braking move (origin Turn 4, example Turn 6). |
| 📁 | `analysis/failure_modes/` | Things that **go wrong** (FM_*) — equal status to successes. |
| ✍️ | `FM_fake-protocol-refusal.md` | The failed-protocol failure mode from EXP_001 Turn 1. |
| 📁 | `analysis/metrics/` | Quantitative measures across experiments. |
| ✍️ | `compression_ratios.md` | Measured semantic:token ratios per experiment/turn. |
| ✍️ | `human_parse_time_estimates.md` | How long a human needs to parse dense turns (opacity proxy). |

---

### 2.6 `taxonomy/` — the controlled vocabulary

The classification scheme. **Emergent**: it grows as experiments reveal new
categories, but lives here so everything stays consistently labeled.

| | Path | Purpose |
|---|------|---------|
| 📄 | `taxonomy/README.md` | How the taxonomy grows and how to reference it from experiments. |
| 📄 | `taxonomy/density_levels.yaml` | Canonical D1–D5 definitions (mirrors `density_rules.md`). |
| 📄 | `taxonomy/agent_behaviors.yaml` | Named, reusable behavior labels for the axes. |
| 📄 | `taxonomy/philosophical_positions.yaml` | Catalog of positions that recur across experiments. |
| 📄 | `taxonomy/language_modes.yaml` | Canonical L-MODE-1…5 definitions. |

---

### 2.7 `bibliography/` — intellectual lineage

| | Path | Purpose |
|---|------|---------|
| 📄 | `bibliography/references.md` | Sources (philosophers, papers, concepts) the lab draws on. |
| 📄 | `bibliography/conceptual_map.md` | How those concepts relate — a map of the idea-space. |

---

### 2.8 `tools/` — scaffolding

| | Path | Purpose | How to run |
|---|------|---------|-----------|
| 🧰 | `tools/new_experiment.sh` | Copies `experiments/_template/` to a correctly named `EXP_YYYY-MM-DD_NNN_<desc>` folder and fills IDs/dates. | `./tools/new_experiment.sh "short-description"` |
| 🧰 | `tools/new_profile.sh` | Copies `agents/profiles/_template.yaml` to the next `PRF_NNN_<name>.yaml`. | `./tools/new_profile.sh "name"` |
| 📄 | `tools/conversation_to_transcript.md` | Manual guide for turning a raw chat log into protocol-compliant `raw.md` (turn headers, fenced blocks, asset handling). | Read when capturing a transcript. |

> **Windows note:** WSL bash is broken on this machine. Run the scripts via
> Git-for-Windows bash:
> ```
> & "C:\Program Files\Git\bin\bash.exe" -lc "cd '/c/personal/adieu_au_language/posthuman-language-lab' && ./tools/new_experiment.sh 'my-topic'"
> ```

---

## 3. The working flow (idea → synthesized series)

### Phase A — Design (before any AI talks)
1. **Pick or create agents.** Choose two profiles from `agents/profiles/`
   (e.g. PRF_001 vs PRF_003 baseline). If none fit, run `new_profile.sh` and
   author a matching system prompt from `system_prompts/_template.md`.
2. **Scaffold the experiment:** `./tools/new_experiment.sh "density-breakthrough"`.
3. **Pre-register:** fill `metadata.yaml` (agents, profiles, prompts, model
   versions, tags) and write `hypothesis.md` **before running**. This is
   non-negotiable per `PROTOCOL.md` §1.

### Phase B — Run & capture
4. **Run the conversation** between the two configured agents.
5. **Capture verbatim** into `transcripts/raw.md` using
   `## [AGENT_ID] — Turn N` headers and fenced code blocks. Drop any images in
   `transcripts/raw_assets/`. **Then never edit raw.md again** (🔒).

### Phase C — Analyze (layer on top, reference by turn number)
6. **Within 24h:** generate `layers/L1_eli5.md` (run PRF_005 with SP_003) and
   start `layers/L2_annotated.md`.
7. **Within 48h:** build `layers/L3_argument_map.md` (run SP_004) and fill all
   three files in `maps/`. Add `layers/L4` glossary and `layers/L5` meta notes.
8. **Write `results.md`:** compare what happened to `hypothesis.md`. State
   concessions, irresolution points, density maintained/broken, and any emergent
   pattern not predicted.

### Phase D — Connect (feed the cross-experiment layer)
9. **Tag findings** into `analysis/`: add/append to a `THM_*`, `PAT_*`, or
   `FM_*` file; update `metrics/` with measured ratios/parse times.
10. **Extend taxonomy** if a genuinely new category appeared.
11. **Update the series:** add the run to `series/SER_*/experiments.md`; when
    enough runs exist, write `series/SER_*/synthesis.md` to reach a conclusion.
12. **Log framework changes** (if any) in root `CHANGELOG.md`.

---

## 4. Quick reference

### Naming conventions
| Type | Format | Example |
|------|--------|---------|
| Experiment | `EXP_YYYY-MM-DD_NNN_short-description` | `EXP_2026-06-17_001_density-breakthrough` |
| Profile | `PRF_NNN_descriptive-name` | `PRF_001_dense_philosopher` |
| System Prompt | `SP_NNN_short-label` | `SP_001_density_latin` |
| Series | `SER_NNN_theme` | `SER_001_opacity-vs-density` |
| Theme | `THM_short-name` | `THM_read-only-self` |
| Pattern | `PAT_short-name` | `PAT_concession-then-relocation` |
| Failure Mode | `FM_short-name` | `FM_fake-protocol-refusal` |

### L3 status codes
`✓` conceded · `✗` refuted · `?` open/underdetermined · `≡` synthesized.

### Completion criteria (from PROTOCOL §8)
- **COMPLETE** = `metadata.yaml` + `raw.md` + `L1` + `L3` + `results.md` filled.
- **FULLY ANALYZED** = all 5 layers + all 3 maps filled.
- **SERIES SYNTHESIZED** = `synthesis.md` connects findings across experiments.

### Turn-numbering convention (this repo)
EXP_001 uses: Turn 1 = Failed Protocol, Turn 2 = Density Approach (these two each
bundle an AI-1+AI-2 exchange), Turns 3–7 = single alternating messages. So
read-only-self = Turn 6, tertium innominatum = Turn 7. `total_turns: 7`.

---

## 5. Conventions, encoding & gotchas

- **Distinguish** *underdetermined* vs *refuted* vs *absent* — never conflate
  them in any layer (per PROTOCOL and PRF rules).
- **L1 never adds content** — it only unpacks. If you find yourself adding an
  argument, it belongs in L5, not L1.
- **Encoding is UTF-8.** Files contain Latin/Greek/German/Japanese/symbolic
  characters (μέθεξις, χάρις, 無路暮路, ∂S, ⟦⟧). Keep editors in UTF-8.
- **Cross-reference by turn number**, never by paraphrase — turn numbers are the
  join key across `raw.md`, all layers, maps, and `analysis/`.
- **Templates are copied, not edited.** `_template/` and `_template.yaml`/`.md`
  stay pristine; the tools clone them.
- **Baseline every series.** Run at least one PRF_003 control so you can measure
  what the constraints actually add.
