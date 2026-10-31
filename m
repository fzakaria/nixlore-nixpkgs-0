From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafanaPlugins.grafana-exploretraces-app: 2.2.1 -> 3.2.0
Date: Sat, 31 Oct 2026 20:21:04 +0000
Message-ID: <575645.c6548656607@nixpkgs.nixlore.dev>
In-Reply-To: <575645@nixpkgs.nixlore.dev>
References: <575645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575645#issuecomment-6548656607
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 575645`
Commit: [`fd6e9fa13dd6ba50037811beb8470a432ac24908`](https://github.com/NixOS/nixpkgs/commit/fd6e9fa13dd6ba50037811beb8470a432ac24908) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fd6e9fa13dd6ba50037811beb8470a432ac24908..pull/575645/head))
Merge: [`e37fc23592575a21319c38ce558fe19130335529`](https://github.com/NixOS/nixpkgs/commit/e37fc23592575a21319c38ce558fe19130335529)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41238122110/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2lj3vkskgw6wmd2fspgvx5ii4q7vj3sk-grafana-exploretraces-app-3.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yzgcpnx1c85ajjfqwcid1bb8rsv2ykab-grafana-exploretraces-app-3.1.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dzrx15yz30zyxk204bq0smj10qm5rw1i-grafana-exploretraces-app-3.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- grafanaPlugins.grafana-exploretraces-app

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- grafanaPlugins.grafana-exploretraces-app

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- grafanaPlugins.grafana-exploretraces-app
