From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pysfcgal: init at 2.2.0
Date: Mon, 09 Feb 2026 06:38:09 +0000
Message-ID: <488613.c3869666109@nixpkgs.nixlore.dev>
In-Reply-To: <488613@nixpkgs.nixlore.dev>
References: <488613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488613#issuecomment-3869666109
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 488613`
Commit: [`e7be169d87f20bd7496e83f56b856aaaf1327437`](https://github.com/NixOS/nixpkgs/commit/e7be169d87f20bd7496e83f56b856aaaf1327437) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e7be169d87f20bd7496e83f56b856aaaf1327437..pull/488613/head))
Merge: [`9d848c58ad1f7a64e9c683c7ca9d44bf2c001400`](https://github.com/NixOS/nixpkgs/commit/9d848c58ad1f7a64e9c683c7ca9d44bf2c001400)

Logs: https://github.com/imincik/nixpkgs-review-gha/actions/runs/21814837910

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-488613-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/r5sp9ydh00gmihxbs9xlm3w8qh2rx3vf-python3.13-pysfcgal-2.2.0 \
  /nix/store/p28gjcwa797hn22aws5p3i3hpd0pgciy-python3.13-pysfcgal-2.2.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-488613-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/3vl63nvikv0fwr6dg4y5pqbxrh0agz82-python3.13-pysfcgal-2.2.0 \
  /nix/store/pv44z0fhllf45dbj9wki7zjbz9s087hn-python3.13-pysfcgal-2.2.0-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-488613-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/qlqy5ryhydj2jks3cplkhvh85xlwmy1i-python3.13-pysfcgal-2.2.0 \
  /nix/store/bc9k6mm1j7x1snvl9im2gakjmh72595j-python3.13-pysfcgal-2.2.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-488613-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/bqq3scclfh1cg3hmcqihipfkpw4sr6d3-python3.13-pysfcgal-2.2.0 \
  /nix/store/vh5zrz009fvdgrjgmb5rwjbxwss71r2b-python3.13-pysfcgal-2.2.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.pysfcgal
- python313Packages.pysfcgal.dist

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.pysfcgal
- python313Packages.pysfcgal.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- python313Packages.pysfcgal
- python313Packages.pysfcgal.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- python313Packages.pysfcgal
- python313Packages.pysfcgal.dist
