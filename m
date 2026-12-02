From: "MoraxycBot" <MoraxycBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cliproxyapi: 8.1.8 -> 8.1.12
Date: Wed, 02 Dec 2026 02:50:52 +0000
Message-ID: <596382.c7333259038@nixpkgs.nixlore.dev>
In-Reply-To: <596382@nixpkgs.nixlore.dev>
References: <596382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596382#issuecomment-7333259038
X-GitHub-Login: MoraxycBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 596382`
Commit: [`20a434d22f12675e644cd3b53dcd429c4812347f`](https://github.com/NixOS/nixpkgs/commit/20a434d22f12675e644cd3b53dcd429c4812347f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/20a434d22f12675e644cd3b53dcd429c4812347f..pull/596382/head))
Merge: [`5d5923da60a675ae9f217dc317a7107abd8c4850`](https://github.com/NixOS/nixpkgs/commit/5d5923da60a675ae9f217dc317a7107abd8c4850)

Logs: https://github.com/Moraxyc/nixpkgs-review-gha/actions/runs/46796842962/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/jd82z05q58w2b8g3ci9y8f5pxc51q72y-cliproxyapi-8.1.11
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/p4s2hr6gr76wmcbljw27c2ikszxfzcj8-cliproxyapi-8.1.11
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/m85i5b7ng91s8i8z1basfsizg3kf2ayz-cliproxyapi-8.1.11
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- cliproxyapi

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- cliproxyapi

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- cliproxyapi
