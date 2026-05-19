From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asccli: 1.4.0 -> 1.5.0
Date: Tue, 19 May 2026 11:41:57 +0000
Message-ID: <521868.c4487371279@nixpkgs.nixlore.dev>
In-Reply-To: <521868@nixpkgs.nixlore.dev>
References: <521868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521868#issuecomment-4487371279
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 521868`
Commit: [`6212403c0e8aa4d79d16c98992dee787bfe58419`](https://github.com/NixOS/nixpkgs/commit/6212403c0e8aa4d79d16c98992dee787bfe58419) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6212403c0e8aa4d79d16c98992dee787bfe58419..pull/521868/head))
Merge: [`66669ce69b8dee883e899be84b6c6250ec66e072`](https://github.com/NixOS/nixpkgs/commit/66669ce69b8dee883e899be84b6c6250ec66e072)

Logs: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/26093258033

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-521868-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/x0dzb07bk7rjdsw5dq97lfsx50gi378v-asccli-1.5.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-521868-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/cf8yc1ssi377p8pj8y7h8d1wb56hdlxg-asccli-1.5.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-521868-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/a8yb6zhmn26ch4kapazyd52dfi2ar3x1-asccli-1.5.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-521868-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/rn7fdgy9z4i5z30nqgbfqgbbrx5wrq10-asccli-1.5.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- asccli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- asccli

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- asccli

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- asccli
