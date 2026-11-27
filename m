From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-tui: 1.6.0 -> 1.6.1
Date: Fri, 27 Nov 2026 03:46:13 +0000
Message-ID: <593950.c7209257280@nixpkgs.nixlore.dev>
In-Reply-To: <593950@nixpkgs.nixlore.dev>
References: <593950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593950#issuecomment-7209257280
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593950`
Commit: [`1f9131a3ab17b39f6b843c1b081b429c70a1fa23`](https://github.com/NixOS/nixpkgs/commit/1f9131a3ab17b39f6b843c1b081b429c70a1fa23) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1f9131a3ab17b39f6b843c1b081b429c70a1fa23..pull/593950/head))
Merge: [`583f64ba841d83f447b5ac434d058a119afd11b4`](https://github.com/NixOS/nixpkgs/commit/583f64ba841d83f447b5ac434d058a119afd11b4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45935133627/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1yb138dprkiv1js36jmb3i26l5vyakmk-jellyfin-tui-1.6.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y3fy3gdkqivfhqjc5i6420s363k6hiri-jellyfin-tui-1.6.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8jyhfjsfq8xa2gh1zclgzi2l8d1gagjw-jellyfin-tui-1.6.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- jellyfin-tui

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- jellyfin-tui

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- jellyfin-tui
