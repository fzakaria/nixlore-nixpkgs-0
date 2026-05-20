From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] updxy: init at 1.0-25.2
Date: Wed, 20 May 2026 21:30:43 +0000
Message-ID: <521609.c4502806469@nixpkgs.nixlore.dev>
In-Reply-To: <521609@nixpkgs.nixlore.dev>
References: <521609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521609#issuecomment-4502806469
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 521609`
Commit: [`23fbe2851582a270094c830e4f93998c93d110c5`](https://github.com/NixOS/nixpkgs/commit/23fbe2851582a270094c830e4f93998c93d110c5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/23fbe2851582a270094c830e4f93998c93d110c5..pull/521609/head))
Merge: [`db134385f9dc76875a0486278a495ecc6aaf7235`](https://github.com/NixOS/nixpkgs/commit/db134385f9dc76875a0486278a495ecc6aaf7235)

Logs: https://github.com/bachp/nixpkgs-review-gha/actions/runs/26190925086

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-521609-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://bachp-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  bachp-nixpkgs-review-gha.cachix.org-1:CI/v+Fc0RnhFck42q60eNjzTJ2fp6HglnI75SuE4PeY=
  ' \
  /nix/store/pvy7680ra8z5a36xlknrcykcim0i946g-udpxy-1.0-25.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-521609-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://bachp-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  bachp-nixpkgs-review-gha.cachix.org-1:CI/v+Fc0RnhFck42q60eNjzTJ2fp6HglnI75SuE4PeY=
  ' \
  /nix/store/f0hfh9hv53nhs4d7vzz07g2l8z1vqyqg-udpxy-1.0-25.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- udpxy

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- udpxy

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
