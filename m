From: "MoraxycBot" <MoraxycBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cliproxyapi: 8.1.4 -> 8.1.8
Date: Sat, 28 Nov 2026 17:16:31 +0000
Message-ID: <594637.c7242889932@nixpkgs.nixlore.dev>
In-Reply-To: <594637@nixpkgs.nixlore.dev>
References: <594637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594637#issuecomment-7242889932
X-GitHub-Login: MoraxycBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 594637`
Commit: [`2b36e471d1f9e8d5cd1813c4978345c91ef0091d`](https://github.com/NixOS/nixpkgs/commit/2b36e471d1f9e8d5cd1813c4978345c91ef0091d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2b36e471d1f9e8d5cd1813c4978345c91ef0091d..pull/594637/head))
Merge: [`dbf29125cb18cae657cd92ae0126379ff8960c3b`](https://github.com/NixOS/nixpkgs/commit/dbf29125cb18cae657cd92ae0126379ff8960c3b)

Logs: https://github.com/Moraxyc/nixpkgs-review-gha/actions/runs/46168650297/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/5vnx2mbnnzrfm35kx4bw5ljx7vmmghjm-cliproxyapi-8.1.8
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/v781jzr9wrl1myws8xn95ba8j98i5lz1-cliproxyapi-8.1.8
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/zi8lfscaia4yaixyxrdda5hrjcbfc5ax-cliproxyapi-8.1.8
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
