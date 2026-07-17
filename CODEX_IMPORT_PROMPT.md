# Codex Import Prompt

Use repository `mercuria-tech/ali-rest`.

Goal: import the complete contents of the provided `ali-rest-repository-v1.0.zip` without deleting or overwriting unrelated existing work.

Required workflow:
1. Inspect repository, default branch, and working tree.
2. Create branch `agent/consolidate-project-docs`.
3. Extract the ZIP into a temporary folder.
4. Compare against existing repository files.
5. Preserve all existing files unless an exact path is clearly the same project document and the imported version is more complete.
6. Never use force push.
7. Stage only project documentation.
8. Commit with message `docs: consolidate Andisheh hospitality project repository`.
9. Push branch.
10. Open a draft pull request to `main`.
11. In the PR body list added, updated, preserved, and unresolved items.
12. Do not merge automatically.
