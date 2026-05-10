# Brain-Inspired Checklist

Use this checklist when the paper involves brain-inspired computing, spiking neural networks, neuromorphic systems, cognitive mapping, biologically inspired navigation, or neuroscience-grounded claims.

## Biological Plausibility

Ask:

- Which biological constraint is actually modeled: spikes, locality, recurrence, energy, anatomy, learning rule, or task ecology?
- Is the biological analogy mechanistic or only metaphorical?
- Which aspects of biology are intentionally abstracted away?
- Does the paper test a biological prediction, or only borrow inspiration?

Flag:

- "Biologically plausible" used without defining the criterion
- Neural coding claims without analysis of coding variables or temporal structure
- Brain-region mapping that is narrative rather than evidence-based

## Spiking And Neuromorphic Computation

Ask:

- What neuron model, surrogate gradient, coding scheme, and time discretization are used?
- What is the training path: direct training, ANN-to-SNN conversion, local learning, or hybrid?
- Is temporal dynamics essential, or could a static ANN likely match the result?
- Are latency, event sparsity, memory, and energy measured or only asserted?

Flag:

- Energy-efficiency claims without hardware or realistic proxy evidence
- Spiking presented as novelty when the training remains standard backprop with limited temporal analysis
- No ablation showing why spikes matter

## Brain-Inspired Navigation

Ask:

- Is the task allocentric, egocentric, or mixed?
- Does the model perform path integration, mapping, localization, planning, or policy learning?
- Which neuroscience motifs appear: place cells, grid cells, head-direction cells, boundary cells, replay, successor representation?
- Are the motifs functionally tested or only visualized?
- Does evaluation include generalization across maze topology, noise, embodiment, or sim-to-real shift?

Flag:

- Grid/place-cell claims based only on pretty activation maps
- Strong navigation claims on oversimplified mazes without long-horizon stress tests
- No comparison against modern RL or SLAM-style baselines when appropriate

## Neuroscience Alignment

Ask:

- What brain area, species, recording modality, or behavioral paradigm is relevant?
- Is the model fitted to data, compared to data, or merely inspired by prior neuroscience?
- Are claims correlational, predictive, or causal?
- Does the experimental paradigm match the scope of the conclusion?

Flag:

- Over-interpretation from correlation to mechanism
- Ignoring alternative hypotheses for neural similarity
- Using one dataset to justify broad claims about cognition

## What To Preserve In Notes

Always preserve:

- The exact biological claim
- The exact computational mechanism
- The exact evidence supporting the bridge between the two
- The main unresolved gap between inspiration and validation
