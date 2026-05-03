From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fut: 3.2.13 -> 3.3.1
Date: Sun, 03 May 2026 06:22:18 +0000
Message-ID: <516042.c4365548382@nixpkgs.nixlore.dev>
In-Reply-To: <516042@nixpkgs.nixlore.dev>
References: <516042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516042#issuecomment-4365548382
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#516042](https://github.com/NixOS/nixpkgs/pull/516042)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 516042`
Commit: [`275c66aec12f8fd0096ac9f42512df872991596e`](https://github.com/NixOS/nixpkgs/commit/275c66aec12f8fd0096ac9f42512df872991596e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/275c66aec12f8fd0096ac9f42512df872991596e..pull/516042/head))
Merge: [`1253262d403cf1b8eb084ca3df94561f1d934d59`](https://github.com/NixOS/nixpkgs/commit/1253262d403cf1b8eb084ca3df94561f1d934d59)

Logs: https://github.com/chillcicada/nixpkgs-review-gha/actions/runs/25271737074

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-516042-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/shy0ylwh0gw9yfc1k1adpqpy647iv7v4-fut-3.3.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-516042-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/khjnqxmlcva8dx9ljx104abh19hn6yr5-fut-3.3.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fut

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- fut

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
