From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asccli: 1.5.0 -> 1.5.4
Date: Fri, 29 May 2026 06:46:39 +0000
Message-ID: <524945.c4571671681@nixpkgs.nixlore.dev>
In-Reply-To: <524945@nixpkgs.nixlore.dev>
References: <524945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524945#issuecomment-4571671681
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 524945`
Commit: [`15d7586348727393e90f3573a59fb65ae34e2e22`](https://github.com/NixOS/nixpkgs/commit/15d7586348727393e90f3573a59fb65ae34e2e22) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/15d7586348727393e90f3573a59fb65ae34e2e22..pull/524945/head))
Merge: [`d5adb902d79a53522067f8cf718de03fb824a90e`](https://github.com/NixOS/nixpkgs/commit/d5adb902d79a53522067f8cf718de03fb824a90e)

Logs: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/26621540788

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-524945-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/jnfjrk23izwcz65agzz8ip78irhn4agl-asccli-1.5.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-524945-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/iv171zzs14ijhz159z752cdc9v3cqink-asccli-1.5.4
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-524945-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/0lwkch2h6mmpglaasll6yswsvinq3izc-asccli-1.5.4
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-524945-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/mrb295b8y693fizyvd3ssfcyhzqcch0q-asccli-1.5.4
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
