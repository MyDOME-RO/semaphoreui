# Contributing

1. Open a GitHub issue describing the problem or change.
2. Create a branch from current `main`, for example `issue-42-short-description`.
3. Make a focused change and update relevant documentation. Do not commit
   credentials or push directly to `main`.
4. Open a pull request referencing the issue with `Closes #42` and describe
   the changes and validation.
5. Wait for the **Build and smoke test** check, review the result and merge
   the pull request. Approval is encouraged but not required.

Renovate dependency updates are tracked in its Dependency Dashboard issue;
its pull requests are the exception to opening a separate issue for every
change. Review and merge those PRs only after the required check passes.
Do not enable automerge for the upstream Semaphore image.

## Releases

The Dockerfile's `SEMAPHORE_VERSION` selects the upstream image. Renovate
proposes updates weekly on Monday between 00:00 and 06:59 UTC when its GitHub
App runs. A merged change to `main` builds and publishes the matching version,
`latest`, and version-prefixed commit SHA tags for amd64 and arm64. The
scheduled Monday 04:00 UTC build refreshes the current version; it does not
merge version updates. Failed builds do not publish.

To roll back an upstream version, open a new issue and PR to restore the
desired `SEMAPHORE_VERSION`; merging rebuilds and republishes that version.
Review the image's mutable `latest` tag and downstream deployments as part of
the rollback.
