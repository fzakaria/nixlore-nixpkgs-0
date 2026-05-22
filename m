From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-desktop: 0.10.0 -> 0.11.0
Date: Fri, 22 May 2026 12:39:01 +0000
Message-ID: <522995.c4518711643@nixpkgs.nixlore.dev>
In-Reply-To: <522995@nixpkgs.nixlore.dev>
References: <522995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522995#issuecomment-4518711643
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 522995`
Commit: [`5c78890d4f60fc2bf3f669635fd6747b967232e2`](https://github.com/NixOS/nixpkgs/commit/5c78890d4f60fc2bf3f669635fd6747b967232e2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5c78890d4f60fc2bf3f669635fd6747b967232e2..pull/522995/head))
Merge: [`3fb8db956bcef782a062e6d5c687293a42fa5158`](https://github.com/NixOS/nixpkgs/commit/3fb8db956bcef782a062e6d5c687293a42fa5158)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/26286855279

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-522995-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/0rfl69rw4vyzpjcr543fd0r41i0x2yd9-radicle-desktop-0.11.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-522995-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/qp18cb8q3wirdc1awx8bq5zsz0880vyk-radicle-desktop-0.11.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-522995-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/8k3cas71w3fs7jxngr4cn7xcdn1zc5kh-radicle-desktop-0.11.0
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
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- radicle-desktop
