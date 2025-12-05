From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clorinde: 1.1.1 -> 1.2.0
Date: Fri, 05 Dec 2025 06:24:43 +0000
Message-ID: <468016.c3615482804@nixpkgs.nixlore.dev>
In-Reply-To: <468016@nixpkgs.nixlore.dev>
References: <468016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468016#issuecomment-3615482804
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 468016`
Commit: [`12b85d73ef612d901bd4ec9a0c30e28daaf00dba`](https://github.com/NixOS/nixpkgs/commit/12b85d73ef612d901bd4ec9a0c30e28daaf00dba) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/12b85d73ef612d901bd4ec9a0c30e28daaf00dba..pull/468016/head))
Merge: [`24356a954a403183b47616f4bcceccef6b38e940`](https://github.com/NixOS/nixpkgs/commit/24356a954a403183b47616f4bcceccef6b38e940)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/19954402979

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-468016-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/5ji8lh26dnnxza538kd48ksv6jkcx9pg-clorinde-1.2.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-468016-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/yx01nq4b824gx85i362j3knrgz3nrs08-clorinde-1.2.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-468016-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/vf2hr5vq3v9msvax5q5cmz3an97gvz4m-clorinde-1.2.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-468016-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/kp4yfy28fk7mp97h6jqz60wn3n7sn77v-clorinde-1.2.0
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
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- clorinde

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- clorinde
