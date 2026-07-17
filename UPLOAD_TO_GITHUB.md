# Safe GitHub Upload

Target: `mercuria-tech/ali-rest`

## Preferred result

- Branch: `agent/consolidate-project-docs`
- Base: `main`
- Commit: `docs: consolidate Andisheh hospitality project repository`
- Pull request: Draft
- Automatic merge: Disabled

## Safety behaviour

`bootstrap_repo.sh`:

- clones the current repository first;
- pulls the latest default branch using fast-forward only;
- creates a separate branch;
- does not delete existing files;
- does not overwrite different existing files;
- stores conflicting imported versions with `.imported`;
- never force-pushes;
- commits only after showing the resulting status.

## Run

From a computer with Git installed:

```bash
chmod +x bootstrap_repo.sh
./bootstrap_repo.sh
```

For another repository or branch:

```bash
./bootstrap_repo.sh https://github.com/mercuria-tech/ali-rest.git agent/consolidate-project-docs
```

Authentication is handled by the user's local GitHub login, credential manager, SSH key, or GitHub CLI. Do not place tokens inside this repository.
