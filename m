From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] laszip: fix aarch64-darwin build
Date: Fri, 15 May 2026 18:40:56 +0000
Message-ID: <520587.c4462372296@nixpkgs.nixlore.dev>
In-Reply-To: <520587@nixpkgs.nixlore.dev>
References: <520587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520587#issuecomment-4462372296
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `31b039ecf1abf7b3dd65bf749a91ed97ea9775f2`

---
### `aarch64-darwin`

  :fast_forward: 7 packages marked as broken and skipped:

- c3d
- py3dtiles
- py3dtiles.dist
- python313Packages.py3dtiles
- python313Packages.py3dtiles.dist
- python314Packages.py3dtiles
- python314Packages.py3dtiles.dist

  :x: 18 packages failed to build:

- ants
- f3d
- gdcm
- itk
- itk_5_2
- octavePackages.dicom
- optiland
- python313Packages.dicom2nifti
- python313Packages.dicom2nifti.dist
- python313Packages.f3d
- python313Packages.gdcm
- python314Packages.dicom2nifti
- python314Packages.dicom2nifti.dist
- python314Packages.f3d
- python314Packages.gdcm
- qgis
- vtk-dicom
- vtk_9_6

  :white_check_mark: 51 packages built:

- elmerfem
- grass
- laszip
- paraview
- parmmg
- parmmg.dev
- pcl
- pdal
- python313Packages.fast-simplification
- python313Packages.fast-simplification.dist
- python313Packages.firedrake
- python313Packages.firedrake.dist
- python313Packages.gstools
- python313Packages.gstools.dist
- python313Packages.laspy
- python313Packages.laspy.dist
- python313Packages.laszip
- python313Packages.laszip.dist
- python313Packages.mayavi
- python313Packages.mayavi.dist
- python313Packages.optiland
- python313Packages.optiland.dist
- python313Packages.pykrige
- python313Packages.pykrige.dist
- python313Packages.pyvista
- python313Packages.pyvista.dist
- python313Packages.vtk
- python314Packages.fast-simplification
- python314Packages.fast-simplification.dist
- python314Packages.firedrake
- python314Packages.firedrake.dist
- python314Packages.gstools
- python314Packages.gstools.dist
- python314Packages.laspy
- python314Packages.laspy.dist
- python314Packages.laszip
- python314Packages.laszip.dist
- python314Packages.mayavi
- python314Packages.mayavi.dist
- python314Packages.optiland
- python314Packages.optiland.dist
- python314Packages.pykrige
- python314Packages.pykrige.dist
- python314Packages.pyvista
- python314Packages.pyvista.dist
- python314Packages.vtk
- qgis-ltr
- saga
- vtk
- vtk-full
- vtkWithQt6
