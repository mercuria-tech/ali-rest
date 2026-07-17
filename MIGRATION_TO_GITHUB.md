---
Document ID: DOC-GOV-012
Title: Migration to GitHub
Version: 1.0
Status: Active
Owner: Project Company
Author: Project Advisory Workstream
Reviewer: TBD
Approver: TBD
Created: 2026-07-18
Last Updated: 2026-07-18
Dependencies: None
Related Documents: See MASTER_INDEX.md
Related Decisions: None
Related Risks: None
Related Assumptions: None
Confidentiality: Internal / Investor-Ready When Approved
---

# Migration to GitHub

Target repository: `mercuria-tech/ali-rest`
Default branch: `main`

## Current connector limitation
The connected GitHub app can read repository metadata but returns:
`403 Resource not accessible by integration`
for repository content writes.

## Safe migration
1. Keep this ZIP as immutable backup.
2. Open the repository in a Codex environment with write access, or clone locally.
3. Copy all repository files into the checkout.
4. Review `git status`.
5. Commit:
   `docs: consolidate Andisheh hospitality project repository`
6. Push to a non-destructive branch such as:
   `agent/consolidate-project-docs`
7. Open a draft pull request to `main`.
8. Review before merge.

Never force-push or delete unknown files.
