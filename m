From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asccli: 1.2.7 -> 1.4.0
Date: Mon, 11 May 2026 14:09:29 +0000
Message-ID: <518915.c4421479051@nixpkgs.nixlore.dev>
In-Reply-To: <518915@nixpkgs.nixlore.dev>
References: <518915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518915#issuecomment-4421479051
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 518915`
Commit: [`35f6581b5d8b0fc38f7d8d0b568e645afed0c9a4`](https://github.com/NixOS/nixpkgs/commit/35f6581b5d8b0fc38f7d8d0b568e645afed0c9a4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/35f6581b5d8b0fc38f7d8d0b568e645afed0c9a4..pull/518915/head))
Merge: [`254f944f42b1d0124db482be9a3d68dff65fc290`](https://github.com/NixOS/nixpkgs/commit/254f944f42b1d0124db482be9a3d68dff65fc290)

Logs: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/25673703289

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-518915-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/7vx7nlb0a7vydl1djczz96zrk869ypan-asccli-1.4.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-518915-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/m0kk2kyrq5gd7y3gw37csa70r0sbibfs-asccli-1.4.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-518915-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/syrvdic1kl5gshd7i8c4hn618fj86wf7-asccli-1.4.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-518915-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/pqj52dfld6qk1sslgc11fa4cc7zcn9hf-asccli-1.4.0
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
