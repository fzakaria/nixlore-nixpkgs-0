From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proton-vpn-cli: 1.0.2 -> 1.0.5
Date: Tue, 20 Oct 2026 16:43:27 +0000
Message-ID: <572546.c6296109212@nixpkgs.nixlore.dev>
In-Reply-To: <572546@nixpkgs.nixlore.dev>
References: <572546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572546#issuecomment-6296109212
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 572546`
Commit: [`00a7b2778b9765c1f42273e5ff8d8caa71e2be3a`](https://github.com/NixOS/nixpkgs/commit/00a7b2778b9765c1f42273e5ff8d8caa71e2be3a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/00a7b2778b9765c1f42273e5ff8d8caa71e2be3a..pull/572546/head))
Merge: [`55144368578950e9553163243650a5ec56006deb`](https://github.com/NixOS/nixpkgs/commit/55144368578950e9553163243650a5ec56006deb)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39457760653/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9ffk6b9lpxk6yi37y6fc5l4p1j4ph0km-proton-vpn-cli-1.0.5-dist \
  /nix/store/kh1yd96f0s672z0sz6f7w8nkvw06gydv-proton-vpn-cli-1.0.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/926cjx82lbix80297f81nam1zf5yl57c-proton-vpn-cli-1.0.5 \
  /nix/store/ka7dmy5yn8l4f5rj2d3diy97p68kblnf-proton-vpn-cli-1.0.5-dist
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- proton-vpn-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- proton-vpn-cli

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
