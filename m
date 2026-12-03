From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: 29.9.3 -> 29.10.1
Date: Thu, 03 Dec 2026 17:09:13 +0000
Message-ID: <592116.c7386047047@nixpkgs.nixlore.dev>
In-Reply-To: <592116@nixpkgs.nixlore.dev>
References: <592116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592116#issuecomment-7386047047
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 592116 --tests`
Commit: `edbdc6761ee67e3f6cd552eec90ccf340c7be24c`

---
### `x86_64-linux`

  ⏩ 1 package marked as broken and skipped:

- charliecloud.tests.charliecloud

  ✅ 3 tests built:

- docker.tests.docker (docker_29.tests.docker)
- colima.tests.version
- tarsum.tests.dockerTools

  ✅ 19 packages built:

- charliecloud
- docker (docker_29)
- docker-client
- docker-gc
- copacetic
- docker-sbom
- docker-vackup
- docker-language-server
- airlift
- fn-cli
- gefyra
- clickable
- pipework
- python314Packages.jupyter-repo2docker
- tarsum
- devcontainer
- wrkflw
- python313Packages.jupyter-repo2docker
- colima
