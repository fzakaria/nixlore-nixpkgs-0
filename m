From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprmon: 0.0.14 -> 0.0.15
Date: Sat, 18 Apr 2026 10:36:08 +0000
Message-ID: <511126.r4134194554@nixpkgs.nixlore.dev>
In-Reply-To: <511126@nixpkgs.nixlore.dev>
References: <511126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511126#pullrequestreview-4134194554
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result for [#511126](https://github.com/NixOS/nixpkgs/pull/511126)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 511126`
Commit: [`f2530d3e397e5aa1bc8a92f10048581adad07ed5`](https://github.com/NixOS/nixpkgs/commit/f2530d3e397e5aa1bc8a92f10048581adad07ed5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f2530d3e397e5aa1bc8a92f10048581adad07ed5..pull/511126/head))
Merge: [`a8c1af192d073a5699c2854bd2af1b33046fee57`](https://github.com/NixOS/nixpkgs/commit/a8c1af192d073a5699c2854bd2af1b33046fee57)

Logs: https://github.com/eljamm/nixpkgs-review-gha/actions/runs/24602792033

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-511126-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://eljamm-untrusted.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  eljamm-untrusted.cachix.org-1:SwaioIF3bHK/3aboi29Xe7hAIVuJZsLEd5AGEXSqbLM=
  ' \
  /nix/store/m7yvpzsrlb1pdn41f71r3f65lf2gck1m-hyprmon-0.0.15
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-511126-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://eljamm-untrusted.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  eljamm-untrusted.cachix.org-1:SwaioIF3bHK/3aboi29Xe7hAIVuJZsLEd5AGEXSqbLM=
  ' \
  /nix/store/8i9ls3wi0ksb884gn7y06nf909azvlga-hyprmon-0.0.15
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- hyprmon

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- hyprmon

Reviewed-by: eljamm <eljamm@users.noreply.github.com>
