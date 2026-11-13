From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] siyuan: 3.8.2 -> 3.8.12
Date: Fri, 13 Nov 2026 18:53:55 +0000
Message-ID: <576868.c6862082281@nixpkgs.nixlore.dev>
In-Reply-To: <576868@nixpkgs.nixlore.dev>
References: <576868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576868#issuecomment-6862082281
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`710407f`](https://github.com/Defelo/nixpkgs-review-gha/commit/710407fbaaed51d3233a28a8358434bad7e60d43))

Command: `nixpkgs-review pr 576868`
Commit: [`1276a50f65601145a19e79dcaca088bcb55f1bb0`](https://github.com/NixOS/nixpkgs/commit/1276a50f65601145a19e79dcaca088bcb55f1bb0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1276a50f65601145a19e79dcaca088bcb55f1bb0..pull/576868/head))
Merge: [`1f1092b47100641dede9b3dba431e8b79551b192`](https://github.com/NixOS/nixpkgs/commit/1f1092b47100641dede9b3dba431e8b79551b192)

Triggered by @mtul0729 (52401682)
Logs: https://github.com/mtul0729/nixpkgs-review-gha/actions/runs/43484933595/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://mtul.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    mtul.cachix.org-1:WEuapLtfyNPLkcCbwQh3jLxVwEwQNcDXhru9lbuhDlo=
  ' \
  /nix/store/j4shi6rzsyxgzlisf3wjq8h5lxff4w95-siyuan-3.8.10
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://mtul.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    mtul.cachix.org-1:WEuapLtfyNPLkcCbwQh3jLxVwEwQNcDXhru9lbuhDlo=
  ' \
  /nix/store/sqdq0y6sl1yvv5fyaidx934lpq3q5vlk-siyuan-3.8.10
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- siyuan

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- siyuan
