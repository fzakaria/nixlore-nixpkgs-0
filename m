From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafanaPlugins.grafana-googlesheets-datasource: 2.7.0 -> 2.7.4
Date: Sat, 31 Oct 2026 20:20:28 +0000
Message-ID: <575695.c6548650339@nixpkgs.nixlore.dev>
In-Reply-To: <575695@nixpkgs.nixlore.dev>
References: <575695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575695#issuecomment-6548650339
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 575695`
Commit: [`495530b118e1cc744a72879e7c35a99a14560659`](https://github.com/NixOS/nixpkgs/commit/495530b118e1cc744a72879e7c35a99a14560659) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/495530b118e1cc744a72879e7c35a99a14560659..pull/575695/head))
Merge: [`06bbf70e64eab7c9c1174b3fe499391d1a91a168`](https://github.com/NixOS/nixpkgs/commit/06bbf70e64eab7c9c1174b3fe499391d1a91a168)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41238074472/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x9na5jak0a974zwazvjsryx124084v83-grafana-googlesheets-datasource-2.7.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i669bp62ny9p31mxnfb215kihp2sazkq-grafana-googlesheets-datasource-2.7.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gm6zwwilhl4m14ijabwwp1nrwd4x0mwb-grafana-googlesheets-datasource-2.7.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- grafanaPlugins.grafana-googlesheets-datasource

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- grafanaPlugins.grafana-googlesheets-datasource

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- grafanaPlugins.grafana-googlesheets-datasource
