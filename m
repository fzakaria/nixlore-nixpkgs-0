From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leetgpu: init at 1.2.0
Date: Tue, 09 Jun 2026 00:30:55 +0000
Message-ID: <529713.c4654830640@nixpkgs.nixlore.dev>
In-Reply-To: <529713@nixpkgs.nixlore.dev>
References: <529713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529713#issuecomment-4654830640
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 529713`
Commit: [`cec3ba95805b08b751043f91deac1a8ee985977e`](https://github.com/NixOS/nixpkgs/commit/cec3ba95805b08b751043f91deac1a8ee985977e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cec3ba95805b08b751043f91deac1a8ee985977e..pull/529713/head))
Merge: [`51e25ba7eab2277092ea2608529fd6a9887fe84a`](https://github.com/NixOS/nixpkgs/commit/51e25ba7eab2277092ea2608529fd6a9887fe84a)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/27175729801

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-529713-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/s4dqnixbnrpag4v715fz8fymbylkwyk0-leetgpu-1.2.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-529713-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/j1l0jmbyx2652lr45pvd6lngc64qd1di-leetgpu-1.2.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-529713-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/mx6ml1nn82jr20c0jd6yxizpyzn2fyaz-leetgpu-1.2.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-529713-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/xpj1w6y145xdz03hkqlqyx76b2s8ssqc-leetgpu-1.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- leetgpu

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- leetgpu

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- leetgpu

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- leetgpu
