From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsolv: 0.7.36 -> 0.7.37
Date: Sun, 24 May 2026 12:54:36 +0000
Message-ID: <522674.c4528724861@nixpkgs.nixlore.dev>
In-Reply-To: <522674@nixpkgs.nixlore.dev>
References: <522674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522674#issuecomment-4528724861
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 522674`
Commit: [`82679a6d3f3c4fb869fffb73d6340d428bff81a3`](https://github.com/NixOS/nixpkgs/commit/82679a6d3f3c4fb869fffb73d6340d428bff81a3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/82679a6d3f3c4fb869fffb73d6340d428bff81a3..pull/522674/head))
Merge: [`f71b222089f48f8dfcf803ef98fbd28d7dba5705`](https://github.com/NixOS/nixpkgs/commit/f71b222089f48f8dfcf803ef98fbd28d7dba5705)

Logs: https://github.com/Hythera/nixpkgs-review-gha/actions/runs/26345172675

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.conda
- python313Packages.conda.dist
- python314Packages.conda
- python314Packages.conda.dist

  :white_check_mark: 37 packages built:

- dnf-plugins-core (python313Packages.dnf-plugins-core)
- dnf-plugins-core.man (python313Packages.dnf-plugins-core.man)
- dnf4
- dnf4.man
- dnf4.py
- dnf5
- dnf5.man
- libdnf
- libdnf.dev
- libdnf.py (python313Packages.libdnf, python313Packages.libdnf.dev, python313Packages.libdnf.py)
- libmamba
- libsolv
- mamba-cpp
- microdnf
- micromamba
- python313Packages.conda-libmamba-solver
- python313Packages.conda-libmamba-solver.dist
- python313Packages.dnf4
- python313Packages.dnf4.man
- python313Packages.dnf4.py
- python313Packages.libmambapy
- python313Packages.libmambapy.dist
- python314Packages.conda-libmamba-solver
- python314Packages.conda-libmamba-solver.dist
- python314Packages.dnf-plugins-core
- python314Packages.dnf-plugins-core.man
- python314Packages.dnf4
- python314Packages.dnf4.man
- python314Packages.dnf4.py
- python314Packages.libdnf (python314Packages.libdnf.dev, python314Packages.libdnf.py)
- python314Packages.libmambapy
- python314Packages.libmambapy.dist
- rpm-ostree
- rpm-ostree.dev
- rpm-ostree.devdoc
- rpm-ostree.man
- tdnf

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python313Packages.conda
- python313Packages.conda.dist
- python314Packages.conda
- python314Packages.conda.dist

  :white_check_mark: 37 packages built:

- dnf-plugins-core (python313Packages.dnf-plugins-core)
- dnf-plugins-core.man (python313Packages.dnf-plugins-core.man)
- dnf4
- dnf4.man
- dnf4.py
- dnf5
- dnf5.man
- libdnf
- libdnf.dev
- libdnf.py (python313Packages.libdnf, python313Packages.libdnf.dev, python313Packages.libdnf.py)
- libmamba
- libsolv
- mamba-cpp
- microdnf
- micromamba
- python313Packages.conda-libmamba-solver
- python313Packages.conda-libmamba-solver.dist
- python313Packages.dnf4
- python313Packages.dnf4.man
- python313Packages.dnf4.py
- python313Packages.libmambapy
- python313Packages.libmambapy.dist
- python314Packages.conda-libmamba-solver
- python314Packages.conda-libmamba-solver.dist
- python314Packages.dnf-plugins-core
- python314Packages.dnf-plugins-core.man
- python314Packages.dnf4
- python314Packages.dnf4.man
- python314Packages.dnf4.py
- python314Packages.libdnf (python314Packages.libdnf.dev, python314Packages.libdnf.py)
- python314Packages.libmambapy
- python314Packages.libmambapy.dist
- rpm-ostree
- rpm-ostree.dev
- rpm-ostree.devdoc
- rpm-ostree.man
- tdnf

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.conda
- python313Packages.conda.dist
- python314Packages.conda
- python314Packages.conda.dist

  :white_check_mark: 13 packages built:

- fido2-manage
- libmamba
- libsolv
- mamba-cpp
- micromamba
- python313Packages.conda-libmamba-solver
- python313Packages.conda-libmamba-solver.dist
- python313Packages.libmambapy
- python313Packages.libmambapy.dist
- python314Packages.conda-libmamba-solver
- python314Packages.conda-libmamba-solver.dist
- python314Packages.libmambapy
- python314Packages.libmambapy.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.conda
- python313Packages.conda.dist
- python314Packages.conda
- python314Packages.conda.dist

  :white_check_mark: 13 packages built:

- fido2-manage
- libmamba
- libsolv
- mamba-cpp
- micromamba
- python313Packages.conda-libmamba-solver
- python313Packages.conda-libmamba-solver.dist
- python313Packages.libmambapy
- python313Packages.libmambapy.dist
- python314Packages.conda-libmamba-solver
- python314Packages.conda-libmamba-solver.dist
- python314Packages.libmambapy
- python314Packages.libmambapy.dist
