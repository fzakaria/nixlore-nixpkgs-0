From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluxer-canary-bin: 2026.1113.191451 -> 2026.1205.230414
Date: Fri, 27 Nov 2026 04:18:24 +0000
Message-ID: <593444.c7209691319@nixpkgs.nixlore.dev>
In-Reply-To: <593444@nixpkgs.nixlore.dev>
References: <593444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593444#issuecomment-7209691319
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593444`
Commit: [`b8d8a6f13d0989183e2acfb0315d52d6638faacb`](https://github.com/NixOS/nixpkgs/commit/b8d8a6f13d0989183e2acfb0315d52d6638faacb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b8d8a6f13d0989183e2acfb0315d52d6638faacb..pull/593444/head))
Merge: [`20e60676aadd757fd4a7f0ad06fd0164f06939d4`](https://github.com/NixOS/nixpkgs/commit/20e60676aadd757fd4a7f0ad06fd0164f06939d4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45938922125/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zb0vdasjs98qjczwc0xb3zfri0jmmngg-fluxer-canary-bin-2026.1124.53524
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fhvl7xx27i2aik5sncdvr1q4nlg35nz6-fluxer-canary-bin-2026.1124.53524
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fluxer-canary-bin

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- fluxer-canary-bin
