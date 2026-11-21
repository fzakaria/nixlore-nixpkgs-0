From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafanaPlugins.grafana-pyroscope-app: 3.1.0 -> 3.2.0
Date: Sat, 21 Nov 2026 22:06:57 +0000
Message-ID: <591394.c7069949658@nixpkgs.nixlore.dev>
In-Reply-To: <591394@nixpkgs.nixlore.dev>
References: <591394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591394#issuecomment-7069949658
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591394`
Commit: [`572cc331c6175f4da4819654b5c71f90b33177bd`](https://github.com/NixOS/nixpkgs/commit/572cc331c6175f4da4819654b5c71f90b33177bd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/572cc331c6175f4da4819654b5c71f90b33177bd..pull/591394/head))
Merge: [`d62488f82aed4f8b5fbac58086b485f6729d5c4c`](https://github.com/NixOS/nixpkgs/commit/d62488f82aed4f8b5fbac58086b485f6729d5c4c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44954164856/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hqq45ar6yr6pnaf6sdisb71bbh0k1azg-grafana-pyroscope-app-3.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wamnss1dyvpcsws624h3v059rarby6yx-grafana-pyroscope-app-3.2.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/58h7qq9h7wnsq5mk1glw9166m4pk0pf5-grafana-pyroscope-app-3.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- grafanaPlugins.grafana-pyroscope-app

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- grafanaPlugins.grafana-pyroscope-app

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- grafanaPlugins.grafana-pyroscope-app
