From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proksi: 0.6.0 -> 0.6.1
Date: Sun, 20 Jul 2025 08:09:12 +0000
Message-ID: <426846.c3094219674@nixpkgs.nixlore.dev>
In-Reply-To: <426846@nixpkgs.nixlore.dev>
References: <426846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426846#issuecomment-3094219674
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 426846`
Commit: [`98bd9dfc8e12e44c745c65daa5358b828a1581fa`](https://github.com/NixOS/nixpkgs/commit/98bd9dfc8e12e44c745c65daa5358b828a1581fa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/98bd9dfc8e12e44c745c65daa5358b828a1581fa..pull/426846/head))
Merge: [`92f57437120cab2cb737e87c1b6ae463e49d232d`](https://github.com/NixOS/nixpkgs/commit/92f57437120cab2cb737e87c1b6ae463e49d232d)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/16397581559

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-426846-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/26l3yxg3rb4lryx71i5rkbj9kynn6zwc-proksi-0.6.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-426846-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/pj5xfvpbfmlf8lw355c2dskgvw2s3qb0-proksi-0.6.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-426846-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/afw8brl95vqkj6zfxd2biawrzvphfzk7-proksi-0.6.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- proksi

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- proksi

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- proksi

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- proksi
