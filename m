From: "chordtoll" <chordtoll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libamplsolver: 20211109 -> 1.0.1
Date: Sun, 08 Mar 2026 21:35:35 +0000
Message-ID: <497786.c4020065234@nixpkgs.nixlore.dev>
In-Reply-To: <497786@nixpkgs.nixlore.dev>
References: <497786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497786#issuecomment-4020065234
X-GitHub-Login: chordtoll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 497786`
Commit: `28a6e444355f9023d15fc3d2045c906dee622dc2`

---
### `x86_64-linux`

  :x: 20 packages failed to build:

- openems
- otb
- python313Packages.aerosandbox
- python313Packages.aerosandbox.dist
- python313Packages.mim-solvers
- python313Packages.neuralfoil
- python313Packages.neuralfoil.dist
- python313Packages.pyotb
- python313Packages.pyotb.dist
- python313Packages.python-csxcad
- python313Packages.python-csxcad.dist
- python314Packages.aerosandbox
- python314Packages.aerosandbox.dist
- python314Packages.mim-solvers
- python314Packages.neuralfoil
- python314Packages.neuralfoil.dist
- python314Packages.pyotb
- python314Packages.pyotb.dist
- python314Packages.python-csxcad
- python314Packages.python-csxcad.dist

  :white_check_mark: 172 packages built:

- aligator
- aligator.doc
- ants
- appcsxcad
- bonmin
- c3d
- casadi
- cloudcompare
- crocoddyl
- crocoddyl.doc
- csxcad
- dartsim
- elastix
- elmerfem
- exhibit
- ezminc
- f3d
- f3d.man
- freecad
- gdcm
- haskellPackages.casadi-bindings-internal
- haskellPackages.casadi-bindings-internal.doc
- howdy
- ipopt
- ipopt.bin
- ipopt.dev
- ipopt.doc
- itk (itk_5)
- itk_5_2
- libamplsolver
- librelane
- librelane.dist
- linux-enable-ir-emitter
- mim-solvers
- mirtk
- mrtrix
- ndcurves
- ndcurves.doc
- octavePackages.dicom
- openroad
- openturns
- or-tools
- or-tools.python (python313Packages.ortools, python313Packages.ortools.python)
- pagmo2
- paraview
- parmmg
- parmmg.dev
- pcl
- pinocchio
- pinocchio.doc
- python313Packages.aligator
- python313Packages.aligator.doc
- python313Packages.casadi
- python313Packages.crocoddyl
- python313Packages.crocoddyl.doc
- python313Packages.cyipopt
- python313Packages.cyipopt.dist
- python313Packages.dartsim
- python313Packages.dicom2nifti
- python313Packages.dicom2nifti.dist
- python313Packages.example-robot-data
- python313Packages.example-robot-data.doc
- python313Packages.f3d
- python313Packages.f3d.man
- python313Packages.fast-simplification
- python313Packages.fast-simplification.dist
- python313Packages.firedrake
- python313Packages.firedrake.dist
- python313Packages.gdcm
- python313Packages.gstools
- python313Packages.gstools.dist
- python313Packages.itk
- python313Packages.mayavi
- python313Packages.mayavi.dist
- python313Packages.medpy
- python313Packages.medpy.dist
- python313Packages.medvol
- python313Packages.medvol.dist
- python313Packages.napari-nifti
- python313Packages.napari-nifti.dist
- python313Packages.ndcurves
- python313Packages.ndcurves.doc
- python313Packages.opencv4Full
- python313Packages.opencv4Full.cxxdev
- python313Packages.opencv4Full.package_tests
- python313Packages.openturns
- python313Packages.pinocchio
- python313Packages.pinocchio.doc
- python313Packages.pygmo
- python313Packages.pykrige
- python313Packages.pykrige.dist
- python313Packages.pymedio
- python313Packages.pymedio.dist
- python313Packages.pyradiomics
- python313Packages.pyradiomics.dist
- python313Packages.pyvista
- python313Packages.pyvista.dist
- python313Packages.simpleitk
- python313Packages.simpleitk.dist
- python313Packages.torchio
- python313Packages.torchio.dist
- python313Packages.tsid
- python313Packages.tsid.doc
- python313Packages.vtk
- python314Packages.aligator
- python314Packages.aligator.doc
- python314Packages.casadi
- python314Packages.crocoddyl
- python314Packages.crocoddyl.doc
- python314Packages.cyipopt
- python314Packages.cyipopt.dist
- python314Packages.dartsim
- python314Packages.dicom2nifti
- python314Packages.dicom2nifti.dist
- python314Packages.example-robot-data
- python314Packages.example-robot-data.doc
- python314Packages.f3d
- python314Packages.f3d.man
- python314Packages.fast-simplification
- python314Packages.fast-simplification.dist
- python314Packages.firedrake
- python314Packages.firedrake.dist
- python314Packages.gdcm
- python314Packages.gstools
- python314Packages.gstools.dist
- python314Packages.itk
- python314Packages.mayavi
- python314Packages.mayavi.dist
- python314Packages.medpy
- python314Packages.medpy.dist
- python314Packages.medvol
- python314Packages.medvol.dist
- python314Packages.napari-nifti
- python314Packages.napari-nifti.dist
- python314Packages.ndcurves
- python314Packages.ndcurves.doc
- python314Packages.opencv4Full
- python314Packages.opencv4Full.cxxdev
- python314Packages.opencv4Full.package_tests
- python314Packages.openturns
- python314Packages.pinocchio
- python314Packages.pinocchio.doc
- python314Packages.pygmo
- python314Packages.pykrige
- python314Packages.pykrige.dist
- python314Packages.pymedio
- python314Packages.pymedio.dist
- python314Packages.pyradiomics
- python314Packages.pyradiomics.dist
- python314Packages.pyvista
- python314Packages.pyvista.dist
- python314Packages.simpleitk
- python314Packages.simpleitk.dist
- python314Packages.torchio
- python314Packages.torchio.dist
- python314Packages.tsid
- python314Packages.tsid.doc
- python314Packages.vtk
- qcsxcad
- qcsxcad.dev
- rtabmap
- scipopt-gcg
- scipopt-scip
- scipopt-ug
- simpleitk
- therion
- tsid
- tsid.doc
- vtk (vtk_9_5)
- vtk-dicom
- vtk-full
- vtkWithQt6

---

Error logs: `x86_64-linux`

openems
<pre>This warning is for project developers.  Use -Wno-dev to suppress it.

CMake Error at /nix/store/adv73gqmglkg48w5ql70s778ba6wpbs4-boost-1.89.0-dev/lib/cmake/Boost-1.89.0/BoostConfig.cmake:141 (find_package):
  Could not find a package configuration file provided by &quot;boost_system&quot;
  (requested version 1.89.0) with any of the following names:

    boost_systemConfig.cmake
    boost_system-config.cmake

  Add the installation prefix of &quot;boost_system&quot; to CMAKE_PREFIX_PATH or set
  &quot;boost_system_DIR&quot; to a directory containing one of the above files.  If
  &quot;boost_system&quot; provides a separate development package or SDK, be sure it
  has been installed.
Call Stack (most recent call first):
  /nix/store/adv73gqmglkg48w5ql70s778ba6wpbs4-boost-1.89.0-dev/lib/cmake/Boost-1.89.0/BoostConfig.cmake:262 (boost_find_component)
  /nix/store/1m0z4ixir10fg7ba7g131js04bxgv265-cmake-4.1.2/share/cmake-4.1/Modules/FindBoost.cmake:609 (find_package)
  CMakeLists.txt:128 (find_package)

-- Configuring incomplete, errors occurred!</pre>

python313Packages.aerosandbox
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
Executing wheelUnpackPhase
Finished executing wheelUnpackPhase
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
no Makefile or custom buildPhase, doing nothing
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for AeroSandbox-4.2.8-py3-none-any.whl
  - casadi not installed
  - neuralfoil not installed</pre>

python313Packages.mim-solvers
<pre>    converged = ddp0.solve(xs_init, us_init, 0)
  File &quot;/build/source/tests/python/test_qp_solo_all.py&quot;, line 44, in calc
    data.r[0] = np.array([self.mu * F[2] - np.sqrt(F[0] ** 2 + F[1] ** 2)])
    ~~~~~~^^^
ValueError: setting an array element with a sequence.

3/8 Test  #9: py-test-qp-ur5-all ...............   Passed    1.38 sec
4/8 Test  #7: py-test-sqp-ur5-convergence ......   Passed    1.66 sec
5/8 Test  #3: py-test-clqr-stagewise-admm ......   Passed    5.93 sec
6/8 Test  #8: py-test-csqp-ur5 .................   Passed   20.66 sec
7/8 Test  #1: py-test-clqr-convergence-all .....   Passed   30.60 sec
8/8 Test  #6: py-test-sqp-taichi-convergence ...   Passed   37.28 sec

88% tests passed, 1 tests failed out of 8

Total Test time (real) =  37.28 sec

The following tests FAILED:
	 10 - py-test-qp-solo-all (Failed)
Errors while running CTest</pre>

python314Packages.mim-solvers
<pre>    converged = ddp0.solve(xs_init, us_init, 0)
  File &quot;/build/source/tests/python/test_qp_solo_all.py&quot;, line 44, in calc
    data.r[0] = np.array([self.mu * F[2] - np.sqrt(F[0] ** 2 + F[1] ** 2)])
    ~~~~~~^^^
ValueError: setting an array element with a sequence.

3/8 Test  #9: py-test-qp-ur5-all ...............   Passed    1.43 sec
4/8 Test  #7: py-test-sqp-ur5-convergence ......   Passed    1.65 sec
5/8 Test  #3: py-test-clqr-stagewise-admm ......   Passed    6.06 sec
6/8 Test  #8: py-test-csqp-ur5 .................   Passed   19.58 sec
7/8 Test  #1: py-test-clqr-convergence-all .....   Passed   31.28 sec
8/8 Test  #6: py-test-sqp-taichi-convergence ...   Passed   37.58 sec

88% tests passed, 1 tests failed out of 8

Total Test time (real) =  37.59 sec

The following tests FAILED:
	 10 - py-test-qp-solo-all (Failed)
Errors while running CTest</pre>
