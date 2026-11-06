From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprlandPlugins.hypr-darkwindow: 0.56.2 -> 0.57.0
Date: Fri, 06 Nov 2026 01:36:30 +0000
Message-ID: <583006.c6674418851@nixpkgs.nixlore.dev>
In-Reply-To: <583006@nixpkgs.nixlore.dev>
References: <583006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583006#issuecomment-6674418851
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 583006`
Commit: [`128bae3fde8648053502cab0ce4bdce2136bbdf7`](https://github.com/NixOS/nixpkgs/commit/128bae3fde8648053502cab0ce4bdce2136bbdf7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/128bae3fde8648053502cab0ce4bdce2136bbdf7..pull/583006/head))
Merge: [`aed9da10a9b8c62f4eab6e38dad25ab208040a10`](https://github.com/NixOS/nixpkgs/commit/aed9da10a9b8c62f4eab6e38dad25ab208040a10)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42144657045/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/26f34ymnnr2a14axz6k7x0s7mh1jr43a-hypr-darkwindow-0.57.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ga2q2033mbld52bcpvh9a7m4cqnamab8-hypr-darkwindow-0.57.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- hyprlandPlugins.hypr-darkwindow

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- hyprlandPlugins.hypr-darkwindow
