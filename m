From: "VlaDexa" <VlaDexa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avm: init at 1.0.0
Date: Tue, 02 Jun 2026 21:57:46 +0000
Message-ID: <526548.c4607334033@nixpkgs.nixlore.dev>
In-Reply-To: <526548@nixpkgs.nixlore.dev>
References: <526548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526548#issuecomment-4607334033
X-GitHub-Login: VlaDexa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 526548`
Commit: [`dd411c15993686cbd10a515b3a9f70f6d5f7aca7`](https://github.com/NixOS/nixpkgs/commit/dd411c15993686cbd10a515b3a9f70f6d5f7aca7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dd411c15993686cbd10a515b3a9f70f6d5f7aca7..pull/526548/head))
Merge: [`11a492e0176708aa8b083528ba25852a7f6e3940`](https://github.com/NixOS/nixpkgs/commit/11a492e0176708aa8b083528ba25852a7f6e3940)

Logs: https://github.com/VlaDexa/nixpkgs-review-gha/actions/runs/26849069220

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-526548-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/kigm374xyrfas9zzgjw7ll86i1mrdzy7-avm-1.0.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-526548-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/y72bjfkfvqb2nhk5kvdgapvn4pmnkrqi-avm-1.0.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-526548-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/rpd3g0nvql31xv291mrscy9ja2ancdgm-avm-1.0.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-526548-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/idfxl2xv4pdcwxgaxgg94pi1dw3h46zm-avm-1.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- avm

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- avm

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- avm

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- avm
