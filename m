From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super-productivity: 18.12.0 -> 18.12.1
Date: Tue, 23 Jun 2026 02:59:09 +0000
Message-ID: <534306.c4775184847@nixpkgs.nixlore.dev>
In-Reply-To: <534306@nixpkgs.nixlore.dev>
References: <534306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534306#issuecomment-4775184847
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result for [#534306](https://github.com/NixOS/nixpkgs/pull/534306)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`2fed4d6`](https://github.com/Defelo/nixpkgs-review-gha/commit/2fed4d6cd1815cd0925e42203748f6989b81fa14))

Command: `nixpkgs-review pr 534306`
Commit: [`127e5842798a40c00c5244af4e5963c1a409981c`](https://github.com/NixOS/nixpkgs/commit/127e5842798a40c00c5244af4e5963c1a409981c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/127e5842798a40c00c5244af4e5963c1a409981c..pull/534306/head))
Merge: [`520993163767759c4f1782dd1573b714c6308651`](https://github.com/NixOS/nixpkgs/commit/520993163767759c4f1782dd1573b714c6308651)

Logs: https://github.com/pineapplehunter/nixpkgs-review-gha/actions/runs/27997806011/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://niks3-storage.gweb.ihavenojob.work' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    niks3-cache:RW+9UW/AgeDvEawJndPbzNVYQcDPjXA4J23srAi5+sE=
  ' \
  /nix/store/p7ybn28c22j3sj2fgmqflchma27lx3sh-super-productivity-18.12.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://niks3-storage.gweb.ihavenojob.work' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    niks3-cache:RW+9UW/AgeDvEawJndPbzNVYQcDPjXA4J23srAi5+sE=
  ' \
  /nix/store/7gn6vwjhpjsb4x3dp0vhrcb9ds8nwsi9-super-productivity-18.12.1
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://niks3-storage.gweb.ihavenojob.work' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    niks3-cache:RW+9UW/AgeDvEawJndPbzNVYQcDPjXA4J23srAi5+sE=
  ' \
  /nix/store/m9ijx8psp8a1ypxc54hd9a7fdh9fz2jp-super-productivity-18.12.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://niks3-storage.gweb.ihavenojob.work' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    niks3-cache:RW+9UW/AgeDvEawJndPbzNVYQcDPjXA4J23srAi5+sE=
  ' \
  /nix/store/by7mgqzdpmfkjy939d8vn5m96sqq5wkj-super-productivity-18.12.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- super-productivity

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- super-productivity

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- super-productivity

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- super-productivity
