From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprlandPlugins.hypr-darkwindow: 0.57.0 -> 0.57.2
Date: Mon, 16 Nov 2026 21:25:36 +0000
Message-ID: <588917.c6929852196@nixpkgs.nixlore.dev>
In-Reply-To: <588917@nixpkgs.nixlore.dev>
References: <588917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588917#issuecomment-6929852196
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588917`
Commit: [`f5d9b6d9bbc232ec9611c96f9de8296845ce61fd`](https://github.com/NixOS/nixpkgs/commit/f5d9b6d9bbc232ec9611c96f9de8296845ce61fd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f5d9b6d9bbc232ec9611c96f9de8296845ce61fd..pull/588917/head))
Merge: [`cd5a405ab749b40343fdadd50addbd002e2a52f5`](https://github.com/NixOS/nixpkgs/commit/cd5a405ab749b40343fdadd50addbd002e2a52f5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43959371153/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ws0g8hp5w9830gjg9993c676d169pfhy-hypr-darkwindow-0.57.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wawfmvlhr9pf2r5xz0vr7ak8l91p87cp-hypr-darkwindow-0.57.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- hyprlandPlugins.hypr-darkwindow

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- hyprlandPlugins.hypr-darkwindow
