From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] docker-compose: 5.4.0 -> 5.5.0
Date: Thu, 20 Aug 2026 22:31:14 +0000
Message-ID: <553666.c5362828672@nixpkgs.nixlore.dev>
In-Reply-To: <553666@nixpkgs.nixlore.dev>
References: <553666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553666#issuecomment-5362828672
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0ab82d`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0ab82d778a1d560a28162740e63d23dad3e546c))

Command: `nixpkgs-review pr 553666`
Commit: [`7f6bb5ed1d619a7af433d06949caa330f1700f47`](https://github.com/NixOS/nixpkgs/commit/7f6bb5ed1d619a7af433d06949caa330f1700f47) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7f6bb5ed1d619a7af433d06949caa330f1700f47..pull/553666/head))
Merge: [`a89a2a6660bba1792ab8b7d01ef4d0515879a3a9`](https://github.com/NixOS/nixpkgs/commit/a89a2a6660bba1792ab8b7d01ef4d0515879a3a9)

Triggered by @airone01 (21955960)
Logs: https://github.com/airone01/nixpkgs-review-gha/actions/runs/32422789305/attempts/1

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
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- docker-language-server
:white_check_mark: 19 packages built:

- airlift
- arion
- clickable
- colima
- copacetic
- devcontainer
- docker (docker-client, docker_29)
- docker-compose
- docker-gc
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
