From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] treewide: move env variable(s) into env for structuredAttrs (U-Z)
Date: Fri, 13 Feb 2026 11:47:51 +0000
Message-ID: <488526.c3896760430@nixpkgs.nixlore.dev>
In-Reply-To: <488526@nixpkgs.nixlore.dev>
References: <488526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488526#issuecomment-3896760430
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 488526`
Commit: `1f0166056a6aaeded0a91f3d0810e720ca195d1b`

---
### `x86_64-linux`

  :white_check_mark: 77 packages built:

- aks-mcp-server
- avalonia
- chart-testing
- gefyra
- gsctl
- holos
- kns
- kubecolor
- kubectl
- kubectl-convert (kubectl-convert.convert, kubectl-convert.man, kubectl.convert)
- kubectl.man
- kubernetes
- kubernetes.man
- kubernetes.pause
- kubetail
- kubie
- litmusctl
- lix (lixPackageSets.latest.lix, lixPackageSets.lix_2_94.lix, lixPackageSets.stable.lix)
- lix.debug (lixPackageSets.latest.lix.debug, lixPackageSets.lix_2_94.lix.debug, lixPackageSets.stable.lix.debug)
- lix.dev (lixPackageSets.latest.lix.dev, lixPackageSets.lix_2_94.lix.dev, lixPackageSets.stable.lix.dev)
- lix.devdoc (lixPackageSets.latest.lix.devdoc, lixPackageSets.lix_2_94.lix.devdoc, lixPackageSets.stable.lix.devdoc)
- lix.doc (lixPackageSets.latest.lix.doc, lixPackageSets.lix_2_94.lix.doc, lixPackageSets.stable.lix.doc)
- lix.man (lixPackageSets.latest.lix.man, lixPackageSets.lix_2_94.lix.man, lixPackageSets.stable.lix.man)
- lixPackageSets.git.colmena
- lixPackageSets.git.lix
- lixPackageSets.git.lix.debug
- lixPackageSets.git.lix.dev
- lixPackageSets.git.lix.devdoc
- lixPackageSets.git.lix.doc
- lixPackageSets.git.lix.man
- lixPackageSets.git.nix-direnv
- lixPackageSets.git.nix-eval-jobs
- lixPackageSets.git.nix-fast-build
- lixPackageSets.git.nix-fast-build.dist
- lixPackageSets.git.nix-init
- lixPackageSets.git.nix-update
- lixPackageSets.git.nix-update.dist
- lixPackageSets.git.nixpkgs-review
- lixPackageSets.git.nixpkgs-review.dist
- lixPackageSets.git.nixpkgs-reviewFull
- lixPackageSets.git.nixpkgs-reviewFull.dist
- lixPackageSets.latest.colmena (lixPackageSets.lix_2_94.colmena, lixPackageSets.stable.colmena)
- lixPackageSets.latest.nix-direnv (lixPackageSets.lix_2_94.nix-direnv, lixPackageSets.stable.nix-direnv)
- lixPackageSets.latest.nix-eval-jobs (lixPackageSets.lix_2_94.nix-eval-jobs, lixPackageSets.stable.nix-eval-jobs)
- lixPackageSets.latest.nix-fast-build (lixPackageSets.lix_2_94.nix-fast-build, lixPackageSets.stable.nix-fast-build)
- lixPackageSets.latest.nix-fast-build.dist (lixPackageSets.lix_2_94.nix-fast-build.dist, lixPackageSets.stable.nix-fast-build.dist)
- lixPackageSets.latest.nix-init (lixPackageSets.lix_2_94.nix-init, lixPackageSets.stable.nix-init)
- lixPackageSets.latest.nix-update (lixPackageSets.lix_2_94.nix-update, lixPackageSets.stable.nix-update)
- lixPackageSets.latest.nix-update.dist (lixPackageSets.lix_2_94.nix-update.dist, lixPackageSets.stable.nix-update.dist)
- lixPackageSets.latest.nixpkgs-review (lixPackageSets.lix_2_94.nixpkgs-review, lixPackageSets.stable.nixpkgs-review)
- lixPackageSets.latest.nixpkgs-review.dist (lixPackageSets.lix_2_94.nixpkgs-review.dist, lixPackageSets.stable.nixpkgs-review.dist)
- lixPackageSets.latest.nixpkgs-reviewFull (lixPackageSets.lix_2_94.nixpkgs-reviewFull, lixPackageSets.stable.nixpkgs-reviewFull)
- lixPackageSets.latest.nixpkgs-reviewFull.dist (lixPackageSets.lix_2_94.nixpkgs-reviewFull.dist, lixPackageSets.stable.nixpkgs-reviewFull.dist)
- lixPackageSets.lix_2_93.colmena
- lixPackageSets.lix_2_93.lix
- lixPackageSets.lix_2_93.lix.debug
- lixPackageSets.lix_2_93.lix.dev
- lixPackageSets.lix_2_93.lix.devdoc
- lixPackageSets.lix_2_93.lix.doc
- lixPackageSets.lix_2_93.lix.man
- lixPackageSets.lix_2_93.nix-direnv
- lixPackageSets.lix_2_93.nix-eval-jobs
- lixPackageSets.lix_2_93.nix-fast-build
- lixPackageSets.lix_2_93.nix-fast-build.dist
- lixPackageSets.lix_2_93.nix-init
- lixPackageSets.lix_2_93.nix-update
- lixPackageSets.lix_2_93.nix-update.dist
- lixPackageSets.lix_2_93.nixpkgs-review
- lixPackageSets.lix_2_93.nixpkgs-review.dist
- lixPackageSets.lix_2_93.nixpkgs-reviewFull
- lixPackageSets.lix_2_93.nixpkgs-reviewFull.dist
- lixStatic
- lixStatic.dev
- nuv
- tubekit
- uwsgi
- wheelwizard
