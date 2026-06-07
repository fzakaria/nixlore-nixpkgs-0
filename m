From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anytype-cli: 0.3.3 -> 0.3.5
Date: Sun, 07 Jun 2026 21:22:03 +0000
Message-ID: <529179.c4644137642@nixpkgs.nixlore.dev>
In-Reply-To: <529179@nixpkgs.nixlore.dev>
References: <529179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529179#issuecomment-4644137642
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 529179`
Commit: [`f7e7de17209af339b0171cb452ae4b06dd07ff9a`](https://github.com/NixOS/nixpkgs/commit/f7e7de17209af339b0171cb452ae4b06dd07ff9a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f7e7de17209af339b0171cb452ae4b06dd07ff9a..pull/529179/head))
Merge: [`b7812319cb5736183fa692c427bff2aa059111af`](https://github.com/NixOS/nixpkgs/commit/b7812319cb5736183fa692c427bff2aa059111af)

Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/27104954980

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-529179-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/dj6j60gqf45vmiya0pyhlk3vis5nb0nk-anytype-cli-0.3.5
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-529179-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/1yw2bm4dx6jlysl5krrpkhhjcv5f1bwq-anytype-cli-0.3.5
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-529179-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/1fmv9ca4ji1gw9893zfixz4ngsamx3jr-anytype-cli-0.3.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- anytype-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- anytype-cli

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- anytype-cli
