From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super-productivity: 18.3.0 -> 18.4.4
Date: Tue, 05 May 2026 21:51:22 +0000
Message-ID: <517028.c4383418160@nixpkgs.nixlore.dev>
In-Reply-To: <517028@nixpkgs.nixlore.dev>
References: <517028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517028#issuecomment-4383418160
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 517028`
Commit: [`6a8d9668c1708808acddfad9ce99b678843545f0`](https://github.com/NixOS/nixpkgs/commit/6a8d9668c1708808acddfad9ce99b678843545f0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6a8d9668c1708808acddfad9ce99b678843545f0..pull/517028/head))
Merge: [`1ecc119b4228e007fa95855d116b30820aaaf93f`](https://github.com/NixOS/nixpkgs/commit/1ecc119b4228e007fa95855d116b30820aaaf93f)

Logs: https://github.com/pineapplehunter/nixpkgs-review-gha/actions/runs/25403558572

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-517028-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://niks3-storage.gweb.ihavenojob.work' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  niks3-cache:RW+9UW/AgeDvEawJndPbzNVYQcDPjXA4J23srAi5+sE=
  ' \
  /nix/store/lwlrmh15lg27b01x97ngsvvgjsg2iykz-super-productivity-18.4.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-517028-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://niks3-storage.gweb.ihavenojob.work' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  niks3-cache:RW+9UW/AgeDvEawJndPbzNVYQcDPjXA4J23srAi5+sE=
  ' \
  /nix/store/8iby8hlygmv43ih08dxqma89grv71hnc-super-productivity-18.4.4
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-517028-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://niks3-storage.gweb.ihavenojob.work' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  niks3-cache:RW+9UW/AgeDvEawJndPbzNVYQcDPjXA4J23srAi5+sE=
  ' \
  /nix/store/n2ggx4ym6520slvp6q7cib5xnsmwa4cp-super-productivity-18.4.4
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-517028-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://niks3-storage.gweb.ihavenojob.work' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  niks3-cache:RW+9UW/AgeDvEawJndPbzNVYQcDPjXA4J23srAi5+sE=
  ' \
  /nix/store/vlb4lzld3l0ss5f230ix2i92sdv31ys6-super-productivity-18.4.4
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
