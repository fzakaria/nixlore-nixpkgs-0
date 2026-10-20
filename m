From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-proxy: 0.1.4 -> 0.1.5
Date: Tue, 20 Oct 2026 11:47:13 +0000
Message-ID: <573675.c6290133460@nixpkgs.nixlore.dev>
In-Reply-To: <573675@nixpkgs.nixlore.dev>
References: <573675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573675#issuecomment-6290133460
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 573675`
Commit: [`ea46bfac0f11eb87f89b45d8d154781c7d77f661`](https://github.com/NixOS/nixpkgs/commit/ea46bfac0f11eb87f89b45d8d154781c7d77f661) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ea46bfac0f11eb87f89b45d8d154781c7d77f661..pull/573675/head))
Merge: [`d1407ecd1b28aea440b0aba4e6d2cf28b3db265e`](https://github.com/NixOS/nixpkgs/commit/d1407ecd1b28aea440b0aba4e6d2cf28b3db265e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39416743660/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6d814gy30zjmk58kcws2pa3x3xmsl409-wl-proxy-0.1.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hbra230pvnyxw4c5wwjzsa7hpn95i1v7-wl-proxy-0.1.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- wl-proxy

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- wl-proxy

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
