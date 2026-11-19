From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ankiAddons.fsrs4anki-helper: 26.06.12-unstable-2026-06-08 -> 26.12.02-unstable-2026-12-02
Date: Thu, 19 Nov 2026 00:24:51 +0000
Message-ID: <589885.c6995732351@nixpkgs.nixlore.dev>
In-Reply-To: <589885@nixpkgs.nixlore.dev>
References: <589885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589885#issuecomment-6995732351
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589885`
Commit: [`81b4754511665a246e67dca25f28ea4c2ade79d4`](https://github.com/NixOS/nixpkgs/commit/81b4754511665a246e67dca25f28ea4c2ade79d4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/81b4754511665a246e67dca25f28ea4c2ade79d4..pull/589885/head))
Merge: [`389fbe761f2b7a41c6b630c1ed4cb9766e4828e8`](https://github.com/NixOS/nixpkgs/commit/389fbe761f2b7a41c6b630c1ed4cb9766e4828e8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44425119246/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pgrvpwxp3sjy2pl4pc5mpgb3zrzgsqrz-anki-addon-fsrs4anki-helper-26.11.10-unstable-2026-11-10
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c9xv1c65rbjz86ycmm3fz4si5nnqnf61-anki-addon-fsrs4anki-helper-26.11.10-unstable-2026-11-10
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ysh0718z6akzcdqv4cb3xra474xdlsp7-anki-addon-fsrs4anki-helper-26.11.10-unstable-2026-11-10
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ankiAddons.fsrs4anki-helper

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ankiAddons.fsrs4anki-helper

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ankiAddons.fsrs4anki-helper
