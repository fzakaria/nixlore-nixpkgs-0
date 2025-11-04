From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miro: 0.6.2 -> 0.7.0
Date: Tue, 04 Nov 2025 02:05:00 +0000
Message-ID: <458313.c3483402292@nixpkgs.nixlore.dev>
In-Reply-To: <458313@nixpkgs.nixlore.dev>
References: <458313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458313#issuecomment-3483402292
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 458313`
Commit: [`5760911f509a77c0cf8d7140527cbe425c1fa389`](https://github.com/NixOS/nixpkgs/commit/5760911f509a77c0cf8d7140527cbe425c1fa389) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5760911f509a77c0cf8d7140527cbe425c1fa389..pull/458313/head))
Merge: [`916dde33554e9555dffdce91c0b26cad89e65081`](https://github.com/NixOS/nixpkgs/commit/916dde33554e9555dffdce91c0b26cad89e65081)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/19055000336

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-458313-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kh0b1vrcmmcig6kjb7z686f79isij3ig-miro-0.7.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-458313-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m7alcj7n0i3hm0k2fn10cik2gnljwj14-miro-0.7.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- miro

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- miro

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
