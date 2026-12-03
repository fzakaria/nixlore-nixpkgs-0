From: "grahamnorris" <grahamnorris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpiCheckPhaseHook: don't clobber $version with mpichversion output
Date: Thu, 03 Dec 2026 02:38:10 +0000
Message-ID: <596668.c7365689594@nixpkgs.nixlore.dev>
In-Reply-To: <596668@nixpkgs.nixlore.dev>
References: <596668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596668#issuecomment-7365689594
X-GitHub-Login: grahamnorris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `d47b1e71e87ff5d4c8749f4587400cf4210649ad`

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- dcgm
- prometheus-dcgm-exporter
- python313Packages.firedrake
- python314Packages.firedrake
- siesta

  :white_check_mark: 75 packages built:

- adios2
- arpack-mpi
- catalyst
- costa
- cp2k
- dbcsr
- dolfinx
- elpa
- getdp
- haskellPackages.mpi-hs
- haskellPackages.mpi-hs-binary
- haskellPackages.mpi-hs-cereal
- haskellPackages.mpi-hs-store
- hypre
- kagen
- kaminpar
- libmbd
- libsupermesh
- mpiCheckPhaseHook
- mumps-mpi
- netgen (python314Packages.netgen-mesher)
- neuron-mpi
- nwchem
- octopus
- openfoam
- p4est
- p4est-dbg
- p4est-sc
- p4est-sc-dbg
- paraview
- parmmg
- petsc
- pflotran
- pnetcdf
- precice
- python313Packages.adios2
- python313Packages.baselines
- python313Packages.catalyst
- python313Packages.dask-mpi
- python313Packages.fenics-dolfinx
- python313Packages.gpaw
- python313Packages.h5py-mpi
- python313Packages.meep
- python313Packages.mpi-pytest
- python313Packages.mpi4py
- python313Packages.netgen-mesher
- python313Packages.nifty8
- python313Packages.petsc4py
- python313Packages.petsctools
- python313Packages.pyprecice
- python313Packages.sirius
- python313Packages.slepc4py
- python314Packages.adios2
- python314Packages.catalyst
- python314Packages.dask-mpi
- python314Packages.fenics-dolfinx
- python314Packages.gpaw
- python314Packages.h5py-mpi
- python314Packages.meep
- python314Packages.mpi-pytest
- python314Packages.mpi4py
- python314Packages.nifty8
- python314Packages.petsc4py
- python314Packages.petsctools
- python314Packages.pyprecice
- python314Packages.sirius
- python314Packages.slepc4py
- quantum-espresso
- scalapack
- scalapack-ilp64
- siesta-mpi
- sirius
- slepc
- superlu_dist
- vtk-full
