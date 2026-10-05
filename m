From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docker-compose: 5.5.1 -> 5.6.0, disable compose-relay build
Date: Mon, 05 Oct 2026 14:05:45 +0000
Message-ID: <570501.c5996108375@nixpkgs.nixlore.dev>
In-Reply-To: <570501@nixpkgs.nixlore.dev>
References: <570501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570501#issuecomment-5996108375
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`05a4e6e`](https://github.com/Defelo/nixpkgs-review-gha/commit/05a4e6e907ce02de573db6baa593b7f95a0a7deb))

Command: `nixpkgs-review pr 570501`
Commit: [`55424e3a1d4a485cd7e3245d43478a71450ee4f2`](https://github.com/NixOS/nixpkgs/commit/55424e3a1d4a485cd7e3245d43478a71450ee4f2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/55424e3a1d4a485cd7e3245d43478a71450ee4f2..pull/570501/head))
Merge: [`0053cd3e1dd0a63c47278ffe6d444bbd406fccf9`](https://github.com/NixOS/nixpkgs/commit/0053cd3e1dd0a63c47278ffe6d444bbd406fccf9)

Triggered by @airone01 (21955960)
Logs: https://github.com/airone01/nixpkgs-review-gha/actions/runs/37317784754/attempts/1

---
### `x86_64-linux`
:white_check_mark: 25 packages built:

- arion
- airlift
- charliecloud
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
- clickable
- pipework
- python313Packages.jupyter-repo2docker
- colima
- python314Packages.jupyter-repo2docker
- python314Packages.langgraph-cli
- langgraph-cli
- wrkflw
- python313Packages.langgraph-cli
- winboat

---
### `aarch64-linux`
:x: 1 package failed to build:

- pipework
:white_check_mark: 23 packages built:

- arion
- airlift
- charliecloud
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
- clickable
- python313Packages.jupyter-repo2docker
- colima
- python314Packages.jupyter-repo2docker
- python313Packages.langgraph-cli
- wrkflw
- langgraph-cli
- python314Packages.langgraph-cli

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
