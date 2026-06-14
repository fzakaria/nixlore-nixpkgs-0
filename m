From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsh-patina: init at 1.7.0
Date: Sun, 14 Jun 2026 07:28:06 +0000
Message-ID: <530825.c4701046756@nixpkgs.nixlore.dev>
In-Reply-To: <530825@nixpkgs.nixlore.dev>
References: <530825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530825#issuecomment-4701046756
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 530825`
Commit: [`771f5b077f8d151694833840fab516fe73327a99`](https://github.com/NixOS/nixpkgs/commit/771f5b077f8d151694833840fab516fe73327a99) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/771f5b077f8d151694833840fab516fe73327a99..pull/530825/head))
Merge: [`afd93c935ed4bc02d44a9af34320b24729cbcbe7`](https://github.com/NixOS/nixpkgs/commit/afd93c935ed4bc02d44a9af34320b24729cbcbe7)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/27491744983/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/4ckf86fj459xq9jcx772c2p5bss0cp4a-zsh-patina-1.7.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/ar810dxd98m9phwbiidndzm6qqbk959a-zsh-patina-1.7.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/ankhykhankx05qmamyg0xhcldk5gi01b-zsh-patina-1.7.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- zsh-patina

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- zsh-patina

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- zsh-patina
