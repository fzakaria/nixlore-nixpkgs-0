From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: 29.6.0 -> 29.6.1
Date: Sun, 05 Jul 2026 16:43:52 +0000
Message-ID: <538107.r4631635868@nixpkgs.nixlore.dev>
In-Reply-To: <538107@nixpkgs.nixlore.dev>
References: <538107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538107#pullrequestreview-4631635868
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Did some functional tests, no obvious issues.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 538107 --additional-package docker.tests`
Commit: `2e1c087b6167978c8cdb4a50b1fc7dea43451e1f`

---
### `x86_64-linux`

  :white_check_mark: 19 packages built:

- airlift
- charliecloud
- clickable
- copacetic
- devcontainer
- docker (docker_29)
- docker-client
- docker-gc
- docker-language-server
- docker-sbom
- docker-vackup
- docker.tests.docker
- fn-cli
- gefyra
- pipework
- python313Packages.jupyter-repo2docker
- python314Packages.jupyter-repo2docker
- tarsum
- wrkflw

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
