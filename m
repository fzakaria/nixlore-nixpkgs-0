From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] containerd: 2.3.0 -> 2.3.1
Date: Fri, 24 Jul 2026 21:46:35 +0000
Message-ID: <545044.r4776975678@nixpkgs.nixlore.dev>
In-Reply-To: <545044@nixpkgs.nixlore.dev>
References: <545044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545044#pullrequestreview-4776975678
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

All tests are green, let's merge!

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 545044 --additional-package containerd.tests`
Commit: `9f9a32e5eb57d2a602c813eb7b0083940c06f960`

---
### `x86_64-linux`

  :white_check_mark: 27 packages built:

- airlift
- charliecloud
- clickable
- containerd
- containerd.tests.cross
- containerd.tests.dns-multi-node
- containerd.tests.dns-single-node
- containerd.tests.docker
- containerd.tests.kubectl
- containerd.tests.rbac-multi-node
- containerd.tests.rbac-single-node
- copacetic
- devcontainer
- docker (docker_29)
- docker-gc
- docker-language-server
- docker-sbom
- docker-vackup
- docker_25
- flintlock
- fn-cli
- gefyra
- nomad-driver-containerd
- pipework
- python313Packages.jupyter-repo2docker
- python314Packages.jupyter-repo2docker
- wrkflw

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
