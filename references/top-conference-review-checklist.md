# Top-Conference Review Checklist

Use this checklist when drafting or auditing reviews for computer science conference submissions.

## Contribution

Ask:

- What is the smallest real contribution?
- Is the contribution algorithmic, empirical, theoretical, systems, or mainly engineering?
- Would the paper remain interesting if the framing language were toned down?
- Is the claimed novelty incremental, moderate, or substantial relative to the closest work?

Flag:

- Novelty that depends on weak prior-art selection
- Claims that are mostly task adaptation or scale-up
- "First to" claims without strong evidence of importance

## Method

Ask:

- What assumptions are required for the method to work?
- Which components are essential and which appear cosmetic?
- Is the mechanism explained, or only demonstrated empirically?
- Are failure cases acknowledged?

Flag:

- Design choices without rationale
- Heavy sensitivity to tuning without robustness analysis
- Methods sections that omit practical details needed for reproduction

## Experiments

Ask:

- Are baselines strong, recent, and fairly tuned?
- Are the metrics aligned with the paper's main claims?
- Are ablations sufficient to isolate each claimed contribution?
- Are variance, seeds, or confidence intervals reported where appropriate?
- Are there hidden sources of leakage, cherry-picking, or train/test mismatch?

Flag:

- Outdated or obviously weak baselines
- Missing statistical stability information
- Large claims supported by too few datasets or settings
- Efficiency claims without time, memory, or energy evidence

## Writing And Positioning

Ask:

- Is the central claim narrow enough to evaluate?
- Does related work engage the closest competitors?
- Are limitations stated clearly?
- Could a reviewer reproduce the high-level setup from the paper?

Flag:

- Inflated generalization claims
- Related-work positioning that avoids the strongest competing line
- Conclusions that exceed the evidence

## Bilingual Review Standard

When writing Chinese and English review comments:

- Keep the factual content aligned across both languages.
- Do not make the English review softer or harsher than the Chinese review.
- Keep the English concise and venue-appropriate.
- Keep the Chinese precise and not more speculative than the English.
