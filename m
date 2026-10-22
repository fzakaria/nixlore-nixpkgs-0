From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skyscraper: 3.20.4 -> 3.21.1
Date: Thu, 22 Oct 2026 11:17:37 +0000
Message-ID: <565311.c6339434975@nixpkgs.nixlore.dev>
In-Reply-To: <565311@nixpkgs.nixlore.dev>
References: <565311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565311#issuecomment-6339434975
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 565311`
Commit: [`4863c40643f8b6e490039d3ead57dfe140cdb57b`](https://github.com/NixOS/nixpkgs/commit/4863c40643f8b6e490039d3ead57dfe140cdb57b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4863c40643f8b6e490039d3ead57dfe140cdb57b..pull/565311/head))
Merge: [`80742a3ee95ae0adbee435d0e1a2161c632656d5`](https://github.com/NixOS/nixpkgs/commit/80742a3ee95ae0adbee435d0e1a2161c632656d5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39768080305/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0pnkfkp1vjb12advbsj2rj4bvs5ciagb-skyscraper-3.21.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k0zjg2q4jiaxbl8fdjbd0x48ngr47qij-skyscraper-3.21.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- skyscraper

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- skyscraper

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
