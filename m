From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-compose: 5.3.1 -> 5.4.0
Date: Mon, 03 Aug 2026 17:16:47 +0000
Message-ID: <548861.c5169517585@nixpkgs.nixlore.dev>
In-Reply-To: <548861@nixpkgs.nixlore.dev>
References: <548861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548861#issuecomment-5169517585
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d38b08f`](https://github.com/Defelo/nixpkgs-review-gha/commit/d38b08f110875ab5d71a2c3f9f316e7c28d16c40))

Command: `nixpkgs-review pr 548861`
Commit: [`61f05b6188d609e6a2f56675713aef1a7d52c391`](https://github.com/NixOS/nixpkgs/commit/61f05b6188d609e6a2f56675713aef1a7d52c391) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/61f05b6188d609e6a2f56675713aef1a7d52c391..pull/548861/head))
Merge: [`10452e7fe7c39dd3bb58bdb5849af3681f6cb34b`](https://github.com/NixOS/nixpkgs/commit/10452e7fe7c39dd3bb58bdb5849af3681f6cb34b)

Triggered by @airone01 (21955960)
Logs: https://github.com/airone01/nixpkgs-review-gha/actions/runs/30830650730/attempts/1

---
### `x86_64-linux`
:fast_forward: 1 package marked as broken and skipped:

- winboat
:white_check_mark: 24 packages built:

- airlift
- arion
- charliecloud
- clickable
- colima
- copacetic
- devcontainer
- docker (docker_29)
- docker-client
- docker-compose
- docker-gc
- docker-language-server
- docker-sbom
- docker-vackup
- docker_25
- fn-cli
- gefyra
- langgraph-cli
- pipework
- python313Packages.jupyter-repo2docker
- python313Packages.langgraph-cli
- python314Packages.jupyter-repo2docker
- python314Packages.langgraph-cli
- wrkflw

---
### `aarch64-linux`
:x: 1 package failed to build:

- copacetic
:white_check_mark: 23 packages built:

- airlift
- arion
- charliecloud
- clickable
- colima
- devcontainer
- docker (docker_29)
- docker-client
- docker-compose
- docker-gc
- docker-language-server
- docker-sbom
- docker-vackup
- docker_25
- fn-cli
- gefyra
- langgraph-cli
- pipework
- python313Packages.jupyter-repo2docker
- python313Packages.langgraph-cli
- python314Packages.jupyter-repo2docker
- python314Packages.langgraph-cli
- wrkflw

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 20 packages built:

- airlift
- arion
- clickable
- colima
- copacetic
- devcontainer
- docker (docker-client, docker_29)
- docker-compose
- docker-gc
- docker-language-server
- docker-sbom
- docker-vackup
- docker_25
- fn-cli
- langgraph-cli
- python313Packages.jupyter-repo2docker
- python313Packages.langgraph-cli
- python314Packages.jupyter-repo2docker
- python314Packages.langgraph-cli
- wrkflw
