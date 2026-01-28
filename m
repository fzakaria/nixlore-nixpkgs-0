From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miro: 0.7.2 -> 0.7.3
Date: Wed, 28 Jan 2026 04:36:06 +0000
Message-ID: <484553.c3808897515@nixpkgs.nixlore.dev>
In-Reply-To: <484553@nixpkgs.nixlore.dev>
References: <484553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484553#issuecomment-3808897515
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 484553`
Commit: [`f3935d9f4cf6c05d09c7707922b4bf8737495961`](https://github.com/NixOS/nixpkgs/commit/f3935d9f4cf6c05d09c7707922b4bf8737495961) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f3935d9f4cf6c05d09c7707922b4bf8737495961..pull/484553/head))
Merge: [`cd815d74432a1ccd9d04e4ea40e4aae4819376d8`](https://github.com/NixOS/nixpkgs/commit/cd815d74432a1ccd9d04e4ea40e4aae4819376d8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/21424765663

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-484553-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hr9wxwbfgqpjga4vz0ckh8mz3hhzg1in-miro-0.7.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-484553-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ha669ickda4sfw91j49svi6h2scc5clw-miro-0.7.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- miro

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- miro
