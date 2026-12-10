From: "MoraxycBot" <MoraxycBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cliproxyapi: 8.1.18 -> 8.1.20
Date: Thu, 10 Dec 2026 06:00:11 +0000
Message-ID: <600169.c7576756082@nixpkgs.nixlore.dev>
In-Reply-To: <600169@nixpkgs.nixlore.dev>
References: <600169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600169#issuecomment-7576756082
X-GitHub-Login: MoraxycBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 600169`
Commit: [`ec2ca148fd46bffc2fd70e817a4068a2cc505ea5`](https://github.com/NixOS/nixpkgs/commit/ec2ca148fd46bffc2fd70e817a4068a2cc505ea5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ec2ca148fd46bffc2fd70e817a4068a2cc505ea5..pull/600169/head))
Merge: [`2596117986adb754d4eebc44b82afce123feab46`](https://github.com/NixOS/nixpkgs/commit/2596117986adb754d4eebc44b82afce123feab46)

Logs: https://github.com/Moraxyc/nixpkgs-review-gha/actions/runs/48482822886/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/qzfb8yns90inl27j4dfg230apf5q6y14-cliproxyapi-8.1.20
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/k349k1ym8gziszm9zziza1l4n5pwzx8s-cliproxyapi-8.1.20
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/8m46miqk8f0ga8m5nlsca4gvwrg28bzg-cliproxyapi-8.1.20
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
