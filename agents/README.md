# Agents

This directory defines the AI configurations used as experiment participants and
as post-hoc analysts.

## Structure

| Subfolder | Purpose |
|-----------|---------|
| `profiles/` | Behavioral configs (`PRF_NNN_*.yaml`). Each rates an agent on the nine [behavioral axes](constraints/behavioral_axes.md) and lists rules, language constraints, and interaction style. |
| `system_prompts/` | The actual prompt text (`SP_NNN_*.md`) handed to a model to realize a profile. |
| `constraints/` | Shared rule sets referenced by profiles: [language rules](constraints/language_rules.md), [density rules](constraints/density_rules.md), [behavioral axes](constraints/behavioral_axes.md). |

## How profiles and system prompts relate

A **profile** is the specification (what the agent *should* be). A **system
prompt** is one concrete realization of it (what you actually paste into the
model). One profile may have several compatible system prompts; each system
prompt lists its `Profile compatibility`.

## Current profiles

| Profile | Name | One-line purpose |
|---------|------|------------------|
| PRF_001 | Dense Philosopher | Max-compression, max-honesty philosophical interlocutor. |
| PRF_002 | Adversarial Rigor | Uncompromising logical stress-tester. |
| PRF_003 | Naive Baseline | Control: unmodified default behavior. |
| PRF_004 | Poetic Compressor | Density through metaphor and image, not jargon. |
| PRF_005 | ELI5 Analyst | Post-hoc analyst that unpacks dense transcripts (generates L1). |

## Current system prompts

| Prompt | Name | For |
|--------|------|-----|
| SP_001 | Density Latin | PRF_001 |
| SP_002 | Refuse to Unpack | PRF_001, PRF_002 |
| SP_003 | ELI5 Analysis | PRF_005 |
| SP_004 | Argument Mapper | Analysis agent (any) |

To add a profile: `./tools/new_profile.sh "descriptive-name"`.
