# Review Rubric

Use this rubric when the user wants a reviewer-style reading, acceptance judgment, rebuttal support, or a strong paper note.

## Contribution

Ask:

- What exact problem is solved?
- What is the smallest unit of novelty?
- Is the novelty algorithmic, theoretical, empirical, biological, or engineering?
- Would the paper still be publishable if the headline framing were removed?

Flag:

- A contribution stated only as "first to"
- A contribution that is mostly recombination without analysis
- A contribution that depends on selective baseline choice

## Method

Ask:

- What assumptions are required?
- Which components are indispensable versus cosmetic?
- What inductive bias is introduced, and why should it help?
- Is the mechanism explained or only demonstrated?

Flag:

- Missing rationale for key design choices
- Heavy dependence on tuning without robustness analysis
- Claimed interpretability without falsifiable tests

## Experiments

Ask:

- Are baselines competitive and fairly tuned?
- Are the metrics aligned with the scientific claim?
- Are ablations sufficient to isolate each contribution?
- Are gains statistically meaningful or only visually impressive?
- Does the protocol risk leakage, cherry-picking, or unfair data splits?

Flag:

- Weak or outdated baselines
- Missing variance, seeds, or robustness checks
- Large claims supported by one benchmark family only
- Efficiency claims without wall-clock, memory, or energy evidence

## Writing And Positioning

Ask:

- Is the problem statement narrow and falsifiable?
- Is related work compared against the closest papers, not only weaker ones?
- Are limitations stated clearly?
- Could a careful reader reproduce the main setup?

Flag:

- Inflated claims such as "general", "biologically plausible", or "human-like" without scope conditions
- Related work that avoids the most relevant competing line
- A conclusion section that says more than the results justify

## Output Style

When producing a review-style note, end with:

1. One-sentence overall judgment
2. Two or three strongest reasons to trust the paper
3. Two or three main risks or likely rejection points
4. The single highest-value experiment or clarification to request
