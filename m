From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proton-vpn-cli: 1.1.0 -> 1.1.1
Date: Fri, 27 Nov 2026 03:51:04 +0000
Message-ID: <593847.c7209321154@nixpkgs.nixlore.dev>
In-Reply-To: <593847@nixpkgs.nixlore.dev>
References: <593847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593847#issuecomment-7209321154
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593847`
Commit: [`61464d132d586c132d3cad2db32ded04dfb71b8c`](https://github.com/NixOS/nixpkgs/commit/61464d132d586c132d3cad2db32ded04dfb71b8c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/61464d132d586c132d3cad2db32ded04dfb71b8c..pull/593847/head))
Merge: [`961553b9554cb05c21f215e49365531af75cd52a`](https://github.com/NixOS/nixpkgs/commit/961553b9554cb05c21f215e49365531af75cd52a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45936301360/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hqnyc9fvlwrfzsyzg3p42dfd1zlpbyqn-proton-vpn-cli-1.1.1-dist \
  /nix/store/gykhc8v37iasl566i6axfx3q11rsycl2-proton-vpn-cli-1.1.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lzsifvgrm6xia0nvary1k21w877bijz2-proton-vpn-cli-1.1.1 \
  /nix/store/va7bxiflmbz04rdh3jyflz041d7y62af-proton-vpn-cli-1.1.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- proton-vpn-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- proton-vpn-cli
