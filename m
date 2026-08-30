From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] readest: 0.12.1 -> 0.12.8
Date: Sun, 30 Aug 2026 20:11:01 +0000
Message-ID: <557495.c5470988861@nixpkgs.nixlore.dev>
In-Reply-To: <557495@nixpkgs.nixlore.dev>
References: <557495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557495#issuecomment-5470988861
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#557495](https://github.com/NixOS/nixpkgs/pull/557495)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 557495`
Commit: [`d850bebe130f95b2d411f8322b5b29c427feaad4`](https://github.com/NixOS/nixpkgs/commit/d850bebe130f95b2d411f8322b5b29c427feaad4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d850bebe130f95b2d411f8322b5b29c427feaad4..pull/557495/head))
Merge: [`fbf27f72260a550fea2c20d561c9611ae38914a2`](https://github.com/NixOS/nixpkgs/commit/fbf27f72260a550fea2c20d561c9611ae38914a2)

Logs: https://github.com/eljamm/nixpkgs-review-gha/actions/runs/33267504437

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-557495-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://eljamm-untrusted.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  eljamm-untrusted.cachix.org-1:SwaioIF3bHK/3aboi29Xe7hAIVuJZsLEd5AGEXSqbLM=
  ' \
  /nix/store/mczy2n493gsagiiv0cbi61004j0580cb-readest-0.12.6
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-557495-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://eljamm-untrusted.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  eljamm-untrusted.cachix.org-1:SwaioIF3bHK/3aboi29Xe7hAIVuJZsLEd5AGEXSqbLM=
  ' \
  /nix/store/g4v54g9agll5g27xc10as1zlcc092kqa-readest-0.12.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- readest

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- readest
