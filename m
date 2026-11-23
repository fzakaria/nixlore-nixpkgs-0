From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: build manpage in man output
Date: Mon, 23 Nov 2026 12:20:19 +0000
Message-ID: <589959.c7100897657@nixpkgs.nixlore.dev>
In-Reply-To: <589959@nixpkgs.nixlore.dev>
References: <589959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589959#issuecomment-7100897657
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 589959 --tests`
Commit: `aed050c6cdcd6f6c34283fb57ace765a3d81ceb4`

---
### `aarch64-linux`

  ⏩ 1 package marked as broken and skipped:

- charliecloud.tests.charliecloud

  ❌ 1 package failed to build:

- docker_25

  ✅ 2 tests built:

- colima.tests.version
- docker.tests.docker (docker_29.tests.docker, docker_25.tests.docker)

  ✅ 18 packages built:

- airlift
- copacetic
- charliecloud
- docker (docker_29)
- docker-client
- docker-gc
- devcontainer
- docker-sbom
- docker-vackup
- clickable
- docker-language-server
- colima
- fn-cli
- gefyra
- pipework
- python314Packages.jupyter-repo2docker
- wrkflw
- python313Packages.jupyter-repo2docker
