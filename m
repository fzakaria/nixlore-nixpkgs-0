From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_opencascade-occt:_7.8.1=E2=86=92_7.9.3?=
Date: Thu, 05 Feb 2026 16:35:24 +0000
Message-ID: <486359.c3854814778@nixpkgs.nixlore.dev>
In-Reply-To: <486359@nixpkgs.nixlore.dev>
References: <486359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486359#issuecomment-3854814778
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 486359`
Commit: `ccdb233c36475298203a948c36c0b660b36f1d24`

---
### `x86_64-linux`

  :x: 9 packages failed to build:

- inkcut
- inkcut.dist
- inkscape-extensions.inkcut
- python313Packages.enamlx
- python313Packages.enamlx.dist
- python313Packages.pythonocc-core
- python314Packages.enamlx
- python314Packages.enamlx.dist
- python314Packages.pythonocc-core

  :white_check_mark: 177 packages built:

- ants
- appcsxcad
- atopile (python313Packages.atopile)
- atopile.dist (python313Packages.atopile.dist)
- bambu-studio
- bambu-studio.debug
- c3d
- cloudcompare
- csxcad
- dune3d
- elastix
- elmerfem
- exhibit
- ezminc
- f3d
- f3d.man
- freecad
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
- horizon-eda
- howdy
- interactive-html-bom
- interactive-html-bom.dist
- itk (itk_5)
- itk_5_2
- kicad
- kicad-small
- kicad-testing
- kicad-testing-small
- kicad-unstable
- kicad-unstable-small
- kicadAddons.kikit
- kicadAddons.kikit-library
- kikit
- kikit.dist
- librepcb
- linux-enable-ir-emitter
- mayo
- mirtk
- mrtrix
- netgen (python313Packages.netgen-mesher)
- octavePackages.bim
- octavePackages.dicom
- octavePackages.msh
- opencascade-occt
- opencascade-occt_7_6
- opencascade-occt_7_6_1
- openems
- orca-slicer
- orca-slicer.debug
- otb
- paraview
- parmmg
- parmmg.dev
- pcl
- prusa-slicer
- prusa-slicer.debug
- python313Packages.dicom2nifti
- python313Packages.dicom2nifti.dist
- python313Packages.f3d
- python313Packages.f3d.man
- python313Packages.fast-simplification
- python313Packages.fast-simplification.dist
- python313Packages.firedrake
- python313Packages.firedrake.dist
- python313Packages.gdcm
- python313Packages.gmsh
- python313Packages.gstools
- python313Packages.gstools.dist
- python313Packages.horizon-eda
- python313Packages.ifcopenshell
- python313Packages.itk
- python313Packages.kicad
- python313Packages.kicadcliwrapper
- python313Packages.kicadcliwrapper.dist
- python313Packages.mayavi
- python313Packages.mayavi.dist
- python313Packages.medpy
- python313Packages.medpy.dist
- python313Packages.medvol
- python313Packages.medvol.dist
- python313Packages.napari-nifti
- python313Packages.napari-nifti.dist
- python313Packages.opencv4Full
- python313Packages.opencv4Full.cxxdev
- python313Packages.opencv4Full.package_tests
- python313Packages.pcbnewtransition
- python313Packages.pcbnewtransition.dist
- python313Packages.pykrige
- python313Packages.pykrige.dist
- python313Packages.pymedio
- python313Packages.pymedio.dist
- python313Packages.pyotb
- python313Packages.pyotb.dist
- python313Packages.pyradiomics
- python313Packages.pyradiomics.dist
- python313Packages.python-csxcad
- python313Packages.python-csxcad.dist
- python313Packages.pyvista
- python313Packages.pyvista.dist
- python313Packages.simpleitk
- python313Packages.simpleitk.dist
- python313Packages.torchio
- python313Packages.torchio.dist
- python313Packages.vtk
- python314Packages.atopile
- python314Packages.atopile.dist
- python314Packages.dicom2nifti
- python314Packages.dicom2nifti.dist
- python314Packages.f3d
- python314Packages.f3d.man
- python314Packages.fast-simplification
- python314Packages.fast-simplification.dist
- python314Packages.firedrake
- python314Packages.firedrake.dist
- python314Packages.gdcm
- python314Packages.gmsh
- python314Packages.gstools
- python314Packages.gstools.dist
- python314Packages.horizon-eda
- python314Packages.ifcopenshell
- python314Packages.itk
- python314Packages.kicad
- python314Packages.kicadcliwrapper
- python314Packages.kicadcliwrapper.dist
- python314Packages.mayavi
- python314Packages.mayavi.dist
- python314Packages.medpy
- python314Packages.medpy.dist
- python314Packages.medvol
- python314Packages.medvol.dist
- python314Packages.napari-nifti
- python314Packages.napari-nifti.dist
- python314Packages.netgen-mesher
- python314Packages.opencv4Full
- python314Packages.opencv4Full.cxxdev
- python314Packages.opencv4Full.package_tests
- python314Packages.pcbnewtransition
- python314Packages.pcbnewtransition.dist
- python314Packages.pykrige
- python314Packages.pykrige.dist
- python314Packages.pymedio
- python314Packages.pymedio.dist
- python314Packages.pyotb
- python314Packages.pyotb.dist
- python314Packages.pyradiomics
- python314Packages.pyradiomics.dist
- python314Packages.python-csxcad
- python314Packages.python-csxcad.dist
- python314Packages.pyvista
- python314Packages.pyvista.dist
- python314Packages.simpleitk
- python314Packages.simpleitk.dist
- python314Packages.torchio
- python314Packages.torchio.dist
- python314Packages.vtk
- qcsxcad
- qcsxcad.dev
- rtabmap
- simpleitk
- super-slicer (super-slicer-latest)
- super-slicer-beta
- super-slicer-beta.debug
- super-slicer.debug (super-slicer-latest.debug)
- therion
- vtk (vtk_9_5)
- vtk-dicom
- vtk-full
- vtkWithQt6

---

Error logs: `x86_64-linux`

python313Packages.pythonocc-core
<pre>-- Found OpenGL: /nix/store/bafh2k71bs9ls9vjzkkvpzfzilqqis8c-libglvnd-1.7.0/lib/libOpenGL.so
-- Found Python3: /nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python3.13 (found version &quot;3.13.11&quot;) found components: Interpreter Development NumPy Development.Module Development.Embed
-- Numpy include directory: /nix/store/c28mw5x14za6k72zz1aac6apbwx7j3wr-python3.13-numpy-2.3.5/lib/python3.13/site-packages/numpy/_core/include
-- Python3 interpreter:/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python3.13
-- Python include directory: /nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/include/python3.13
-- Python library release: /nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/libpython3.13.so
-- Found SWIG: /nix/store/93q1anwz2ji8vvpry61hqzwhmp52bqh0-swig-4.3.1/bin/swig (found suitable version &quot;4.3.1&quot;, minimum required is &quot;4.2.1&quot;)
-- Disabled SWIG warnings
-- Disabled deprecation warnings for oce
CMake Error at CMakeLists.txt:166 (find_package):
  Could not find a configuration file for package &quot;OpenCASCADE&quot; that is
  compatible with requested version &quot;7.8.1&quot;.

  The following configuration files were considered but not accepted:

    /nix/store/s7f35d5qy1zg55jmfhya6rabfq0plv1z-opencascade-occt-7.9.3/lib/cmake/opencascade/OpenCASCADEConfig.cmake, version: 7.9.3

-- Configuring incomplete, errors occurred!</pre>

python314Packages.pythonocc-core
<pre>-- Found OpenGL: /nix/store/bafh2k71bs9ls9vjzkkvpzfzilqqis8c-libglvnd-1.7.0/lib/libOpenGL.so
-- Found Python3: /nix/store/hd3h6gjpy7pf5himwf8sfqb3108pz5ld-python3-3.14.2/bin/python3.14 (found version &quot;3.14.2&quot;) found components: Interpreter Development NumPy Development.Module Development.Embed
-- Numpy include directory: /nix/store/kcjs1bz73ninnyl0pj0k4md6phjqxcvn-python3.14-numpy-2.3.5/lib/python3.14/site-packages/numpy/_core/include
-- Python3 interpreter:/nix/store/hd3h6gjpy7pf5himwf8sfqb3108pz5ld-python3-3.14.2/bin/python3.14
-- Python include directory: /nix/store/hd3h6gjpy7pf5himwf8sfqb3108pz5ld-python3-3.14.2/include/python3.14
-- Python library release: /nix/store/hd3h6gjpy7pf5himwf8sfqb3108pz5ld-python3-3.14.2/lib/libpython3.14.so
-- Found SWIG: /nix/store/93q1anwz2ji8vvpry61hqzwhmp52bqh0-swig-4.3.1/bin/swig (found suitable version &quot;4.3.1&quot;, minimum required is &quot;4.2.1&quot;)
-- Disabled SWIG warnings
-- Disabled deprecation warnings for oce
CMake Error at CMakeLists.txt:166 (find_package):
  Could not find a configuration file for package &quot;OpenCASCADE&quot; that is
  compatible with requested version &quot;7.8.1&quot;.

  The following configuration files were considered but not accepted:

    /nix/store/s7f35d5qy1zg55jmfhya6rabfq0plv1z-opencascade-occt-7.9.3/lib/cmake/opencascade/OpenCASCADEConfig.cmake, version: 7.9.3

-- Configuring incomplete, errors occurred!</pre>
