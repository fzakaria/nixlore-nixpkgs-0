From: "MoraxycBot" <MoraxycBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nezha: 2.8.2 -> 2.8.4
Date: Sat, 05 Dec 2026 02:46:10 +0000
Message-ID: <597563.c7430533881@nixpkgs.nixlore.dev>
In-Reply-To: <597563@nixpkgs.nixlore.dev>
References: <597563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597563#issuecomment-7430533881
X-GitHub-Login: MoraxycBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 597563`
Commit: [`ae8b9de641608c030655bfa059cf709131f665f1`](https://github.com/NixOS/nixpkgs/commit/ae8b9de641608c030655bfa059cf709131f665f1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ae8b9de641608c030655bfa059cf709131f665f1..pull/597563/head))
Merge: [`2772541338dbcc080a525721e4cd7118056b9310`](https://github.com/NixOS/nixpkgs/commit/2772541338dbcc080a525721e4cd7118056b9310)

Logs: https://github.com/Moraxyc/nixpkgs-review-gha/actions/runs/47468645540/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/kd3069cks5k7qcg1gi9i2baw846plzrn-nezha-2.8.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/jw63sxc04fsr8mx0a59z35nn9jmiya9b-nezha-2.8.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/6abds41a3wzvz05br7rligrin7ha88g1-nezha-2.8.4
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- nezha

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- nezha

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- nezha
