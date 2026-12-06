From: "flashonfire" <flashonfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: fix cross compilation
Date: Sun, 06 Dec 2026 19:35:19 +0000
Message-ID: <598417.c7463528277@nixpkgs.nixlore.dev>
In-Reply-To: <598417@nixpkgs.nixlore.dev>
References: <598417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598417#issuecomment-7463528277
X-GitHub-Login: flashonfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result for [#598417](https://github.com/NixOS/nixpkgs/pull/598417)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 598417`
Commit: [`14aa61b3facec19c86acdda9d48eaa785468088a`](https://github.com/NixOS/nixpkgs/commit/14aa61b3facec19c86acdda9d48eaa785468088a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/14aa61b3facec19c86acdda9d48eaa785468088a..pull/598417/head))
Merge: [`da207a83c926fe9876eb60cff8f14066635e20de`](https://github.com/NixOS/nixpkgs/commit/da207a83c926fe9876eb60cff8f14066635e20de)

Logs: https://github.com/flashonfire/nixpkgs-review-gha/actions/runs/47688931553/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 18 packages built:

- airlift
- charliecloud
- copacetic
- clickable
- docker (docker_29)
- docker-client
- docker-gc
- docker-language-server
- docker-sbom
- docker-vackup
- fn-cli
- gefyra
- pipework
- devcontainer
- python313Packages.jupyter-repo2docker
- wrkflw
- python314Packages.jupyter-repo2docker
- colima

---
### `aarch64-linux`

  :white_check_mark: 18 packages built:

- airlift
- charliecloud
- copacetic
- clickable
- docker (docker_29)
- docker-client
- docker-gc
- docker-language-server
- docker-sbom
- docker-vackup
- fn-cli
- gefyra
- pipework
- devcontainer
- python314Packages.jupyter-repo2docker
- wrkflw
- python313Packages.jupyter-repo2docker
- colima

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 14 packages built:

- airlift
- clickable
- colima
- copacetic
- devcontainer
- docker (docker-client, docker_29)
- docker-gc
- docker-language-server
- docker-sbom
- docker-vackup
- fn-cli
- python313Packages.jupyter-repo2docker
- python314Packages.jupyter-repo2docker
- wrkflw
