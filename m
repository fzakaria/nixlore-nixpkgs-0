From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] betterdisplay: 4.2.3 -> 4.3.4
Date: Fri, 29 May 2026 06:45:23 +0000
Message-ID: <525414.c4571661149@nixpkgs.nixlore.dev>
In-Reply-To: <525414@nixpkgs.nixlore.dev>
References: <525414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525414#issuecomment-4571661149
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 525414`
Commit: [`a6f4550630380936e018f1408f90897eb2620f54`](https://github.com/NixOS/nixpkgs/commit/a6f4550630380936e018f1408f90897eb2620f54) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a6f4550630380936e018f1408f90897eb2620f54..pull/525414/head))
Merge: [`54e1f90534f42d031315aff4bf34f30c57e77f1b`](https://github.com/NixOS/nixpkgs/commit/54e1f90534f42d031315aff4bf34f30c57e77f1b)

Logs: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/26622398224

Download packages from cache:

- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-525414-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/ykksk1yvxglwawm3hgc7x4iknpn3wzx5-betterdisplay-4.3.4
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-525414-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/clanv4z26j6wvl171a08pkr358rx6b4i-betterdisplay-4.3.4
```
---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- betterdisplay

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- betterdisplay
