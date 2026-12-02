From: "MoraxycBot" <MoraxycBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sing-box: 1.14.6 -> 1.14.7
Date: Wed, 02 Dec 2026 03:42:04 +0000
Message-ID: <596396.c7334151068@nixpkgs.nixlore.dev>
In-Reply-To: <596396@nixpkgs.nixlore.dev>
References: <596396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596396#issuecomment-7334151068
X-GitHub-Login: MoraxycBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 596396`
Commit: [`3bf9c28bbee31a3dcd51b1baf0933d2143b3f36c`](https://github.com/NixOS/nixpkgs/commit/3bf9c28bbee31a3dcd51b1baf0933d2143b3f36c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3bf9c28bbee31a3dcd51b1baf0933d2143b3f36c..pull/596396/head))
Merge: [`99a050a6844b5098752266796cbeaeeea7d908d1`](https://github.com/NixOS/nixpkgs/commit/99a050a6844b5098752266796cbeaeeea7d908d1)

Logs: https://github.com/Moraxyc/nixpkgs-review-gha/actions/runs/46803187975/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/1ciyy38yaanphrggmxg1f84s90ws0qzp-sing-box-1.14.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/1sankayp8gm2jz6qv1r5x0zpwc64smsm-sing-box-1.14.7
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/cxd54gpsnl4j3lpmq81m4j4jg21jlwps-sing-box-1.14.7
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- sing-box

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- sing-box

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- sing-box
