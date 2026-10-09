From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apps2samsung: init at 2.8.2
Date: Fri, 09 Oct 2026 21:20:51 +0000
Message-ID: <520288.c6089457623@nixpkgs.nixlore.dev>
In-Reply-To: <520288@nixpkgs.nixlore.dev>
References: <520288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520288#issuecomment-6089457623
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`8d5c5bd`](https://github.com/Defelo/nixpkgs-review-gha/commit/8d5c5bd327a182770c4c97f91d7e5c36455803d4))

Command: `nixpkgs-review pr 520288`
Commit: [`5cc81dbdba79e7cc49449938acc812462548a087`](https://github.com/NixOS/nixpkgs/commit/5cc81dbdba79e7cc49449938acc812462548a087) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5cc81dbdba79e7cc49449938acc812462548a087..pull/520288/head))
Merge: [`746a07b2f63999edcd6de819c70ea71b5172872b`](https://github.com/NixOS/nixpkgs/commit/746a07b2f63999edcd6de819c70ea71b5172872b)

Logs: https://github.com/bachp/nixpkgs-review-gha/actions/runs/37992165169/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://bachp-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    bachp-nixpkgs-review-gha.cachix.org-1:CI/v+Fc0RnhFck42q60eNjzTJ2fp6HglnI75SuE4PeY=
  ' \
  /nix/store/p0bfp8vhkb6hgrbv92y30xi3dcpnw1bl-apps2samsung-2.8.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://bachp-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    bachp-nixpkgs-review-gha.cachix.org-1:CI/v+Fc0RnhFck42q60eNjzTJ2fp6HglnI75SuE4PeY=
  ' \
  /nix/store/gg7339swsi08d8visgf5m2yk4l67x63w-apps2samsung-2.8.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- apps2samsung

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- apps2samsung

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
