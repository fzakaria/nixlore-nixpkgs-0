From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsh-patina: init at 1.7.0
Date: Mon, 29 Jun 2026 03:21:46 +0000
Message-ID: <530825.c4828662637@nixpkgs.nixlore.dev>
In-Reply-To: <530825@nixpkgs.nixlore.dev>
References: <530825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530825#issuecomment-4828662637
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0a7f1f5`](https://github.com/Defelo/nixpkgs-review-gha/commit/0a7f1f518b85e767ddcd17d7a21a5178335ec954))

Command: `nixpkgs-review pr 530825`
Commit: [`df57414e817ced48bec37d483706e0c7950f8e01`](https://github.com/NixOS/nixpkgs/commit/df57414e817ced48bec37d483706e0c7950f8e01) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/df57414e817ced48bec37d483706e0c7950f8e01..pull/530825/head))
Merge: [`9ac43ca74d0bdab4284311a7bc388f376ebb3f80`](https://github.com/NixOS/nixpkgs/commit/9ac43ca74d0bdab4284311a7bc388f376ebb3f80)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/28346244782/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/jzz69kqlliwngz2y3w70d7h5s8l6nngm-zsh-patina-1.7.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/bhgshnnrysyla0v52rdpfzrsrx5p0mf2-zsh-patina-1.7.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/wyvwm5jp9x9a2ppr1dng2s3lkf54l27f-zsh-patina-1.7.0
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
