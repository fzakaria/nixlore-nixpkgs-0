From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koto-ls: 0.16.0 -> 0.16.1
Date: Thu, 31 Jul 2025 12:35:08 +0000
Message-ID: <429832.c3139787475@nixpkgs.nixlore.dev>
In-Reply-To: <429832@nixpkgs.nixlore.dev>
References: <429832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429832#issuecomment-3139787475
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 429832`
Commit: [`340cff7387f68d60a21f104c3325521e6759f3e1`](https://github.com/NixOS/nixpkgs/commit/340cff7387f68d60a21f104c3325521e6759f3e1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/340cff7387f68d60a21f104c3325521e6759f3e1..pull/429832/head))
Merge: [`de68e5f210324f2f82a18a15dc76b907bd141600`](https://github.com/NixOS/nixpkgs/commit/de68e5f210324f2f82a18a15dc76b907bd141600)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/16648903811

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-429832-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/q0p14xpibk6jf88abfs5vlz5jd9wjiqn-koto-ls-0.16.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-429832-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/q7bis7sayz15r2mik8vfsmll6wpmycpj-koto-ls-0.16.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-429832-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/xsskq0jnzdzrwgrm0mqw51498wavyfni-koto-ls-0.16.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- koto-ls

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- koto-ls

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- koto-ls

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- koto-ls
