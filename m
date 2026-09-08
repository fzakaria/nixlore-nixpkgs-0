From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] readest: 0.12.1 -> 0.12.8
Date: Tue, 08 Sep 2026 12:06:11 +0000
Message-ID: <557495.c5584860640@nixpkgs.nixlore.dev>
In-Reply-To: <557495@nixpkgs.nixlore.dev>
References: <557495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557495#issuecomment-5584860640
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#557495](https://github.com/NixOS/nixpkgs/pull/557495)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 557495`
Commit: [`8923dec2799af1cd5c31a6eaac8ea94ba8db149c`](https://github.com/NixOS/nixpkgs/commit/8923dec2799af1cd5c31a6eaac8ea94ba8db149c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8923dec2799af1cd5c31a6eaac8ea94ba8db149c..pull/557495/head))
Merge: [`5b7d19ede02635eaa3dac73e27e7bc2583c31e65`](https://github.com/NixOS/nixpkgs/commit/5b7d19ede02635eaa3dac73e27e7bc2583c31e65)

Logs: https://github.com/eljamm/nixpkgs-review-gha/actions/runs/34193477948

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-557495-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://eljamm-untrusted.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  eljamm-untrusted.cachix.org-1:SwaioIF3bHK/3aboi29Xe7hAIVuJZsLEd5AGEXSqbLM=
  ' \
  /nix/store/mhzl7livb5sx2nywd9bdqqwvz803vcq7-readest-0.12.8
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-557495-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://eljamm-untrusted.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  eljamm-untrusted.cachix.org-1:SwaioIF3bHK/3aboi29Xe7hAIVuJZsLEd5AGEXSqbLM=
  ' \
  /nix/store/mlda96ylac9pl67fl27q77si65yinxr0-readest-0.12.8
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- readest

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- readest
