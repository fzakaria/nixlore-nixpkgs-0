From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] radicle-desktop: 0.10.0 -> 0.11.0
Date: Fri, 22 May 2026 13:34:11 +0000
Message-ID: <523018.c4519154959@nixpkgs.nixlore.dev>
In-Reply-To: <523018@nixpkgs.nixlore.dev>
References: <523018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523018#issuecomment-4519154959
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 523018`
Commit: [`870a994bed128796876888716efc6808c7bc87b2`](https://github.com/NixOS/nixpkgs/commit/870a994bed128796876888716efc6808c7bc87b2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/870a994bed128796876888716efc6808c7bc87b2..pull/523018/head))
Merge: [`bb86e59bf943c2629a3abc01bf9c7cdafb410ab5`](https://github.com/NixOS/nixpkgs/commit/bb86e59bf943c2629a3abc01bf9c7cdafb410ab5)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/26288720985

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-523018-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/960mm6bmixcd3b6c1a09x7bvwyhqgdqz-radicle-desktop-0.11.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-523018-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/c676agm39i940jnlghz98zxmgm7dd7h6-radicle-desktop-0.11.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- radicle-desktop

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- radicle-desktop

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
