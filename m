From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lms: 3.81.0 -> 3.82.0
Date: Fri, 06 Nov 2026 01:02:56 +0000
Message-ID: <583816.c6673792131@nixpkgs.nixlore.dev>
In-Reply-To: <583816@nixpkgs.nixlore.dev>
References: <583816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583816#issuecomment-6673792131
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 583816`
Commit: [`d1a1bc59b6bddd1015bc13de40d52805c1be05d0`](https://github.com/NixOS/nixpkgs/commit/d1a1bc59b6bddd1015bc13de40d52805c1be05d0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d1a1bc59b6bddd1015bc13de40d52805c1be05d0..pull/583816/head))
Merge: [`fece24e803db826fd6194b7eb7ff609f06f69412`](https://github.com/NixOS/nixpkgs/commit/fece24e803db826fd6194b7eb7ff609f06f69412)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42139784882/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/iz2yxy9j4aqhsr7mwl0c3cwr8iraj916-lms-3.82.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9d8vnsvhck0cf219k7wny7hg82ihr1vm-lms-3.82.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- lms

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- lms
