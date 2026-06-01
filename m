From: "VlaDexa" <VlaDexa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avm: init at 1.0.0
Date: Mon, 01 Jun 2026 14:55:25 +0000
Message-ID: <526548.c4593770119@nixpkgs.nixlore.dev>
In-Reply-To: <526548@nixpkgs.nixlore.dev>
References: <526548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526548#issuecomment-4593770119
X-GitHub-Login: VlaDexa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 526548`
Commit: [`a53466e5dbb256ca55ffdb0df29a1f9b86ded01e`](https://github.com/NixOS/nixpkgs/commit/a53466e5dbb256ca55ffdb0df29a1f9b86ded01e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a53466e5dbb256ca55ffdb0df29a1f9b86ded01e..pull/526548/head))
Merge: [`a936436a505a5b90785dc9e677ee5a323f5da988`](https://github.com/NixOS/nixpkgs/commit/a936436a505a5b90785dc9e677ee5a323f5da988)

Logs: https://github.com/VlaDexa/nixpkgs-review-gha/actions/runs/26761205150

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-526548-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/3r85aijp32bn14vf9s5813myk1x8q9ly-avm-1.0.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-526548-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/2ixbcma523jzjzwmkfz6y2wv05agz9l5-avm-1.0.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-526548-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/75q64jn7gy3c0h1iv0bmikymi9f5mh8m-avm-1.0.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-526548-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/7nkjw5kb1sfi1zjmbjpsizxbaib5s68h-avm-1.0.0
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
