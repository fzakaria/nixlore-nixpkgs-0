From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microsoft-edge: 149.0.4022.80 -> 149.0.4022.98
Date: Thu, 02 Jul 2026 06:33:18 +0000
Message-ID: <537681.c4862858230@nixpkgs.nixlore.dev>
In-Reply-To: <537681@nixpkgs.nixlore.dev>
References: <537681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537681#issuecomment-4862858230
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0a7f1f5`](https://github.com/Defelo/nixpkgs-review-gha/commit/0a7f1f518b85e767ddcd17d7a21a5178335ec954))

Command: `nixpkgs-review pr 537681`
Commit: [`bfde472d0e395e70b0f94792d7637df8eaed84c0`](https://github.com/NixOS/nixpkgs/commit/bfde472d0e395e70b0f94792d7637df8eaed84c0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bfde472d0e395e70b0f94792d7637df8eaed84c0..pull/537681/head))
Merge: [`4dc15950db6d07006bbd08f8ae50932a6f03c5c3`](https://github.com/NixOS/nixpkgs/commit/4dc15950db6d07006bbd08f8ae50932a6f03c5c3)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28570122593/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/3mdxx4ifm85q2j1gvpaw0qaj3bplwrbx-microsoft-edge-149.0.4022.98 \
  /nix/store/pmf4frfgkwjq570pa9mcqla11x1c250m-msedgedriver-149.0.4022.98
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- microsoft-edge
- msedgedriver

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
