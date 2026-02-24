From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.sphinx-prompt: fix build
Date: Tue, 24 Feb 2026 08:05:59 +0000
Message-ID: <493404.c3949908662@nixpkgs.nixlore.dev>
In-Reply-To: <493404@nixpkgs.nixlore.dev>
References: <493404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493404#issuecomment-3949908662
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 493404`
Commit: [`14348213153d8abf7920f6d78906da1437bfbfad`](https://github.com/NixOS/nixpkgs/commit/14348213153d8abf7920f6d78906da1437bfbfad) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/14348213153d8abf7920f6d78906da1437bfbfad..pull/493404/head))
Merge: [`337a01249152ed68cda0ab0daca81e62238d3f8c`](https://github.com/NixOS/nixpkgs/commit/337a01249152ed68cda0ab0daca81e62238d3f8c)

Logs: https://github.com/hatch01/nixpkgs-review-gha/actions/runs/22341732148

---
### `x86_64-linux`

  :x: 31 packages failed to build:

- beets
- beets-minimal
- beets-minimal.dist
- beets-minimal.doc
- beets-minimal.man
- beets.dist
- beets.doc
- beets.man
- incus
- incus-lts
- incus-lts.agent_loader
- incus-lts.doc
- incus.agent_loader
- incus.doc
- python313Packages.pallets-sphinx-themes
- python313Packages.pallets-sphinx-themes.dist
- python313Packages.sphinx-notfound-page
- python313Packages.sphinx-notfound-page.dist
- python313Packages.sphinx-notfound-page.doc
- python313Packages.sphinx-toolbox
- python313Packages.sphinx-toolbox.dist
- python314Packages.pallets-sphinx-themes
- python314Packages.pallets-sphinx-themes.dist
- python314Packages.sphinx-notfound-page
- python314Packages.sphinx-notfound-page.dist
- python314Packages.sphinx-notfound-page.doc
- python314Packages.sphinx-toolbox
- python314Packages.sphinx-toolbox.dist
- rocmPackages.rocm-docs-core
- rocmPackages.rocm-docs-core.dist
- supergee

  :white_check_mark: 4 packages built:

- python313Packages.sphinx-prompt
- python313Packages.sphinx-prompt.dist
- python314Packages.sphinx-prompt
- python314Packages.sphinx-prompt.dist

---
### `aarch64-linux`

  :x: 31 packages failed to build:

- beets
- beets-minimal
- beets-minimal.dist
- beets-minimal.doc
- beets-minimal.man
- beets.dist
- beets.doc
- beets.man
- incus
- incus-lts
- incus-lts.agent_loader
- incus-lts.doc
- incus.agent_loader
- incus.doc
- python313Packages.pallets-sphinx-themes
- python313Packages.pallets-sphinx-themes.dist
- python313Packages.sphinx-notfound-page
- python313Packages.sphinx-notfound-page.dist
- python313Packages.sphinx-notfound-page.doc
- python313Packages.sphinx-toolbox
- python313Packages.sphinx-toolbox.dist
- python314Packages.pallets-sphinx-themes
- python314Packages.pallets-sphinx-themes.dist
- python314Packages.sphinx-notfound-page
- python314Packages.sphinx-notfound-page.dist
- python314Packages.sphinx-notfound-page.doc
- python314Packages.sphinx-toolbox
- python314Packages.sphinx-toolbox.dist
- rocmPackages.rocm-docs-core
- rocmPackages.rocm-docs-core.dist
- supergee

  :white_check_mark: 4 packages built:

- python313Packages.sphinx-prompt
- python313Packages.sphinx-prompt.dist
- python314Packages.sphinx-prompt
- python314Packages.sphinx-prompt.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 22 packages failed to build:

- beets
- beets-minimal
- beets-minimal.dist
- beets-minimal.doc
- beets-minimal.man
- beets.dist
- beets.doc
- beets.man
- python313Packages.pallets-sphinx-themes
- python313Packages.pallets-sphinx-themes.dist
- python313Packages.sphinx-notfound-page
- python313Packages.sphinx-notfound-page.dist
- python313Packages.sphinx-notfound-page.doc
- python313Packages.sphinx-toolbox
- python313Packages.sphinx-toolbox.dist
- python314Packages.pallets-sphinx-themes
- python314Packages.pallets-sphinx-themes.dist
- python314Packages.sphinx-notfound-page
- python314Packages.sphinx-notfound-page.dist
- python314Packages.sphinx-notfound-page.doc
- python314Packages.sphinx-toolbox
- python314Packages.sphinx-toolbox.dist

  :white_check_mark: 4 packages built:

- python313Packages.sphinx-prompt
- python313Packages.sphinx-prompt.dist
- python314Packages.sphinx-prompt
- python314Packages.sphinx-prompt.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 22 packages failed to build:

- beets
- beets-minimal
- beets-minimal.dist
- beets-minimal.doc
- beets-minimal.man
- beets.dist
- beets.doc
- beets.man
- python313Packages.pallets-sphinx-themes
- python313Packages.pallets-sphinx-themes.dist
- python313Packages.sphinx-notfound-page
- python313Packages.sphinx-notfound-page.dist
- python313Packages.sphinx-notfound-page.doc
- python313Packages.sphinx-toolbox
- python313Packages.sphinx-toolbox.dist
- python314Packages.pallets-sphinx-themes
- python314Packages.pallets-sphinx-themes.dist
- python314Packages.sphinx-notfound-page
- python314Packages.sphinx-notfound-page.dist
- python314Packages.sphinx-notfound-page.doc
- python314Packages.sphinx-toolbox
- python314Packages.sphinx-toolbox.dist

  :white_check_mark: 4 packages built:

- python313Packages.sphinx-prompt
- python313Packages.sphinx-prompt.dist
- python314Packages.sphinx-prompt
- python314Packages.sphinx-prompt.dist
