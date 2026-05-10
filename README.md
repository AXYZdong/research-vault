# ResearchVault

ResearchVault is a lightweight workspace for two recurring research tasks:

- reading papers and turning them into structured notes
- reviewing papers and drafting bilingual review comments

It is designed for an agent-assisted workflow, but the folder structure is simple enough to use manually as well.

## What It Supports

- Incremental paper reading
  Only newly added or changed PDFs in `literatures/pdfs/` need attention.
- Structured note writing
  Reading notes are organized with reusable templates, rubrics, and domain checklists.
- Bilingual paper review drafting
  Review manuscripts and review reports are separated from daily literature reading.
- Reusable agent skills
  The workspace includes dedicated skills for `paper-reading` and `paper-review`.

## Repository Structure

```text
ResearchVault/
├─ .agents/skills/
│  ├─ paper-reading/
│  └─ paper-review/
├─ assets/
├─ references/
├─ literatures/
│  ├─ pdfs/
│  ├─ notes/
│  └─ index.json
├─ reviews/
│  ├─ pdfs/
│  └─ reports/
├─ scripts/
├─ AGENTS.md
└─ README.md
```

## Quick Start

### Read papers

1. Put PDFs into `literatures/pdfs/`.
2. Run:

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\scan-literatures.ps1
```

3. To list only the newest pending papers, run:

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\get-latest-pending.ps1
```

4. Use the `paper-reading` workflow to analyze pending papers.
5. Save notes in `literatures/notes/`.

### Review papers

1. Put review manuscripts into `reviews/pdfs/`.
2. Use the `paper-review` workflow to assess the submission.
3. Draft bilingual review comments with `assets/paper-review-template.md`.
4. Save final reports in `reviews/reports/`.

## Naming Convention

Use stable, searchable filenames so papers and outputs stay paired over time.

- Paper PDFs: `FirstAuthorYear_ShortTitle.pdf`
- Reading notes: `FirstAuthorYear_ShortTitle.notes.md`
- Review reports: `FirstAuthorYear_ShortTitle.review.md`

If the first author or year is unclear, use a concise title-based name and keep related files aligned by stem.

## Incremental Reading

This workspace supports incremental reading so you do not need to reread every PDF each time.

- `literatures/index.json` stores the latest scan result for each PDF.
- `scripts/scan-literatures.ps1` compares current PDFs against the index.
- Only papers marked as new, updated, missing notes, or stale notes need attention.

Typical statuses:

- `new_pdf`
- `updated_pdf`
- `missing_note`
- `stale_note`

In this workspace, "latest papers" means the most recently modified PDFs whose status is not `up_to_date`.

## Writing Standard

- Separate what the paper reports from your own judgment.
- Preserve datasets, metrics, and result numbers when they matter.
- Be skeptical about claims of novelty, efficiency, biological plausibility, or generalization.
- Record both strengths and unresolved weaknesses.
- Keep Chinese and English review comments aligned in substance.

## Scope

This workspace is especially suitable for:

- AI and machine learning papers
- brain-inspired computing
- neuromorphic navigation
- computational neuroscience

It can also be adapted for other technical research domains.

## License

This project is licensed under the Apache-2.0 License. See [LICENSE](./LICENSE).
