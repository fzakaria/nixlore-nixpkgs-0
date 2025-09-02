From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] petsc: 3.23.5 -> 3.23.6
Date: Tue, 02 Sep 2025 17:31:50 +0000
Message-ID: <439571.c3246219381@nixpkgs.nixlore.dev>
In-Reply-To: <439571@nixpkgs.nixlore.dev>
References: <439571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439571#issuecomment-3246219381
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 439571`
Commit: [`59082c0526a66c2ac9d69f09341e8f7a807e7b62`](https://github.com/NixOS/nixpkgs/commit/59082c0526a66c2ac9d69f09341e8f7a807e7b62) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/59082c0526a66c2ac9d69f09341e8f7a807e7b62..pull/439571/head))
Merge: [`62964a688914f620933b9fe72b2adafb05cbd6ea`](https://github.com/NixOS/nixpkgs/commit/62964a688914f620933b9fe72b2adafb05cbd6ea)

Logs: https://github.com/qbisi/nixpkgs-review-gha/actions/runs/17409925686

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python312Packages.fenics-dolfinx
- python312Packages.fenics-dolfinx.dist

  :white_check_mark: 20 packages built:

- dolfinx
- getdp
- petsc
- pflotran
- precice
- python312Packages.firedrake
- python312Packages.firedrake.dist
- python312Packages.petsc4py
- python312Packages.pyprecice
- python312Packages.pyprecice.dist
- python312Packages.slepc4py
- python313Packages.fenics-dolfinx
- python313Packages.fenics-dolfinx.dist
- python313Packages.firedrake
- python313Packages.firedrake.dist
- python313Packages.petsc4py
- python313Packages.pyprecice
- python313Packages.pyprecice.dist
- python313Packages.slepc4py
- slepc

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python312Packages.fenics-dolfinx
- python312Packages.fenics-dolfinx.dist

  :white_check_mark: 20 packages built:

- dolfinx
- getdp
- petsc
- pflotran
- precice
- python312Packages.firedrake
- python312Packages.firedrake.dist
- python312Packages.petsc4py
- python312Packages.pyprecice
- python312Packages.pyprecice.dist
- python312Packages.slepc4py
- python313Packages.fenics-dolfinx
- python313Packages.fenics-dolfinx.dist
- python313Packages.firedrake
- python313Packages.firedrake.dist
- python313Packages.petsc4py
- python313Packages.pyprecice
- python313Packages.pyprecice.dist
- python313Packages.slepc4py
- slepc

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python312Packages.fenics-dolfinx
- python312Packages.fenics-dolfinx.dist

  :white_check_mark: 19 packages built:

- dolfinx
- petsc
- pflotran
- precice
- python312Packages.firedrake
- python312Packages.firedrake.dist
- python312Packages.petsc4py
- python312Packages.pyprecice
- python312Packages.pyprecice.dist
- python312Packages.slepc4py
- python313Packages.fenics-dolfinx
- python313Packages.fenics-dolfinx.dist
- python313Packages.firedrake
- python313Packages.firedrake.dist
- python313Packages.petsc4py
- python313Packages.pyprecice
- python313Packages.pyprecice.dist
- python313Packages.slepc4py
- slepc
