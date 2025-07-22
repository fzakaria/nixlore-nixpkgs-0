From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] chhoto-url: 6.2.8 -> 6.2.10
Date: Tue, 22 Jul 2025 21:58:14 +0000
Message-ID: <427570.c3104944792@nixpkgs.nixlore.dev>
In-Reply-To: <427570@nixpkgs.nixlore.dev>
References: <427570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427570#issuecomment-3104944792
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 427570`
Commit: [`57d161af9897e678d370e3d3a1bcea7c49422337`](https://github.com/NixOS/nixpkgs/commit/57d161af9897e678d370e3d3a1bcea7c49422337) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/57d161af9897e678d370e3d3a1bcea7c49422337..pull/427570/head))
Merge: [`c954b9f38beb0cf2a02c8ec4cc8005ba7aedc081`](https://github.com/NixOS/nixpkgs/commit/c954b9f38beb0cf2a02c8ec4cc8005ba7aedc081)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/16456167686

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-427570-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/z1kiqshgns3pxdihk4ivgmd890pd6vxj-chhoto-url-6.2.10
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-427570-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/3sqryx1p4xjf3b03v1xwd7js3zjwx19b-chhoto-url-6.2.10
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-427570-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/cndb0sqkh216ghpvmh4c02nd3masi823-chhoto-url-6.2.10
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- chhoto-url

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- chhoto-url

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- chhoto-url

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- chhoto-url
