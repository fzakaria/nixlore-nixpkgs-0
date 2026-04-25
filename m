From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unxip: init at 3.3
Date: Sat, 25 Apr 2026 17:25:16 +0000
Message-ID: <509238.c4320164709@nixpkgs.nixlore.dev>
In-Reply-To: <509238@nixpkgs.nixlore.dev>
References: <509238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509238#issuecomment-4320164709
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 509238`
Commit: [`2335c17989c7f4477948b04d92f738f287a9d9c0`](https://github.com/NixOS/nixpkgs/commit/2335c17989c7f4477948b04d92f738f287a9d9c0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2335c17989c7f4477948b04d92f738f287a9d9c0..pull/509238/head))
Merge: [`187e3f97465d6e77909d4fd2696824e77c48942d`](https://github.com/NixOS/nixpkgs/commit/187e3f97465d6e77909d4fd2696824e77c48942d)

Logs: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/24936281524

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-509238-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/792r8niym8f826j926i3r43ljhx2mv8r-unxip-3.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-509238-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/1pcnzvnc39h8dk74880h3h4i4lwrghn3-unxip-3.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-509238-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/w43f7m74bggkm8jd3921salf0sq0x8vj-unxip-3.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-509238-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/flnlkkz6wdpk9ypfyp1j2rn2z2bprzq5-unxip-3.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- unxip

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- unxip

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- unxip

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- unxip
