From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] synapse-admin-etkecc: 0.11.1-etke46 -> 0.11.1-etke47
Date: Wed, 03 Sep 2025 12:44:27 +0000
Message-ID: <439838.c3249101091@nixpkgs.nixlore.dev>
In-Reply-To: <439838@nixpkgs.nixlore.dev>
References: <439838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439838#issuecomment-3249101091
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 439838`
Commit: [`936419471d3a170facdf95cecf8315eb5b59669c`](https://github.com/NixOS/nixpkgs/commit/936419471d3a170facdf95cecf8315eb5b59669c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/936419471d3a170facdf95cecf8315eb5b59669c..pull/439838/head))
Merge: [`7a9adc27b997a5a22f65c8d46e971726e2d2f3f7`](https://github.com/NixOS/nixpkgs/commit/7a9adc27b997a5a22f65c8d46e971726e2d2f3f7)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17433462133

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-439838-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/pqgfzhhvhqa03hkrzka9nqfq1dkviyr9-synapse-admin-etkecc-0.11.1-etke47
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-439838-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/njfv9iyjiwby62a2w7syd13jp233m1xj-synapse-admin-etkecc-0.11.1-etke47
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-439838-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/zixv13kl0z6nvq2b8b95h3i0vzvmgrs9-synapse-admin-etkecc-0.11.1-etke47
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-439838-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/m5cfj7vs2rd1xpip66k3rjyg72mnhgis-synapse-admin-etkecc-0.11.1-etke47
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- synapse-admin-etkecc

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- synapse-admin-etkecc

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- synapse-admin-etkecc

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- synapse-admin-etkecc
