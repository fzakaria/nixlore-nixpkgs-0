From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafanaPlugins.marcusolsson-csv-datasource: 1.0.6 -> 1.0.7
Date: Tue, 03 Nov 2026 04:29:35 +0000
Message-ID: <582438.c6595480533@nixpkgs.nixlore.dev>
In-Reply-To: <582438@nixpkgs.nixlore.dev>
References: <582438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582438#issuecomment-6595480533
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 582438`
Commit: [`651548cbbb9ac8814ab2a44a9af785f4b867b3b1`](https://github.com/NixOS/nixpkgs/commit/651548cbbb9ac8814ab2a44a9af785f4b867b3b1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/651548cbbb9ac8814ab2a44a9af785f4b867b3b1..pull/582438/head))
Merge: [`d91480c6e2e623974779884c8a8466d0b4d9f4e1`](https://github.com/NixOS/nixpkgs/commit/d91480c6e2e623974779884c8a8466d0b4d9f4e1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41577184469/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z4f4vyinla3325kzgjwkyn3c405n434y-marcusolsson-csv-datasource-1.0.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dmk373j243p6g9mpn43z0l6ghd59kdx6-marcusolsson-csv-datasource-1.0.7
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kqpidcczjpci0c9bhxlfbwd858w66pga-marcusolsson-csv-datasource-1.0.7
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- grafanaPlugins.marcusolsson-csv-datasource

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- grafanaPlugins.marcusolsson-csv-datasource

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- grafanaPlugins.marcusolsson-csv-datasource
