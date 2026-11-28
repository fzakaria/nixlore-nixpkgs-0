From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] budget-tracker-tui: 1.8.1 -> 1.8.2
Date: Sat, 28 Nov 2026 07:24:10 +0000
Message-ID: <594435.c7235915837@nixpkgs.nixlore.dev>
In-Reply-To: <594435@nixpkgs.nixlore.dev>
References: <594435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594435#issuecomment-7235915837
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594435`
Commit: [`20cab955ea18ad0db2c1609a3a5f33f2c219e6d8`](https://github.com/NixOS/nixpkgs/commit/20cab955ea18ad0db2c1609a3a5f33f2c219e6d8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/20cab955ea18ad0db2c1609a3a5f33f2c219e6d8..pull/594435/head))
Merge: [`ab27d762eafe5d83893db3528e942bfc3006a54e`](https://github.com/NixOS/nixpkgs/commit/ab27d762eafe5d83893db3528e942bfc3006a54e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46120501450/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ldd31k5fnip3626ng7hihm5xgpz7573m-budget-tracker-tui-1.8.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4jbd5ki2rg431hqsn9zk2d6nbxw6vwl8-budget-tracker-tui-1.8.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j056vyza2qms0njpr9hdvg0q63mjfxhz-budget-tracker-tui-1.8.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- budget-tracker-tui

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- budget-tracker-tui

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- budget-tracker-tui
