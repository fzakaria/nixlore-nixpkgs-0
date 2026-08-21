From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] usque: 3.0.1 -> 4.2.1
Date: Fri, 21 Aug 2026 06:43:10 +0000
Message-ID: <554941.c5366155415@nixpkgs.nixlore.dev>
In-Reply-To: <554941@nixpkgs.nixlore.dev>
References: <554941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554941#issuecomment-5366155415
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0ab82d`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0ab82d778a1d560a28162740e63d23dad3e546c))

Command: `nixpkgs-review pr 554941`
Commit: [`2cce29fbb1535aa9b01763130fbf6efd78248682`](https://github.com/NixOS/nixpkgs/commit/2cce29fbb1535aa9b01763130fbf6efd78248682) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2cce29fbb1535aa9b01763130fbf6efd78248682..pull/554941/head))
Merge: [`e94d20c98a4516c818b6415a281f10434763ccc3`](https://github.com/NixOS/nixpkgs/commit/e94d20c98a4516c818b6415a281f10434763ccc3)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/32455139045/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/yby6cjvzz0j63dyf3b6chvnmmywg3nws-usque-4.2.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/3j9fk8240am2c4jd2ishnx7mx7i9phd8-usque-4.2.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/d3832r3hayrqwz6wx4wzlzqli6z61906-usque-4.2.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- usque

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- usque

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- usque
