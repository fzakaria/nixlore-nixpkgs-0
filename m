From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Misleading tip from `nixpkgs-ci`: Package maintainers _cannot_ merge PR _without_ involving committers
Date: Thu, 24 Sep 2026 13:05:06 +0000
Message-ID: <566503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/566503
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sheeeng wants to merge this PR.

Requirements to merge this PR with `@NixOS/nixpkgs-merge-bot merge`:
- :white_check_mark: PR targets a [development branch](https://github.com/NixOS/nixpkgs/blob/-/ci/README.md#branch-classification).
- :white_check_mark: PR touches only files of packages in `pkgs/by-name/`.
- :x: PR is at least one of:
  - :white_large_square: Approved by a [committer](https://github.com/orgs/NixOS/teams/nixpkgs-committers).
  - :white_large_square: Backported via label.
  - :white_large_square: Opened by a [committer](https://github.com/orgs/NixOS/teams/nixpkgs-committers).
  - :white_large_square: Opened by [@r-ryantm](https://nix-community.github.io/nixpkgs-update/r-ryantm/).
- :white_check_mark: PR is not a draft
- :white_check_mark: PR is not blocked by a "changes requested" review from a [committer](https://github.com/orgs/NixOS/teams/nixpkgs-committers).
- :white_check_mark: sheeeng is a member of [@NixOS/nixpkgs-maintainers](https://github.com/orgs/NixOS/teams/nixpkgs-maintainers).
- :x: sheeeng is a maintainer of all touched packages on the master branch.

> [!TIP]
> Maintainers eligible to merge are:
> - bolasblack
> - vringar

:x: Pull Request could not be merged (#305350)

_Originally posted by @nixpkgs-ci[bot] in https://github.com/NixOS/nixpkgs/issues/566396#issuecomment-5813815142._

See https://github.com/NixOS/nixpkgs/pull/566396.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/566503
