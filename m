From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiftformat: 0.61.0 -> 0.61.1
Date: Sat, 16 May 2026 10:55:54 +0000
Message-ID: <515178.c4466636278@nixpkgs.nixlore.dev>
In-Reply-To: <515178@nixpkgs.nixlore.dev>
References: <515178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515178#issuecomment-4466636278
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 515178`
Commit: [`b82095c3bd81eb98673d0223101c9d4e77ef586e`](https://github.com/NixOS/nixpkgs/commit/b82095c3bd81eb98673d0223101c9d4e77ef586e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b82095c3bd81eb98673d0223101c9d4e77ef586e..pull/515178/head))
Merge: [`ad0543552a277ee4c92a3cd2c51b3f7836ed36fb`](https://github.com/NixOS/nixpkgs/commit/ad0543552a277ee4c92a3cd2c51b3f7836ed36fb)

Logs: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/25959971307

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-515178-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/sa0h9pn0dxk9p4vl9kwffvm958swpbi1-swiftformat-0.61.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-515178-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/bk0lxf5c0adwmvpjr9qb7dlla1pc25j2-swiftformat-0.61.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-515178-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/3qs60ybi96wq985g4dbh1av9xhkj1snh-swiftformat-0.61.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-515178-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/67cqcc4nhhsig37ddsqr1sm5icbmkr9q-swiftformat-0.61.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- swiftformat

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- swiftformat

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- swiftformat

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- swiftformat
