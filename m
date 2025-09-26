From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clorinde: 1.1.0 -> 1.1.1
Date: Fri, 26 Sep 2025 18:20:58 +0000
Message-ID: <446416.c3339934437@nixpkgs.nixlore.dev>
In-Reply-To: <446416@nixpkgs.nixlore.dev>
References: <446416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446416#issuecomment-3339934437
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 446416`
Commit: [`3e4e2d36fd551039dbec80caad772ddd6155e7f9`](https://github.com/NixOS/nixpkgs/commit/3e4e2d36fd551039dbec80caad772ddd6155e7f9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3e4e2d36fd551039dbec80caad772ddd6155e7f9..pull/446416/head))
Merge: [`f8b061555efd9c22a987bff25fdae07bab98fbd1`](https://github.com/NixOS/nixpkgs/commit/f8b061555efd9c22a987bff25fdae07bab98fbd1)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/18045594604

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-446416-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/sv271s6schisdi6krr8ddbz5y02xfpwr-clorinde-1.1.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-446416-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/dysv40ny9705yhagx9s2wvi5h1gxi8mg-clorinde-1.1.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-446416-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/as88i96z6vxr34jws1268sx55fmpbjml-clorinde-1.1.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-446416-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/m5gclknz7qjh8bh44h7db6fxbw7rpnm9-clorinde-1.1.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- clorinde

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- clorinde

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- clorinde

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- clorinde
