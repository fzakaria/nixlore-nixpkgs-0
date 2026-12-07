From: "MoraxycBot" <MoraxycBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [26.11] chatgpt: 26.1117.41037 -> 26.1201.41126
Date: Mon, 07 Dec 2026 03:01:05 +0000
Message-ID: <598565.c7470371787@nixpkgs.nixlore.dev>
In-Reply-To: <598565@nixpkgs.nixlore.dev>
References: <598565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598565#issuecomment-7470371787
X-GitHub-Login: MoraxycBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 598565`
Commit: [`16573d8c069bc8d8631d6c969ae86c0ea0753904`](https://github.com/NixOS/nixpkgs/commit/16573d8c069bc8d8631d6c969ae86c0ea0753904) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/16573d8c069bc8d8631d6c969ae86c0ea0753904..pull/598565/head))
Merge: [`388fe459596c63cb5b21a672d034a48aeb5559dc`](https://github.com/NixOS/nixpkgs/commit/388fe459596c63cb5b21a672d034a48aeb5559dc)

Logs: https://github.com/Moraxyc/nixpkgs-review-gha/actions/runs/47737834834/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/ycnr4zm0i8s8qcbz6h7cgkbsvdwgg8s9-chatgpt-26.1201.41126
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/0xqvbmwvk6q0zk6j9lwn1c4vav7fjhlm-chatgpt-26.1201.41126
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/yvrkl3zzwlmad8vzdmpx4nbdad7kf8yk-chatgpt-26.1201.41126
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- chatgpt

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- chatgpt

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- chatgpt
