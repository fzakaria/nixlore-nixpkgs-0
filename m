From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opencascade-occt: add optional vtk dependency
Date: Wed, 03 Sep 2025 05:02:00 +0000
Message-ID: <433252.c3247693950@nixpkgs.nixlore.dev>
In-Reply-To: <433252@nixpkgs.nixlore.dev>
References: <433252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433252#issuecomment-3247693950
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 433252`
Commit: `205d89f72385833f9b4312babbdac9b8b4fd0a31`

---
### `aarch64-darwin`

  :x: 8 packages failed to build:

- python312Packages.gstools
- python312Packages.gstools.dist
- python312Packages.pykrige
- python312Packages.pykrige.dist
- python313Packages.gstools
- python313Packages.gstools.dist
- python313Packages.pykrige
- python313Packages.pykrige.dist

  :white_check_mark: 63 packages built:

- ants
- dune3d
- elmerfem
- f3d
- gdcm
- gmsh
- haskellPackages.opencascade-hs
- haskellPackages.opencascade-hs.doc
- haskellPackages.waterfall-cad
- haskellPackages.waterfall-cad-examples
- haskellPackages.waterfall-cad-examples.doc
- haskellPackages.waterfall-cad-svg
- haskellPackages.waterfall-cad-svg.doc
- haskellPackages.waterfall-cad.doc
- inkcut
- inkcut.dist
- inkscape-extensions.inkcut
- itk (itk_5)
- itk_5_2
- netgen (python313Packages.netgen-mesher)
- octavePackages.bim
- octavePackages.dicom
- octavePackages.msh
- opencascade-occt
- opencascade-occt_7_6
- opencascade-occt_7_6_1
- paraview
- pcl
- python312Packages.enamlx
- python312Packages.enamlx.dist
- python312Packages.f3d
- python312Packages.fast-simplification
- python312Packages.fast-simplification.dist
- python312Packages.gdcm
- python312Packages.gmsh
- python312Packages.mayavi
- python312Packages.mayavi.dist
- python312Packages.netgen-mesher
- python312Packages.pymatgen
- python312Packages.pymatgen.dist
- python312Packages.pythonocc-core
- python312Packages.pyvista
- python312Packages.pyvista.dist
- python312Packages.sfepy
- python312Packages.sfepy.dist
- python312Packages.sumo
- python312Packages.sumo.dist
- python312Packages.vtk
- python313Packages.enamlx
- python313Packages.enamlx.dist
- python313Packages.f3d
- python313Packages.fast-simplification
- python313Packages.fast-simplification.dist
- python313Packages.gdcm
- python313Packages.gmsh
- python313Packages.pythonocc-core
- python313Packages.pyvista
- python313Packages.pyvista.dist
- python313Packages.vtk
- vtk (vtk_9_5)
- vtk-full
- vtkWithQt5
- vtkWithQt6
