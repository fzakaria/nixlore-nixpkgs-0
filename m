From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jjui: 0.9.12 -> 0.10.0
Date: Mon, 09 Mar 2026 09:38:18 +0000
Message-ID: <498113.c4022432719@nixpkgs.nixlore.dev>
In-Reply-To: <498113@nixpkgs.nixlore.dev>
References: <498113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498113#issuecomment-4022432719
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 498113`
Commit: [`4e15417fb0d8f659e41d518fd258cc3c3e4e961c`](https://github.com/NixOS/nixpkgs/commit/4e15417fb0d8f659e41d518fd258cc3c3e4e961c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4e15417fb0d8f659e41d518fd258cc3c3e4e961c..pull/498113/head))
Merge: [`8393702c7c4211b1a10adff1d0026fd53ba76f1f`](https://github.com/NixOS/nixpkgs/commit/8393702c7c4211b1a10adff1d0026fd53ba76f1f)

Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/22846840309

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-498113-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/4dfdjrybd5q5ysgp6prlb6mpxngzd7kv-jjui-0.10.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-498113-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/f81lw7abqvhsmvf5yn2804ra3k9wn5j4-jjui-0.10.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-498113-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/if7jmjy2v2m3vqnkbwr3v3x6nqd9xrg7-jjui-0.10.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-498113-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/p636njk09j31dg0agb7lkr4jlkfim5v1-jjui-0.10.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- jjui

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- jjui

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- jjui

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- jjui
