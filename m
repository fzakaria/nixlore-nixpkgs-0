From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-job: init at 0.3.0
Date: Fri, 29 Aug 2025 20:48:51 +0000
Message-ID: <438378.c3238240615@nixpkgs.nixlore.dev>
In-Reply-To: <438378@nixpkgs.nixlore.dev>
References: <438378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438378#issuecomment-3238240615
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 438378`
Commit: [`5dc9b60fb9250432030a1701ab2e54357e516b56`](https://github.com/NixOS/nixpkgs/commit/5dc9b60fb9250432030a1701ab2e54357e516b56) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5dc9b60fb9250432030a1701ab2e54357e516b56..pull/438378/head))
Merge: [`39fb1a83a0d69ad3cb0b305687e0b6f738746947`](https://github.com/NixOS/nixpkgs/commit/39fb1a83a0d69ad3cb0b305687e0b6f738746947)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17333653083

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-438378-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/rf3c1pcvbj7ac3yb26vz3i58rg1rnkls-radicle-job-0.3.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-438378-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/jv3gf6vkgbrkm4xpdg14qx2xvhy62yj3-radicle-job-0.3.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-438378-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/v72icmx7vrwwwrlnpanazvq6dpicp4vh-radicle-job-0.3.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-438378-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/akix6vib93a2nw7r99v3xq6a3w078wfx-radicle-job-0.3.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- radicle-job

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- radicle-job

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- radicle-job

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- radicle-job
