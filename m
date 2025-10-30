From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxvdmtool: init at 0-unstable-2026-01-26
Date: Thu, 30 Oct 2025 20:14:41 +0000
Message-ID: <457079.c3469920794@nixpkgs.nixlore.dev>
In-Reply-To: <457079@nixpkgs.nixlore.dev>
References: <457079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457079#issuecomment-3469920794
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 457079`
Commit: [`19208c9e0e4851932b9ffeb44c392acf819ba6c3`](https://github.com/NixOS/nixpkgs/commit/19208c9e0e4851932b9ffeb44c392acf819ba6c3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/19208c9e0e4851932b9ffeb44c392acf819ba6c3..pull/457079/head))
Merge: [`6289fbd70da20ff9af8d69788ce6ae93380e2919`](https://github.com/NixOS/nixpkgs/commit/6289fbd70da20ff9af8d69788ce6ae93380e2919)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/18953691183

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-457079-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b5hmx5fbiilrmmjmnf2zilmxhy7ak3ni-tuxvdmtool-0-unstable-2025-09-18
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-457079-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/psl4w4c505v1gdi5yxfqzlbqc8ckzhng-tuxvdmtool-0-unstable-2025-09-18
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tuxvdmtool

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tuxvdmtool
