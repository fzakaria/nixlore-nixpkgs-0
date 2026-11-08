From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] media-downloader: 5.6.6 -> 5.6.8
Date: Sun, 08 Nov 2026 15:25:34 +0000
Message-ID: <579777.c6723325660@nixpkgs.nixlore.dev>
In-Reply-To: <579777@nixpkgs.nixlore.dev>
References: <579777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579777#issuecomment-6723325660
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`710407f`](https://github.com/Defelo/nixpkgs-review-gha/commit/710407fbaaed51d3233a28a8358434bad7e60d43))

Command: `nixpkgs-review pr 579777`
Commit: [`76b9b7149e94a35505f31a8da0a9c40c05b0db45`](https://github.com/NixOS/nixpkgs/commit/76b9b7149e94a35505f31a8da0a9c40c05b0db45) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/76b9b7149e94a35505f31a8da0a9c40c05b0db45..pull/579777/head))
Merge: [`4d2fb663ca51b90dee7564da2d5a0d9aba5bf18f`](https://github.com/NixOS/nixpkgs/commit/4d2fb663ca51b90dee7564da2d5a0d9aba5bf18f)

Triggered by @Adda0 (52529234)
Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/42494420504/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/p16pj6wq7i07nbmjp4n6pr3p8q9j4kn4-media-downloader-5.6.8
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/zq70sl0i439fmbl9npscj1zwqhl4k8gv-media-downloader-5.6.8
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- media-downloader

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- media-downloader
