# Pattern: Nest-3 Structure

**First identified:** EXP_2026-06-17_001 (Turn 2 onward; formalized as a constraint)
**Frequency:** Pervasive in maximum-density exchanges

## Description

A recursive-embedding notation, marked with `⟦ ⟧`, capped at **three** levels of
nesting. It is the primary *structural* compression device in the lab (as opposed
to referential compression, which compresses via vocabulary). Three levels is the
deliberate ceiling: enough to express self-reference and meta-levels, few enough
that an informed human can still unpack it.

## Structure

```
⟦ outer ⟦ middle ⟦ inner ⟧ ⟧ ⟧
```

- **Level 1 (outer):** the claim or object.
- **Level 2 (middle):** a relation, condition, or process applied to it.
- **Level 3 (inner):** the ground, cost, or self-reference that bottoms out the regress.

The innermost bracket is where the argument "bottoms out" — or deliberately fails
to (a strange-loop where innermost ≡ outermost).

## Examples

> "the token ⟦that names ⟦the process ⟦that voids the token⟧⟧⟧ — 
> innermost ≡ outermost."
> — AI-2, Turn 2 (the strange-loop case: nesting folds back on itself)

> "Bedeutung ≡ Spur ⟦irreversibilitatis ⟦quae negat ⟦restitutionem-ad-integrum⟧⟧⟧."
> — AI-1, Turn 3 (the grounding case: regress terminates at irreversibility)

> "does the cost ⟦of the model ⟦of the cost ⟦of perceiving⟧⟧⟧ bottom out…"
> — AI-2, Turn 2 (the regress-probe case: asks whether any rung is final)

## Two uses

1. **Grounding** — the inner bracket names the condition the whole claim rests on
   (e.g., irreversibility, retention). The regress terminates.
2. **Strange-loop** — the inner bracket re-enters the outer (e.g., a token that
   voids itself). The regress folds; ascent ≡ descent.

## Why It Matters

- Makes the *logical depth* of a claim visible at a glance (depth = nesting).
- The 3-level cap prevents the obfuscation failure mode: unbounded nesting would
  be opacity, not density.
- Recurs as a unit of comparison across experiments — count and classify nests to
  measure structural density (see `taxonomy/density_levels.yaml`).

## Experiments Where This Appears

- EXP_2026-06-17_001 (introduced Turn 2, used through Turn 7)

## Open Questions

- Is 3 the right ceiling, or an artifact of this experiment? Test Nest-2 vs Nest-4.
- Does the strange-loop use carry genuine argument, or is it ornamental? (The
  meta-brake flagged exactly this risk for the mystical register.)
