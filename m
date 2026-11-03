From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [Backport release-26.05] docker-compose: {5.4.0 -> 5.6.1,move to by-name,cleanup}
Date: Tue, 03 Nov 2026 01:16:30 +0000
Message-ID: <582230.c6592804657@nixpkgs.nixlore.dev>
In-Reply-To: <582230@nixpkgs.nixlore.dev>
References: <582230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582230#issuecomment-6592804657
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b97195b`](https://github.com/Defelo/nixpkgs-review-gha/commit/b97195bc0662f940a3114d15a5f177bbe093cc0e))

Command: `nixpkgs-review pr 582230`
Commit: [`278bb07ff7e6dde49791247cbaf7f40da5146f9c`](https://github.com/NixOS/nixpkgs/commit/278bb07ff7e6dde49791247cbaf7f40da5146f9c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/278bb07ff7e6dde49791247cbaf7f40da5146f9c..pull/582230/head))
Merge: [`a5c0a063d2f6cc024b583beabdbf3acb6428cc3a`](https://github.com/NixOS/nixpkgs/commit/a5c0a063d2f6cc024b583beabdbf3acb6428cc3a)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/41551989155/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 23 packages built:

- arion
- charliecloud
- copacetic
- airlift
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
- clickable
- python314Packages.jupyter-repo2docker
- python314Packages.langgraph-cli
- langgraph-cli (python313Packages.langgraph-cli)
- wrkflw
- winboat

---
### `aarch64-linux`

  :white_check_mark: 22 packages built:

- arion
- charliecloud
- copacetic
- airlift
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
- clickable
- python313Packages.jupyter-repo2docker
- python314Packages.jupyter-repo2docker
- langgraph-cli (python313Packages.langgraph-cli)
- wrkflw
- python314Packages.langgraph-cli

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- clickable
- devcontainer

  :white_check_mark: 16 packages built:

- airlift
- arion
- copacetic
- docker (docker-client, docker_29)
- docker-compose
- docker-gc
- docker-language-server
- docker-sbom
- docker-vackup
- docker_25
- fn-cli
- langgraph-cli (python313Packages.langgraph-cli)
- python313Packages.jupyter-repo2docker
- python314Packages.jupyter-repo2docker
- python314Packages.langgraph-cli
- wrkflw

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- clickable

  :white_check_mark: 17 packages built:

- airlift
- arion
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
- langgraph-cli (python313Packages.langgraph-cli)
- python313Packages.jupyter-repo2docker
- python314Packages.jupyter-repo2docker
- python314Packages.langgraph-cli
- wrkflw
