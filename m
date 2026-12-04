From: "MoraxycBot" <MoraxycBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chatgpt: 26.1120.50957 -> 26.1123.101703
Date: Fri, 04 Dec 2026 02:18:33 +0000
Message-ID: <597296.c7398800337@nixpkgs.nixlore.dev>
In-Reply-To: <597296@nixpkgs.nixlore.dev>
References: <597296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597296#issuecomment-7398800337
X-GitHub-Login: MoraxycBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 597296`
Commit: [`415e79be9f3df1e42402da2b9b098ffade2a6637`](https://github.com/NixOS/nixpkgs/commit/415e79be9f3df1e42402da2b9b098ffade2a6637) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/415e79be9f3df1e42402da2b9b098ffade2a6637..pull/597296/head))
Merge: [`3aae7743a7c84197718460b151fb8a49051f4641`](https://github.com/NixOS/nixpkgs/commit/3aae7743a7c84197718460b151fb8a49051f4641)

Logs: https://github.com/Moraxyc/nixpkgs-review-gha/actions/runs/47248885355/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/8f8g3kl0sw30r95bcag7bcwrlf4x80cw-chatgpt-26.1123.101703
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/36nskpfbak2ianjphryhf9z62cyf7fz4-chatgpt-26.1123.101703
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/hf8p0dir6pnjx7jib71sxwj696irwiby-chatgpt-26.1123.101703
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
