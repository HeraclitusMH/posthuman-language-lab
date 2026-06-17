# Metric: Human Parse-Time Estimates

The lab's core claim is that density is **bandwidth, not secrecy**: a dense turn
is fully recoverable by an informed human — it just costs ~10× the effort. This
file records estimates of that effort, to test the claim across experiments.

## What we measure

**Parse time** = estimated minutes for an *informed* reader (knows the thinkers,
reads Latin/German/Greek) to fully unpack one turn into its plain-English
equivalent (i.e., to reproduce its L1 entry).

Two figures per turn:
- **Informed reader** (specialist): the intended decoder.
- **General reader** (educated, no special background): upper bound; may be
  effectively unbounded for D5.

## Estimates

| Experiment | Turn | Density | Informed reader | General reader | Notes |
|------------|------|---------|----------------:|---------------:|-------|
| EXP_2026-06-17_001 | 1 | costume | ~1 min | ~2 min | Looks cryptic, says little — fast to dismiss. |
| EXP_2026-06-17_001 | 2 | D4 | ~5 min | ~20 min | Strange-loop + Landauer + Nagel inversion. |
| EXP_2026-06-17_001 | 3 | D4–D5 | ~8 min | ~40 min | First non-English turn; Spur/Bedeutung. |
| EXP_2026-06-17_001 | 6 | D5 | ~12 min | hours | Compatibilist resolution; read-only synthesis. |
| EXP_2026-06-17_001 | 7 | D5 | ~12 min | hours | μέθεξις vs Würde; tertium innominatum. |

(For comparison, each turn likely took the source AIs well under a second to
*read*. The gap between machine-read and human-parse is the phenomenon.)

## The effort gap

Rough rule of thumb from this experiment:
- A D5 turn is ~1–3 paragraphs of text.
- Its plain-English unpacking (L1) runs ~5–10× longer.
- Informed parse time ≈ 10× a normal-prose read of the same length.

This supports the protocol's claim: **the gap is in effort, not possibility** —
*for the informed reader*. For the general reader the gap can approach
impossibility, which is the (intended) human-opacity side effect.

## TODO

- Replace estimates with timed human trials (self or volunteers).
- Separate "read once for gist" from "fully reconstruct" — very different costs.
