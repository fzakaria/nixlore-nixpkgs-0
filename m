From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-frontmatter: 1.1.0 -> 1.3.0
Date: Sun, 30 Aug 2026 12:59:41 +0000
Message-ID: <544649.c5468831137@nixpkgs.nixlore.dev>
In-Reply-To: <544649@nixpkgs.nixlore.dev>
References: <544649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544649#issuecomment-5468831137
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`85fc054`](https://github.com/Defelo/nixpkgs-review-gha/commit/85fc0549658e31285fa30c00900130eb054e9e58))

Command: `nixpkgs-review pr 544649`
Commit: [`4ccbcdb28013a13a33410f25111663dcec1bc33b`](https://github.com/NixOS/nixpkgs/commit/4ccbcdb28013a13a33410f25111663dcec1bc33b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4ccbcdb28013a13a33410f25111663dcec1bc33b..pull/544649/head))
Merge: [`b49e2216f1c036c452ad027495707f3c5a989ff8`](https://github.com/NixOS/nixpkgs/commit/b49e2216f1c036c452ad027495707f3c5a989ff8)

Triggered by @HHR2020 (76608828)
Logs: https://github.com/HHR2020/nixpkgs-review-gha/actions/runs/33307089722/attempts/1

---
### `x86_64-linux`
:x: 18 packages failed to build:

- apm-cli
- lixPackageSets.lix_2_94.colmena
- lixPackageSets.lix_2_94.lix
- lixPackageSets.lix_2_94.nil
- lixPackageSets.lix_2_94.nix-direnv
- lixPackageSets.lix_2_94.nix-du
- lixPackageSets.lix_2_94.nix-eval-jobs
- lixPackageSets.lix_2_94.nix-fast-build
- lixPackageSets.lix_2_94.nix-init
- lixPackageSets.lix_2_94.nix-serve-ng
- lixPackageSets.lix_2_94.nix-update
- lixPackageSets.lix_2_94.nixos-anywhere
- lixPackageSets.lix_2_94.nixos-rebuild-ng
- lixPackageSets.lix_2_94.nixpkgs-review
- lixPackageSets.lix_2_94.nixpkgs-reviewFull
- lixPackageSets.lix_2_94.nurl
- python313Packages.mkdocs-embed-file-plugin
- python314Packages.mkdocs-embed-file-plugin
:white_check_mark: 43 packages built:

- archivy
- haskellPackages.nix-serve-ng
- lasuite-meet
- lix (lixPackageSets.latest.lix, lixPackageSets.lix_2_95.lix, lixPackageSets.stable.lix)
- lixPackageSets.git.colmena
- lixPackageSets.git.lix
- lixPackageSets.git.nil
- lixPackageSets.git.nix-direnv
- lixPackageSets.git.nix-du
- lixPackageSets.git.nix-eval-jobs
- lixPackageSets.git.nix-fast-build
- lixPackageSets.git.nix-init
- lixPackageSets.git.nix-serve-ng
- lixPackageSets.git.nix-update
- lixPackageSets.git.nixos-anywhere
- lixPackageSets.git.nixos-rebuild-ng
- lixPackageSets.git.nixpkgs-review
- lixPackageSets.git.nixpkgs-reviewFull
- lixPackageSets.git.nurl
- lixPackageSets.latest.colmena (lixPackageSets.lix_2_95.colmena, lixPackageSets.stable.colmena)
- lixPackageSets.latest.nil (lixPackageSets.lix_2_95.nil, lixPackageSets.stable.nil)
- lixPackageSets.latest.nix-direnv (lixPackageSets.lix_2_95.nix-direnv, lixPackageSets.stable.nix-direnv)
- lixPackageSets.latest.nix-du (lixPackageSets.lix_2_95.nix-du, lixPackageSets.stable.nix-du)
- lixPackageSets.latest.nix-eval-jobs (lixPackageSets.lix_2_95.nix-eval-jobs, lixPackageSets.stable.nix-eval-jobs)
- lixPackageSets.latest.nix-fast-build (lixPackageSets.lix_2_95.nix-fast-build, lixPackageSets.stable.nix-fast-build)
- lixPackageSets.latest.nix-init (lixPackageSets.lix_2_95.nix-init, lixPackageSets.stable.nix-init)
- lixPackageSets.latest.nix-serve-ng (lixPackageSets.lix_2_95.nix-serve-ng, lixPackageSets.stable.nix-serve-ng)
- lixPackageSets.latest.nix-update (lixPackageSets.lix_2_95.nix-update, lixPackageSets.stable.nix-update)
- lixPackageSets.latest.nixos-anywhere (lixPackageSets.lix_2_95.nixos-anywhere, lixPackageSets.stable.nixos-anywhere)
- lixPackageSets.latest.nixos-rebuild-ng (lixPackageSets.lix_2_95.nixos-rebuild-ng, lixPackageSets.stable.nixos-rebuild-ng)
- lixPackageSets.latest.nixpkgs-review (lixPackageSets.lix_2_95.nixpkgs-review, lixPackageSets.stable.nixpkgs-review)
- lixPackageSets.latest.nixpkgs-reviewFull (lixPackageSets.lix_2_95.nixpkgs-reviewFull, lixPackageSets.stable.nixpkgs-reviewFull)
- lixPackageSets.latest.nurl (lixPackageSets.lix_2_95.nurl, lixPackageSets.stable.nurl)
- lixStatic
- markdown-anki-decks
- md2pdf
- nix-serve-ng
- python313Packages.compliance-trestle
- python313Packages.md2pdf
- python313Packages.python-frontmatter
- python314Packages.compliance-trestle
- python314Packages.md2pdf
- python314Packages.python-frontmatter

---
### `aarch64-linux`
:x: 22 packages failed to build:

- apm-cli
- haskellPackages.nix-serve-ng
- lixPackageSets.git.nix-serve-ng
- lixPackageSets.latest.nix-serve-ng (lixPackageSets.lix_2_95.nix-serve-ng, lixPackageSets.stable.nix-serve-ng)
- lixPackageSets.lix_2_94.colmena
- lixPackageSets.lix_2_94.lix
- lixPackageSets.lix_2_94.nil
- lixPackageSets.lix_2_94.nix-direnv
- lixPackageSets.lix_2_94.nix-du
- lixPackageSets.lix_2_94.nix-eval-jobs
- lixPackageSets.lix_2_94.nix-fast-build
- lixPackageSets.lix_2_94.nix-init
- lixPackageSets.lix_2_94.nix-serve-ng
- lixPackageSets.lix_2_94.nix-update
- lixPackageSets.lix_2_94.nixos-anywhere
- lixPackageSets.lix_2_94.nixos-rebuild-ng
- lixPackageSets.lix_2_94.nixpkgs-review
- lixPackageSets.lix_2_94.nixpkgs-reviewFull
- lixPackageSets.lix_2_94.nurl
- nix-serve-ng
- python313Packages.mkdocs-embed-file-plugin
- python314Packages.mkdocs-embed-file-plugin
:white_check_mark: 39 packages built:

- archivy
- lasuite-meet
- lix (lixPackageSets.latest.lix, lixPackageSets.lix_2_95.lix, lixPackageSets.stable.lix)
- lixPackageSets.git.colmena
- lixPackageSets.git.lix
- lixPackageSets.git.nil
- lixPackageSets.git.nix-direnv
- lixPackageSets.git.nix-du
- lixPackageSets.git.nix-eval-jobs
- lixPackageSets.git.nix-fast-build
- lixPackageSets.git.nix-init
- lixPackageSets.git.nix-update
- lixPackageSets.git.nixos-anywhere
- lixPackageSets.git.nixos-rebuild-ng
- lixPackageSets.git.nixpkgs-review
- lixPackageSets.git.nixpkgs-reviewFull
- lixPackageSets.git.nurl
- lixPackageSets.latest.colmena (lixPackageSets.lix_2_95.colmena, lixPackageSets.stable.colmena)
- lixPackageSets.latest.nil (lixPackageSets.lix_2_95.nil, lixPackageSets.stable.nil)
- lixPackageSets.latest.nix-direnv (lixPackageSets.lix_2_95.nix-direnv, lixPackageSets.stable.nix-direnv)
- lixPackageSets.latest.nix-du (lixPackageSets.lix_2_95.nix-du, lixPackageSets.stable.nix-du)
- lixPackageSets.latest.nix-eval-jobs (lixPackageSets.lix_2_95.nix-eval-jobs, lixPackageSets.stable.nix-eval-jobs)
- lixPackageSets.latest.nix-fast-build (lixPackageSets.lix_2_95.nix-fast-build, lixPackageSets.stable.nix-fast-build)
- lixPackageSets.latest.nix-init (lixPackageSets.lix_2_95.nix-init, lixPackageSets.stable.nix-init)
- lixPackageSets.latest.nix-update (lixPackageSets.lix_2_95.nix-update, lixPackageSets.stable.nix-update)
- lixPackageSets.latest.nixos-anywhere (lixPackageSets.lix_2_95.nixos-anywhere, lixPackageSets.stable.nixos-anywhere)
- lixPackageSets.latest.nixos-rebuild-ng (lixPackageSets.lix_2_95.nixos-rebuild-ng, lixPackageSets.stable.nixos-rebuild-ng)
- lixPackageSets.latest.nixpkgs-review (lixPackageSets.lix_2_95.nixpkgs-review, lixPackageSets.stable.nixpkgs-review)
- lixPackageSets.latest.nixpkgs-reviewFull (lixPackageSets.lix_2_95.nixpkgs-reviewFull, lixPackageSets.stable.nixpkgs-reviewFull)
- lixPackageSets.latest.nurl (lixPackageSets.lix_2_95.nurl, lixPackageSets.stable.nurl)
- lixStatic
- markdown-anki-decks
- md2pdf
- python313Packages.compliance-trestle
- python313Packages.md2pdf
- python313Packages.python-frontmatter
- python314Packages.compliance-trestle
- python314Packages.md2pdf
- python314Packages.python-frontmatter

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 23 packages failed to build:

- apm-cli
- nix-serve-ng (haskellPackages.nix-serve-ng)
- lixPackageSets.git.colmena
- lixPackageSets.git.lix
- lixPackageSets.git.nil
- lixPackageSets.git.nix-direnv
- lixPackageSets.git.nix-du
- lixPackageSets.git.nix-eval-jobs
- lixPackageSets.git.nix-fast-build
- lixPackageSets.git.nix-init
- lixPackageSets.git.nix-serve-ng
- lixPackageSets.git.nix-update
- lixPackageSets.git.nixos-anywhere
- lixPackageSets.git.nixos-rebuild-ng
- lixPackageSets.git.nixpkgs-review
- lixPackageSets.git.nixpkgs-reviewFull
- lixPackageSets.git.nurl
- lixPackageSets.latest.nix-serve-ng (lixPackageSets.lix_2_95.nix-serve-ng, lixPackageSets.stable.nix-serve-ng)
- lixPackageSets.latest.nixos-rebuild-ng (lixPackageSets.lix_2_95.nixos-rebuild-ng, lixPackageSets.stable.nixos-rebuild-ng)
- lixPackageSets.lix_2_94.nix-serve-ng
- lixStatic
- python313Packages.mkdocs-embed-file-plugin
- python314Packages.mkdocs-embed-file-plugin
:white_check_mark: 36 packages built:

- archivy
- lix (lixPackageSets.latest.lix, lixPackageSets.lix_2_95.lix, lixPackageSets.stable.lix)
- lixPackageSets.latest.colmena (lixPackageSets.lix_2_95.colmena, lixPackageSets.stable.colmena)
- lixPackageSets.latest.nil (lixPackageSets.lix_2_95.nil, lixPackageSets.stable.nil)
- lixPackageSets.latest.nix-direnv (lixPackageSets.lix_2_95.nix-direnv, lixPackageSets.stable.nix-direnv)
- lixPackageSets.latest.nix-du (lixPackageSets.lix_2_95.nix-du, lixPackageSets.stable.nix-du)
- lixPackageSets.latest.nix-eval-jobs (lixPackageSets.lix_2_95.nix-eval-jobs, lixPackageSets.stable.nix-eval-jobs)
- lixPackageSets.latest.nix-fast-build (lixPackageSets.lix_2_95.nix-fast-build, lixPackageSets.stable.nix-fast-build)
- lixPackageSets.latest.nix-init (lixPackageSets.lix_2_95.nix-init, lixPackageSets.stable.nix-init)
- lixPackageSets.latest.nix-update (lixPackageSets.lix_2_95.nix-update, lixPackageSets.stable.nix-update)
- lixPackageSets.latest.nixos-anywhere (lixPackageSets.lix_2_95.nixos-anywhere, lixPackageSets.stable.nixos-anywhere)
- lixPackageSets.latest.nixpkgs-review (lixPackageSets.lix_2_95.nixpkgs-review, lixPackageSets.stable.nixpkgs-review)
- lixPackageSets.latest.nixpkgs-reviewFull (lixPackageSets.lix_2_95.nixpkgs-reviewFull, lixPackageSets.stable.nixpkgs-reviewFull)
- lixPackageSets.latest.nurl (lixPackageSets.lix_2_95.nurl, lixPackageSets.stable.nurl)
- lixPackageSets.lix_2_94.colmena
- lixPackageSets.lix_2_94.lix
- lixPackageSets.lix_2_94.nil
- lixPackageSets.lix_2_94.nix-direnv
- lixPackageSets.lix_2_94.nix-du
- lixPackageSets.lix_2_94.nix-eval-jobs
- lixPackageSets.lix_2_94.nix-fast-build
- lixPackageSets.lix_2_94.nix-init
- lixPackageSets.lix_2_94.nix-update
- lixPackageSets.lix_2_94.nixos-anywhere
- lixPackageSets.lix_2_94.nixos-rebuild-ng
- lixPackageSets.lix_2_94.nixpkgs-review
- lixPackageSets.lix_2_94.nixpkgs-reviewFull
- lixPackageSets.lix_2_94.nurl
- markdown-anki-decks
- md2pdf
- python313Packages.compliance-trestle
- python313Packages.md2pdf
- python313Packages.python-frontmatter
- python314Packages.compliance-trestle
- python314Packages.md2pdf
- python314Packages.python-frontmatter
