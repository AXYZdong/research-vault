# Agents Guide

This workspace is organized around reusable agent skills for paper reading and conference review.

## Main Skills

- `.agents/skills/paper-reading/SKILL.md`: the primary skill for reading papers and producing structured notes
- `.agents/skills/paper-review/SKILL.md`: the primary skill for producing bilingual paper reviews

## Supporting Folders

- `assets/`: reusable output templates
- `references/`: review rubrics and domain-specific checklists
- `literatures/pdfs/`: source paper files
- `literatures/notes/`: generated reading notes
- `reviews/pdfs/`: review manuscripts
- `reviews/reports/`: generated review reports

## Conventions

- Keep each skill in its own subdirectory under `.agents/skills/`.
- Put the skill definition in a `SKILL.md` file.
- Prefer skill names that match their folder names.
- When a skill references shared material, use repository-relative paths that remain valid after moving the skill.
- Reuse shared templates from `assets/` and evaluation criteria from `references/`.

## Recommended Usage

- Put the paper PDF in `literatures/pdfs/`.
- Run `scripts/scan-literatures.ps1` to identify only pending PDFs.
- Invoke the `paper-reading` skill to analyze the paper.
- Save the structured output in `literatures/notes/`.
- Put review submissions in `reviews/pdfs/`.
- Invoke the `paper-review` skill to draft bilingual review comments.
- Save review outputs in `reviews/reports/`.

## Incremental Scan State

- `literatures/index.json` tracks scanned PDFs and their latest status.
- Treat `new_pdf`, `updated_pdf`, `missing_note`, and `stale_note` as pending work.
- Skip PDFs marked `up_to_date`.
- Interpret "latest papers" as the most recently modified PDFs among pending work.
- If the user asks to read the latest papers, first run `scripts/get-latest-pending.ps1`, then read the newest pending PDFs and save notes in `literatures/notes/`.

## Naming Convention

- Prefer paper filenames in the form `FirstAuthorYear_ShortTitle.pdf`.
- Prefer note filenames in the form `FirstAuthorYear_ShortTitle.notes.md`.
- Prefer review filenames in the form `FirstAuthorYear_ShortTitle.review.md`.
- Keep the PDF stem and note stem aligned so papers and notes can be matched quickly.
