From: "MoraxycBot" <MoraxycBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [26.11] cliproxyapi: 8.0.75 -> 8.1.12
Date: Thu, 03 Dec 2026 05:45:37 +0000
Message-ID: <596918.c7369082919@nixpkgs.nixlore.dev>
In-Reply-To: <596918@nixpkgs.nixlore.dev>
References: <596918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596918#issuecomment-7369082919
X-GitHub-Login: MoraxycBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 596918`
Commit: [`54648c28d7303c017dc17e425698a9eef22932ca`](https://github.com/NixOS/nixpkgs/commit/54648c28d7303c017dc17e425698a9eef22932ca) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/54648c28d7303c017dc17e425698a9eef22932ca..pull/596918/head))
Merge: [`a05e8e556cfe377b3328768b6159936bde061ceb`](https://github.com/NixOS/nixpkgs/commit/a05e8e556cfe377b3328768b6159936bde061ceb)

Logs: https://github.com/Moraxyc/nixpkgs-review-gha/actions/runs/47043526650/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/47fq2jnz6516p2w164pf3pn9vmjs0ipz-cliproxyapi-8.1.12
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/9361cqr4b1v7rlvrn65008han4nljwfj-cliproxyapi-8.1.12
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/i1mvzqi1c1z5ryh9vg5vbr44bg8869rz-cliproxyapi-8.1.12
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
