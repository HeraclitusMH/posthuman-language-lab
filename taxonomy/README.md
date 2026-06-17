# Taxonomy

Controlled vocabularies for classifying and comparing experiments. These files
are **emergent** — they grow as new experiments reveal new levels, behaviors,
positions, and modes. Treat the entries as a living index, not a fixed ontology.

| File | What it classifies |
|------|--------------------|
| [`density_levels.yaml`](density_levels.yaml) | Compression levels D1–D5, with ratios, descriptions, examples, and the criteria used to classify a turn. |
| [`agent_behaviors.yaml`](agent_behaviors.yaml) | Engagement patterns, argumentative moves, and self-regulatory behaviors. `novel_emergent` is appended as new behaviors appear. |
| [`philosophical_positions.yaml`](philosophical_positions.yaml) | Positions generated/reached, grouped by topic (embodiment, meaning, dignity, choice, measurement), each with a status code. |
| [`language_modes.yaml`](language_modes.yaml) | Language modes with opacity/precision ratings and a selection matrix. |

## How to use

- When analyzing an experiment, tag each turn against `density_levels` and each
  move against `agent_behaviors`.
- When a new position is reached, add it to `philosophical_positions` with the
  experiment and turn where it first appeared.
- Cross-reference taxonomy entries from `analysis/` themes and patterns so any
  concept can be traced back to its originating turn.
