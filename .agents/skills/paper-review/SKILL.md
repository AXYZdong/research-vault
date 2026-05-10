---
name: paper-review
description: Review research papers and draft reviewer-style feedback in Chinese and English. Use when Codex needs to assess a submission, write structured review comments, summarize strengths and weaknesses, identify missing baselines or ablations, judge novelty and evidence quality, prepare rebuttal-facing questions, or produce bilingual review reports for AI, machine learning, brain-inspired computing, robotics, systems, or related technical areas.
---

# Paper Review

Produce reviewer-style feedback for research papers. Default to a top-conference standard: precise, evidence-based, skeptical, and fair.

## Follow The Workflow

1. Identify the artifact and review context.
   Determine whether the input is a full submission, abstract, supplementary material, rebuttal, or draft review. If the venue is unknown, assume a generic CS top-conference review standard.
2. Recover the claim structure before judging.
   Extract the problem, claimed novelty, method, evidence, and intended contribution type.
3. Separate observation from verdict.
   Clearly distinguish what the paper explicitly demonstrates from your judgment about sufficiency, significance, or risk.
4. Apply the core review checklist.
   Read [top-conference-review-checklist.md](../../../references/top-conference-review-checklist.md) for contribution, method, experiments, and writing checks.
5. Apply the general reading rubric.
   Read [review-rubric.md](../../../references/review-rubric.md) when novelty, rigor, ablation quality, or acceptance risk needs closer pressure-testing.
6. Apply domain-specific checks when relevant.
   Read [brain-inspired-checklist.md](../../../references/brain-inspired-checklist.md) for brain-inspired computing, spiking computation, navigation, or neuroscience-facing claims.
7. Write a bilingual review.
   Use [paper-review-template.md](../../../assets/paper-review-template.md) unless the user requests a shorter format.

## Extract The Core Content

Always capture these items if available:

- What exact problem the paper addresses
- What the smallest unit of novelty is
- What assumptions the method depends on
- What evidence most strongly supports the claims
- Which baselines, ablations, or controls are missing
- What the main acceptance risks are
- Which one or two questions the authors most need to answer

## Judge Like A Serious Reviewer

Assess the paper on these axes:

- Importance: Does the problem matter, and to which community?
- Novelty: What is truly new beyond recombination, scale, or task transfer?
- Technical soundness: Do the method and experiments justify the conclusions?
- Empirical rigor: Are the baselines, variance, ablations, and metrics sufficient?
- Clarity: Could a careful reader reproduce or audit the main setup?

Do not reward polished framing if the evidence is weak. Do not punish imperfect writing when the contribution is genuinely strong, but do flag clarity issues that block reviewability.

## Write The Output

Default to a bilingual review with both Chinese and English sections. Keep the Chinese and English judgments aligned in substance.

Use this structure unless the user requests otherwise:

1. Paper identity
2. One-paragraph summary
3. Main strengths
4. Main weaknesses
5. Detailed review comments
6. Questions for authors
7. Overall judgment
8. Confidence

If the user asks for a venue-style review, also include:

- Recommendation or score range if requested
- Confidence score if requested
- Ethical or reproducibility concerns if relevant

## Keep The Standard High

- Do not confuse benchmark gains with real novelty.
- Do not accept "first to" claims without checking the smallest real contribution.
- Do not overlook weak baselines, missing variance, or under-specified experimental settings.
- Do not let broad claims outrun the actual evidence.
- Do not write vague criticism; tie every major concern to a concrete paper element.

## Workspace Convention

- Store review PDFs under `reviews/pdfs/`.
- Store review reports under `reviews/reports/`.
- Prefer report filenames in the form `FirstAuthorYear_ShortTitle.review.md`.
- When the venue is known, include it near the top of the review.

## Respond To Common Requests

For "review this paper":
Write a full bilingual review with strengths, weaknesses, questions, and overall judgment.

For "help me draft review comments":
Focus on concise venue-ready comments in both Chinese and English.

For "what are the likely rejection reasons":
Prioritize the highest-risk issues and explain why they threaten acceptance.

For "help me prepare for rebuttal":
List the most decision-relevant questions and what evidence would resolve them.
