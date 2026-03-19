From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dn42-registry-wizard: init at 0.4.17
Date: Thu, 19 Mar 2026 14:46:11 +0000
Message-ID: <501323.c4090660103@nixpkgs.nixlore.dev>
In-Reply-To: <501323@nixpkgs.nixlore.dev>
References: <501323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501323#issuecomment-4090660103
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 501323`
Commit: [`3c4b71ea84d39d8dfb5b6f8dce1ad334d71a179e`](https://github.com/NixOS/nixpkgs/commit/3c4b71ea84d39d8dfb5b6f8dce1ad334d71a179e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3c4b71ea84d39d8dfb5b6f8dce1ad334d71a179e..pull/501323/head))
Merge: [`413ad41b34b1d98322b7477a663cc9cd93b7d286`](https://github.com/NixOS/nixpkgs/commit/413ad41b34b1d98322b7477a663cc9cd93b7d286)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/23300218670

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-501323-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/rxrxc3ihwl9hmihrwqr687nd11a9z5jl-dn42-registry-wizard-0.4.17
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-501323-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/rl4cdnyxavg9dy7698n0vdayih3dypxa-dn42-registry-wizard-0.4.17
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-501323-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/w7lg6bv18bgnwg2pvy0nfnbzlk6dl6pq-dn42-registry-wizard-0.4.17
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dn42-registry-wizard

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- dn42-registry-wizard

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- dn42-registry-wizard
