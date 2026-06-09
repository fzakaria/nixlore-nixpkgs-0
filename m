From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aiken: 1.1.21 -> 1.1.22
Date: Tue, 09 Jun 2026 14:13:00 +0000
Message-ID: <520531.c4660655881@nixpkgs.nixlore.dev>
In-Reply-To: <520531@nixpkgs.nixlore.dev>
References: <520531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520531#issuecomment-4660655881
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`04076f7`](https://github.com/Defelo/nixpkgs-review-gha/commit/04076f7df04b66831d730e9cb4f24e1664b6cb76))

Command: `nixpkgs-review pr 520531`
Commit: [`92befa42b6f0fe3291b76814a1667df54f2b08f3`](https://github.com/NixOS/nixpkgs/commit/92befa42b6f0fe3291b76814a1667df54f2b08f3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/92befa42b6f0fe3291b76814a1667df54f2b08f3..pull/520531/head))
Merge: [`90c16f8bc31b08ab304297aca489a18ba20895f9`](https://github.com/NixOS/nixpkgs/commit/90c16f8bc31b08ab304297aca489a18ba20895f9)

Logs: https://github.com/aciceri/nixpkgs-review-gha/actions/runs/27211205300

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/hh7qk1yb5lyhgrzw0bbqlrkqmbf07fra-aiken-1.1.22
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/80vrkyxgb8v8pacmmmjy184j3xgdrsni-aiken-1.1.22
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/l8yaqrlng9ay6fhs59237q081rqiv5nf-aiken-1.1.22
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/niapb6266nm9pz7l776i2q5s5kjbi8f4-aiken-1.1.22
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- aiken

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- aiken

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- aiken

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- aiken
