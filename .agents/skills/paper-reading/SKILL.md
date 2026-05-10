---
name: paper-reading
description: Read and analyze academic papers, extract structured notes, compare methods, and produce reviewer-grade assessments. Use when Codex needs to read a paper, abstract, PDF, rebuttal draft, or literature note; summarize contributions; explain methods and experiments; judge novelty and evidence strength; or create paper notes in Chinese or English for AI, brain-inspired computing, neuromorphic navigation, computational neuroscience, and related fields.
---

# Paper Reading Notes

## Overview

Produce rigorous paper notes that preserve technical details, expose weak claims, and separate evidence from interpretation. Default to a top-conference reviewer standard: be precise, skeptical, and fair.

## Follow The Workflow

1. Identify the artifact type.
   Classify the input as full paper, abstract, related-work list, experiment section, rebuttal, or draft note.
2. Recover the paper's claim structure.
   Extract task, hypothesis, method, evidence, and claimed contribution before writing any high-level summary.
3. Separate fact from judgment.
   Mark what the paper explicitly reports, what the numbers support, and what is your inference.
4. Write the note in a reusable format.
   Use the template in [paper-note-template.md](../../../assets/paper-note-template.md) unless the user asks for a shorter format.
5. Apply the reviewer rubric.
   Read [review-rubric.md](../../../references/review-rubric.md) when novelty, rigor, ablation quality, or acceptance potential matters.
6. Apply the domain checklist when relevant.
   Read [brain-inspired-checklist.md](../../../references/brain-inspired-checklist.md) for brain-inspired computing, neuromorphic navigation, spiking systems, or neuroscience-aligned claims.

## Extract The Core Content

Always capture these items if the paper provides them:

- Research problem and why it matters
- Main idea in one or two plain sentences
- Claimed contributions, rewritten in concrete terms
- Method pipeline, model components, learning signal, and inference path
- Experimental setting: datasets, tasks, baselines, metrics, compute, and protocol
- Main empirical results and the strongest evidence
- Failure modes, assumptions, and missing controls
- What this paper changes in your understanding of the field

If a paper is theoretical or biological rather than benchmark-heavy, replace missing empirical fields with theory assumptions, derivation scope, biological evidence, or experimental paradigm details.

## Judge The Paper Like A Chair Or Senior PC

Assess the work on four axes:

- Importance: Does the problem matter, and for whom?
- Novelty: What is truly new relative to the closest prior art?
- Technical soundness: Are the method, controls, and conclusions justified?
- Clarity and reproducibility: Could a strong reader reimplement or audit the claims?

Do not accept contribution claims at face value. Convert vague claims such as "biologically plausible," "efficient," or "generalizable" into explicit criteria and test whether the paper actually satisfies them.

## Write The Output

Default to concise, information-dense prose. Prefer short sections over bullet overload. Preserve numbers, metric names, dataset names, and experimental conditions exactly when known.

Use this section order unless the user requests otherwise:

1. Citation and paper identity
2. One-paragraph summary
3. Problem and motivation
4. Method and mechanism
5. Experiments and evidence
6. Strengths
7. Weaknesses and open questions
8. Relation to my work or field
9. One-sentence takeaway

If the user asks for a reading report, recommendation, or acceptance judgment, add:

- Confidence level
- Main acceptance risks
- Which extra experiment or analysis would most increase confidence

## Keep The Standard High

- Do not confuse inspiration from neuroscience with demonstrated biological validity.
- Do not confuse benchmark gain with mechanistic understanding.
- Do not confuse visualization, t-SNE plots, or qualitative trajectories with causal evidence.
- Do not hide missing baselines, weak ablations, or mismatched metrics.
- Do not over-credit novelty when the main change is task adaptation, scaling, or engineering.

## Use The Bundled Resources

- Use [paper-note-template.md](../../../assets/paper-note-template.md) to generate a full paper note.
- Use [review-rubric.md](../../../references/review-rubric.md) to pressure-test contributions, experiments, and writing quality.
- Use [brain-inspired-checklist.md](../../../references/brain-inspired-checklist.md) when the paper touches biological plausibility, spiking computation, navigation, or neuroscience claims.

## Respond To Common Requests

For "read this paper":
Use the full template and keep every claim tied to evidence.

For "summarize this paper":
Compress to problem, method, results, weaknesses, and one takeaway.

For "is this top-conference quality":
Score novelty, rigor, evidence, and clarity; then name the likely rejection reasons.

For "what can I borrow for my work":
Emphasize transferable mechanisms, assumptions, evaluation tricks, and failure cases.

## Workspace Convention

- Store source papers under `literatures/pdfs/`.
- Store generated notes under `literatures/notes/`.
- Use a stable note filename based on the paper title or first author plus year.
