# Agent workflow

## macOS first launch

For a new cask, check whether the upstream macOS release is notarized. Test
the first launch after a fresh Homebrew install with no saved Gatekeeper
exception, and document any approval macOS requires.

Preserve existing `postflight_steps` when updating a cask. Several casks in
this tap use `/usr/bin/xattr -dr com.apple.quarantine` after installation.
Scope the step to the exact installed bundle at `{{appdir}}/<App Name>.app`.
When adding or changing the step, verify it with a fresh Homebrew install.

## Cask update workflow

This repository's update actions resolve upstream app releases, refresh the target cask and HTML catalog snapshot, validate the Ruby syntax, push an update branch, and open a pull request automatically.

The workflows run daily via schedule, and can also be triggered manually via `workflow_dispatch`.

Agent workflow (for manual intervention or debugging):

1. Run the GitHub Actions workflow:

   ```sh
   gh workflow run update-github-stars-manager-cask.yml --repo wangre666/homebrew-tap
   gh workflow run update-shandianshuo-cask.yml --repo wangre666/homebrew-tap
   gh workflow run update-tiez-clipboard-cask.yml --repo wangre666/homebrew-tap
   ```

2. Check the workflow run result and logs:

   ```sh
   gh run view <run-id> --repo wangre666/homebrew-tap --json status,conclusion,url
   gh run view <run-id> --repo wangre666/homebrew-tap --log
   ```

3. If the workflow succeeded, a pull request will have been created automatically. Review and merge it:

   ```sh
   gh pr list --repo wangre666/homebrew-tap
   gh pr merge <pr-number> --repo wangre666/homebrew-tap --merge
   ```
