From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hmcl: 3.15.3 -> 3.16.2
Date: Thu, 23 Jul 2026 01:20:25 +0000
Message-ID: <544737.c5053286346@nixpkgs.nixlore.dev>
In-Reply-To: <544737@nixpkgs.nixlore.dev>
References: <544737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544737#issuecomment-5053286346
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`def992f`](https://github.com/Defelo/nixpkgs-review-gha/commit/def992fc38d6c7fc93598c8af7c0ab519b547460))

Command: `nixpkgs-review pr 544737`
Commit: [`6e3f8c5fd1f0b5b9c1be07527e744d0cb8d1439f`](https://github.com/NixOS/nixpkgs/commit/6e3f8c5fd1f0b5b9c1be07527e744d0cb8d1439f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6e3f8c5fd1f0b5b9c1be07527e744d0cb8d1439f..pull/544737/head))
Merge: [`ff9958aea106563fcfbbd8b493e6d26d1bd5b1da`](https://github.com/NixOS/nixpkgs/commit/ff9958aea106563fcfbbd8b493e6d26d1bd5b1da)

Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/29971267092/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/9zfmsndmz4gd362297655sf9wblklgf1-hmcl-3.16.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/cdkyz3kz2c05vx318xmx603km46i16s9-hmcl-3.16.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/mq4hglbz7l16h7fj6bxs67sc8zfkjjvl-hmcl-3.16.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- hmcl

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- hmcl

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- hmcl
