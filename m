From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptomator: 1.19.2 -> 1.19.6
Date: Thu, 22 Oct 2026 14:23:13 +0000
Message-ID: <548135.c6343125345@nixpkgs.nixlore.dev>
In-Reply-To: <548135@nixpkgs.nixlore.dev>
References: <548135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548135#issuecomment-6343125345
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`710407f`](https://github.com/Defelo/nixpkgs-review-gha/commit/710407fbaaed51d3233a28a8358434bad7e60d43))

Command: `nixpkgs-review pr 548135`
Commit: [`ccf1e38efbfb078d4b5fbb4b87073edbd2496681`](https://github.com/NixOS/nixpkgs/commit/ccf1e38efbfb078d4b5fbb4b87073edbd2496681) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ccf1e38efbfb078d4b5fbb4b87073edbd2496681..pull/548135/head))
Merge: [`9cac22f07f9a0c578f72e2b8009369274babc0e8`](https://github.com/NixOS/nixpkgs/commit/9cac22f07f9a0c578f72e2b8009369274babc0e8)

Logs: https://github.com/bachp/nixpkgs-review-gha/actions/runs/39794576282/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://bachp-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    bachp-nixpkgs-review-gha.cachix.org-1:CI/v+Fc0RnhFck42q60eNjzTJ2fp6HglnI75SuE4PeY=
  ' \
  /nix/store/2c57rmfc85x688q3hn2r289j8hvaif16-cryptomator-1.19.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cryptomator

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
