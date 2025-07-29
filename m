From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tokei: 13.0.0-alpha.8 -> 13.0.0-alpha.9
Date: Tue, 29 Jul 2025 14:56:27 +0000
Message-ID: <429373.c3132927232@nixpkgs.nixlore.dev>
In-Reply-To: <429373@nixpkgs.nixlore.dev>
References: <429373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429373#issuecomment-3132927232
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 429373`
Commit: [`d70497532e84c469d0a74a50691e5bcb76209b73`](https://github.com/NixOS/nixpkgs/commit/d70497532e84c469d0a74a50691e5bcb76209b73) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d70497532e84c469d0a74a50691e5bcb76209b73..pull/429373/head))
Merge: [`c39d4d4ddcf5791949a2dad349cb9f8325e13763`](https://github.com/NixOS/nixpkgs/commit/c39d4d4ddcf5791949a2dad349cb9f8325e13763)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/16599267016

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-429373-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/17k6gj83x2dd7glip2psp6954mp6k67f-tokei-13.0.0-alpha.9
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-429373-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ms6zh9ksj8r8jy33z371jfyg9f01c2bm-tokei-13.0.0-alpha.9
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-429373-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/di7mj2kwh8i3zicag128s4dsq4f0j1cw-tokei-13.0.0-alpha.9
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tokei

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tokei

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- tokei

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- tokei
