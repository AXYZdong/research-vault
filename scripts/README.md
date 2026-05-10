# Scripts

## `scan-literatures.ps1`

Scans `literatures/pdfs/` and updates `literatures/index.json` without rereading every paper.

### What It Detects

- new PDFs that have never been indexed
- updated PDFs whose file content changed
- PDFs that do not yet have a matching note
- PDFs whose note is older than the PDF

### Usage

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\scan-literatures.ps1
```

### Output

The script updates `literatures/index.json` and prints only the PDFs that still need attention.
