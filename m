From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-compose: 5.7.0 -> 5.7.1
Date: Thu, 12 Nov 2026 10:38:00 +0000
Message-ID: <586904.c6821315211@nixpkgs.nixlore.dev>
In-Reply-To: <586904@nixpkgs.nixlore.dev>
References: <586904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586904#issuecomment-6821315211
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`272fbe1`](https://github.com/Defelo/nixpkgs-review-gha/commit/272fbe1ae308c5076fed59d02e08627e9e6fd39f))

Command: `nixpkgs-review pr 586904`
Commit: [`a24f5e8569ac1fcfa871d3db661ba66a99ab8618`](https://github.com/NixOS/nixpkgs/commit/a24f5e8569ac1fcfa871d3db661ba66a99ab8618) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a24f5e8569ac1fcfa871d3db661ba66a99ab8618..pull/586904/head))
Merge: [`25d7616deac7363da3399d5f08d61441d75d2148`](https://github.com/NixOS/nixpkgs/commit/25d7616deac7363da3399d5f08d61441d75d2148)

Triggered by @airone01 (21955960)
Logs: https://github.com/airone01/nixpkgs-review-gha/actions/runs/43196180615/attempts/1

---
### `x86_64-linux`
:x: 2 packages failed to build:

- copacetic
- snouty
:white_check_mark: 24 packages built:

- arion
- charliecloud
- airlift
- clickable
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
- devcontainer
- pipework
- python313Packages.jupyter-repo2docker
- colima
- python314Packages.jupyter-repo2docker
- python313Packages.langgraph-cli
- langgraph-cli
- wrkflw
- python314Packages.langgraph-cli
- winboat

---
### `aarch64-linux`
:x: 2 packages failed to build:

- docker_25
- snouty
:white_check_mark: 23 packages built:

- arion
- airlift
- charliecloud
- copacetic
- clickable
- docker (docker_29)
- docker-client
- docker-compose
- docker-gc
- docker-language-server
- docker-sbom
- docker-vackup
- fn-cli
- gefyra
- devcontainer
- pipework
- colima
- python313Packages.jupyter-repo2docker
- python314Packages.jupyter-repo2docker
- langgraph-cli
- python314Packages.langgraph-cli
- wrkflw
- python313Packages.langgraph-cli

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- snouty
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
