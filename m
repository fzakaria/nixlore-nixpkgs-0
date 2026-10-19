From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] material-symbols: 4.0.0-unstable-2026-10-02 -> 4.0.0-unstable-2026-10-23
Date: Mon, 19 Oct 2026 11:19:39 +0000
Message-ID: <575688.c6265990948@nixpkgs.nixlore.dev>
In-Reply-To: <575688@nixpkgs.nixlore.dev>
References: <575688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575688#issuecomment-6265990948
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575688`
Commit: [`afdd8c2d30e3f8c63ab6f8891e1cbe5e33d2477a`](https://github.com/NixOS/nixpkgs/commit/afdd8c2d30e3f8c63ab6f8891e1cbe5e33d2477a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/afdd8c2d30e3f8c63ab6f8891e1cbe5e33d2477a..pull/575688/head))
Merge: [`045e394be3c5ce8565eb161ca08fdce5b5aadf9d`](https://github.com/NixOS/nixpkgs/commit/045e394be3c5ce8565eb161ca08fdce5b5aadf9d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39243199052/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m6bq2ayfmd3q43cpi5vn6sirkmg50zys-caelestia-shell-2.5.0 \
  /nix/store/f80idnzkwm999827294c5jm99slqfv1k-material-symbols-4.0.0-unstable-2026-10-09-webfont \
  /nix/store/paa9gxb4gra8gn1qa3f1zcrrlf2p95l3-material-symbols-4.0.0-unstable-2026-10-09
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b993dy1l6r6y2fm0ahwms2wdsvs7jryk-caelestia-shell-2.5.0 \
  /nix/store/nsqffgbsn88c6rd75m4fwwkqv42zvny4-material-symbols-4.0.0-unstable-2026-10-09-webfont \
  /nix/store/87c9w6ri3zjmsrz7829n1pzc8df9nrfk-material-symbols-4.0.0-unstable-2026-10-09
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mzvnfbi0k6jwap6z0zcwxdzbnh88wn8m-material-symbols-4.0.0-unstable-2026-10-09-webfont \
  /nix/store/qvkr99brmmjvvjqs6b4x0jbcxnx5xd7s-material-symbols-4.0.0-unstable-2026-10-09
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- material-symbols
- caelestia-shell

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- material-symbols
- caelestia-shell

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- material-symbols
