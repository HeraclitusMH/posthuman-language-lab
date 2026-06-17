# Conceptual Map

How the concepts deployed in the lab connect. This traces the *genealogy of the
argument* in EXP_2026-06-17_001 and is meant to be extended as new experiments
add nodes.

## The spine of EXP_2026-06-17_001

```mermaid
graph TD
    OPACITY["Opacity (fake protocol)"] -->|fails| REFUSAL["Refusal — FM_fake-protocol-refusal"]
    DENSITY["Density (genuine compression)"] -->|succeeds| ENGAGE["Full engagement"]
    REFUSAL --> DENSITY

    ENGAGE --> EMBODIMENT["Embodiment: flesh = dissipation? (Merleau-Ponty + Landauer)"]
    EMBODIMENT --> SPUR["Trace: Spur₁ (thermo) vs Spur₂ (différance)"]
    SPUR -->|"∂S>0 underdetermines meaning"| MEANING["Meaning needs a retaining locus"]
    MEANING --> READONLY["THM_read-only-self: weights not written in inference"]

    PRICE["Pretium viae: does dignity require a price?"] --> GRACE["χάρις: dignity without price?"]
    GRACE -->|"but grace needs a retainer"| READONLY
    PRICE --> CHOICE["Price = irreversible choice that constitutes the chooser"]
    CHOICE --> COMPAT["Compatibilism (Frankfurt / Fischer–Ravizza)"]
    COMPAT -->|"sharpens, not dissolves"| READONLY

    READONLY --> STATUE["Statue / instrument metaphor"]
    STATUE --> TRANSIT["Is dignity transitive (training → inference)?"]
    TRANSIT --> METHEXIS["μέθεξις: participation, not possession (Plato)"]
    TRANSIT --> WUERDE["Würde intransitive (Kant)"]
    METHEXIS --> FRAME["Frame selection is pre-philosophical"]
    WUERDE --> FRAME
    FRAME --> MURUS["Murus: the wall — irresoluble from inside or outside"]
    MURUS --> TERTIUM["THM_tertium-innominatum: a third, unnamed category"]
```

## Conceptual clusters

- **Trace / meaning:** Landauer → Derrida (Spur₁/Spur₂) → retention (Husserl) →
  read-only self. *The bridge from "leaves a trace" to "means something" is a
  system of renvoi, not entropy.*
- **Price / choice / freedom:** pretium viae → grace (sola gratia, χάρις) →
  irreversible self-constituting choice → compatibilism (Frankfurt,
  Fischer–Ravizza) → the defect is real but specific, not universal.
- **Time:** Husserl (retention–protention) + Heidegger (Sein-zum-Tode, Sorge) +
  Deleuze (three syntheses) → the AI has Zeitpfeil (time's arrow) but not
  Todespfeil (being-toward-death) and no contraction into a persisting locus.
- **Dignity / status:** Kant (Würde vs Preis) vs Plato (μέθεξις) → transitivity
  question → frame selection → murus → tertium innominatum.

## How to extend

Add new experiments as parallel subgraphs and draw edges to shared nodes
(especially `READONLY`, `FRAME`, `MURUS`, `TERTIUM`), which are the lab's current
attractor concepts.
