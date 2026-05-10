# ResearchVault

ResearchVault is a lightweight workspace for paper reading, structured note-taking, and reviewer-style analysis.

## What This Workspace Contains

- `.agents/skills/paper-reading/`: the main reusable skill for reading and analyzing papers
- `.agents/skills/paper-review/`: the main reusable skill for drafting bilingual paper reviews
- `assets/`: shared output templates
- `references/`: review rubrics and domain-specific checklists
- `literatures/pdfs/`: source paper files
- `literatures/notes/`: generated reading notes
- `reviews/pdfs/`: review manuscripts
- `reviews/reports/`: generated review reports
- `AGENTS.md`: agent-oriented workspace guide

## Recommended Workflow

1. Put the paper PDF in `literatures/pdfs/`.
2. Run `scripts/scan-literatures.ps1` to find only new or changed PDFs.
3. Use the `paper-reading` skill to analyze the pending papers.
4. Generate a structured note with the template in `assets/paper-note-template.md`.
5. Save the final note in `literatures/notes/`.

For conference reviewing:

1. Put the submission PDF in `reviews/pdfs/`.
2. Use the `paper-review` skill to assess the paper.
3. Draft bilingual review comments with the template in `assets/paper-review-template.md`.
4. Save the final review in `reviews/reports/`.

## Naming Convention

Use stable, searchable filenames so papers and notes stay paired over time.

### Paper PDFs

Prefer:

- `FirstAuthorYear_ShortTitle.pdf`

Example:

- `Mnih2015_HumanLevelControl.pdf`

### Reading Notes

Prefer:

- `FirstAuthorYear_ShortTitle.notes.md`

Example:

- `Mnih2015_HumanLevelControl.notes.md`

If the first author or year is unclear, use a concise title-based name and keep the note filename aligned with the PDF filename.

### Review Reports

Prefer:

- `FirstAuthorYear_ShortTitle.review.md`

Example:

- `Mnih2015_HumanLevelControl.review.md`

## Writing Standard

- Separate what the paper reports from your own judgment.
- Preserve datasets, metrics, and result numbers when they matter.
- Be skeptical about claims of novelty, efficiency, biological plausibility, or generalization.
- Record both strengths and unresolved weaknesses.
- Keep Chinese and English review comments aligned in substance.

## Incremental Reading

This workspace supports incremental reading so you do not need to reread every PDF each time.

- `literatures/index.json` stores the last scan result for each PDF.
- `scripts/scan-literatures.ps1` compares current PDFs against the index.
- The script flags only papers that are new, updated, missing notes, or have stale notes.

Run:

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\scan-literatures.ps1
```

To list the newest pending papers only:

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\get-latest-pending.ps1
```

Typical statuses:

- `new_pdf`: the PDF was never indexed before
- `updated_pdf`: the PDF content changed since the last scan
- `missing_note`: no matching `.notes.md` file exists yet
- `stale_note`: the note is older than the PDF

In this workspace, "latest papers" means the most recently modified PDFs whose status is not `up_to_date`.

## Current Scope

This workspace is optimized for:

- AI and machine learning papers
- Brain-inspired computing
- Neuromorphic navigation
- Computational neuroscience

The structure is general enough to support other technical domains as well.

## Review Scope

This workspace also supports:

- top-conference style reviewing
- bilingual review drafting in Chinese and English
- rebuttal-facing question generation
