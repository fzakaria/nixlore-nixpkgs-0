From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] docker: 29.9.1 -> 29.9.2
Date: Wed, 28 Oct 2026 11:27:25 +0000
Message-ID: <579735.c6467780590@nixpkgs.nixlore.dev>
In-Reply-To: <579735@nixpkgs.nixlore.dev>
References: <579735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579735#issuecomment-6467780590
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 579735 --tests`
Commit: `8961aabe35cf94e6c7b3cc229b7191f9d7e09f75`

---
### `x86_64-linux`

  ⏩ 1 package marked as broken and skipped:

- charliecloud.tests.charliecloud

  ✅ 2 tests built:

- docker.tests.docker (docker_29.tests.docker)
- tarsum.tests.dockerTools

  ✅ 18 packages built:

- docker-client
- airlift
- docker-language-server
- docker-sbom
- docker-vackup
- docker (docker_29)
- copacetic
- charliecloud
- devcontainer
- docker-gc
- fn-cli
- gefyra
- tarsum
- pipework
- wrkflw
- python313Packages.jupyter-repo2docker
- clickable
- python314Packages.jupyter-repo2docker
