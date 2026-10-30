From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxPlugins.tokyo-night-tmux: 1.8.1 -> 1.9.0
Date: Fri, 30 Oct 2026 20:53:46 +0000
Message-ID: <553269.c6533244185@nixpkgs.nixlore.dev>
In-Reply-To: <553269@nixpkgs.nixlore.dev>
References: <553269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553269#issuecomment-6533244185
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 553269`
Commit: [`fb59f76a726117d9e64983244d622e9e51069ca8`](https://github.com/NixOS/nixpkgs/commit/fb59f76a726117d9e64983244d622e9e51069ca8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fb59f76a726117d9e64983244d622e9e51069ca8..pull/553269/head))
Merge: [`873fbff2296a12d32d2641c039315bdcc63ace97`](https://github.com/NixOS/nixpkgs/commit/873fbff2296a12d32d2641c039315bdcc63ace97)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41126267824/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gi7g5i418q2vsassv3szbm4hlfvxjnkb-tmuxplugin-tokyo-night-tmux-1.9.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r9dz0i7swp6l2jkn216vnjjf03b4jnm2-tmuxplugin-tokyo-night-tmux-1.9.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kyk3w5jmnbz75smpgay45mb2i76fxvsj-tmuxplugin-tokyo-night-tmux-1.9.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tmuxPlugins.tokyo-night-tmux

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tmuxPlugins.tokyo-night-tmux

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- tmuxPlugins.tokyo-night-tmux
