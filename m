From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libamplsolver: 20211109 -> 1.0.1
Date: Sun, 22 Mar 2026 19:21:03 +0000
Message-ID: <497786.c4106824061@nixpkgs.nixlore.dev>
In-Reply-To: <497786@nixpkgs.nixlore.dev>
References: <497786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497786#issuecomment-4106824061
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 497786`
Commit: `b21b0ab66bd0532ae776b349519cffdf20aaf3fa`

---
### `x86_64-linux`

  :x: 24 packages failed to build:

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
- python313Packages.torchio
- python313Packages.torchio.dist
- python314Packages.aerosandbox
- python314Packages.aerosandbox.dist
- python314Packages.mim-solvers
- python314Packages.neuralfoil
- python314Packages.neuralfoil.dist
- python314Packages.pyotb
- python314Packages.pyotb.dist
- python314Packages.python-csxcad
- python314Packages.python-csxcad.dist
- python314Packages.torchio
- python314Packages.torchio.dist

  :white_check_mark: 169 packages built:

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
- vtk_9_6

---
### `aarch64-linux`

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

  :white_check_mark: 131 packages built:

- aligator
- aligator.doc
- ants
- appcsxcad
- bonmin
- casadi
- cloudcompare
- crocoddyl
- crocoddyl.doc
- csxcad
- dartsim
- elmerfem
- exhibit
- ezminc
- f3d
- f3d.man
- freecad
- gdcm
- haskellPackages.casadi-bindings-internal
- haskellPackages.casadi-bindings-internal.doc
- ipopt
- ipopt.bin
- ipopt.dev
- ipopt.doc
- itk (itk_5)
- itk_5_2
- libamplsolver
- librelane
- librelane.dist
- mim-solvers
- mirtk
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
- python313Packages.mayavi
- python313Packages.mayavi.dist
- python313Packages.ndcurves
- python313Packages.ndcurves.doc
- python313Packages.openturns
- python313Packages.pinocchio
- python313Packages.pinocchio.doc
- python313Packages.pygmo
- python313Packages.pykrige
- python313Packages.pykrige.dist
- python313Packages.pyvista
- python313Packages.pyvista.dist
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
- python314Packages.mayavi
- python314Packages.mayavi.dist
- python314Packages.ndcurves
- python314Packages.ndcurves.doc
- python314Packages.openturns
- python314Packages.pinocchio
- python314Packages.pinocchio.doc
- python314Packages.pygmo
- python314Packages.pykrige
- python314Packages.pykrige.dist
- python314Packages.pyvista
- python314Packages.pyvista.dist
- python314Packages.tsid
- python314Packages.tsid.doc
- python314Packages.vtk
- qcsxcad
- qcsxcad.dev
- rtabmap
- scipopt-gcg
- scipopt-scip
- scipopt-ug
- therion
- tsid
- tsid.doc
- vtk (vtk_9_5)
- vtk-dicom
- vtk-full
- vtkWithQt6
- vtk_9_6

---
### `aarch64-darwin`

  :x: 15 packages failed to build:

- python313Packages.aerosandbox
- python313Packages.aerosandbox.dist
- python313Packages.aligator
- python313Packages.aligator.doc
- python313Packages.mim-solvers
- python313Packages.neuralfoil
- python313Packages.neuralfoil.dist
- python314Packages.aerosandbox
- python314Packages.aerosandbox.dist
- python314Packages.aligator
- python314Packages.aligator.doc
- python314Packages.mim-solvers
- python314Packages.neuralfoil
- python314Packages.neuralfoil.dist
- vtk_9_6

  :white_check_mark: 109 packages built:

- aligator
- aligator.doc
- ants
- bonmin
- casadi
- crocoddyl
- crocoddyl.doc
- dartsim
- elmerfem
- f3d
- gdcm
- haskellPackages.casadi-bindings-internal
- haskellPackages.casadi-bindings-internal.doc
- ipopt
- ipopt.bin
- ipopt.dev
- ipopt.doc
- itk (itk_5)
- itk_5_2
- libamplsolver
- mim-solvers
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
- python313Packages.fast-simplification
- python313Packages.fast-simplification.dist
- python313Packages.firedrake
- python313Packages.firedrake.dist
- python313Packages.gdcm
- python313Packages.gstools
- python313Packages.gstools.dist
- python313Packages.mayavi
- python313Packages.mayavi.dist
- python313Packages.ndcurves
- python313Packages.ndcurves.doc
- python313Packages.openturns
- python313Packages.pinocchio
- python313Packages.pinocchio.doc
- python313Packages.pygmo
- python313Packages.pykrige
- python313Packages.pykrige.dist
- python313Packages.pyvista
- python313Packages.pyvista.dist
- python313Packages.tsid
- python313Packages.tsid.doc
- python313Packages.vtk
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
- python314Packages.fast-simplification
- python314Packages.fast-simplification.dist
- python314Packages.firedrake
- python314Packages.firedrake.dist
- python314Packages.gdcm
- python314Packages.gstools
- python314Packages.gstools.dist
- python314Packages.mayavi
- python314Packages.mayavi.dist
- python314Packages.ndcurves
- python314Packages.ndcurves.doc
- python314Packages.openturns
- python314Packages.pinocchio
- python314Packages.pinocchio.doc
- python314Packages.pygmo
- python314Packages.pykrige
- python314Packages.pykrige.dist
- python314Packages.pyvista
- python314Packages.pyvista.dist
- python314Packages.tsid
- python314Packages.tsid.doc
- python314Packages.vtk
- scipopt-scip
- scipopt-ug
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

CMake Error at /nix/store/jnaam8l47051mrm2wvqgr6nhn7gx06fx-boost-1.89.0-dev/lib/cmake/Boost-1.89.0/BoostConfig.cmake:141 (find_package):
  Could not find a package configuration file provided by &quot;boost_system&quot;
  (requested version 1.89.0) with any of the following names:

    boost_systemConfig.cmake
    boost_system-config.cmake

  Add the installation prefix of &quot;boost_system&quot; to CMAKE_PREFIX_PATH or set
  &quot;boost_system_DIR&quot; to a directory containing one of the above files.  If
  &quot;boost_system&quot; provides a separate development package or SDK, be sure it
  has been installed.
Call Stack (most recent call first):
  /nix/store/jnaam8l47051mrm2wvqgr6nhn7gx06fx-boost-1.89.0-dev/lib/cmake/Boost-1.89.0/BoostConfig.cmake:262 (boost_find_component)
  /nix/store/q800b7nrqa8csf2gcds2i83w1icsda5w-cmake-4.1.2/share/cmake-4.1/Modules/FindBoost.cmake:609 (find_package)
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
<pre>Traceback (most recent call last):
  File &quot;/nix/var/nix/builds/nix-1699888-2578416760/source/tests/python/test_qp_solo_all.py&quot;, line 268, in &lt;module&gt;
    converged = ddp0.solve(xs_init, us_init, 0)
  File &quot;/nix/var/nix/builds/nix-1699888-2578416760/source/tests/python/test_qp_solo_all.py&quot;, line 44, in calc
    data.r[0] = np.array([self.mu * F[2] - np.sqrt(F[0] ** 2 + F[1] ** 2)])
    ~~~~~~^^^
ValueError: setting an array element with a sequence.

5/8 Test  #3: py-test-clqr-stagewise-admm ......   Passed    4.93 sec
6/8 Test  #8: py-test-csqp-ur5 .................   Passed   18.02 sec
7/8 Test  #1: py-test-clqr-convergence-all .....   Passed   29.38 sec
8/8 Test  #6: py-test-sqp-taichi-convergence ...   Passed  110.93 sec

88% tests passed, 1 tests failed out of 8

Total Test time (real) = 110.93 sec

The following tests FAILED:
	 10 - py-test-qp-solo-all (Failed)
Errors while running CTest</pre>

python313Packages.torchio
<pre>    self._check_truncation(image, self.padding_mode)

tests/transforms/preprocessing/test_pad.py::TestPad::test_padding_modes_global
  /nix/store/7cvxzl2ai31q0vhvjm1n0kq4v283g9bc-python3.13-torchio-0.21.2/lib/python3.13/site-packages/torchio/transforms/preprocessing/spatial/pad.py:100: RuntimeWarning: The constant value computed for padding mode &quot;mean&quot; might be truncated  in the output, as the data type of the input image is not float. Consider converting the image to a floating point type before applying this transform.
    self._check_truncation(image, self.padding_mode)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/data/test_image.py::TestImage::test_plot - OSError: No username set in the environment
FAILED tests/data/test_subject.py::TestSubject::test_plot - AssertionError: Artifact of type=precompile already registered in mega-cache artifact factory
FAILED tests/data/test_subject.py::TestSubject::test_plot_one_image - AssertionError: Artifact of type=precompile already registered in mega-cache artifact factory
FAILED tests/transforms/preprocessing/test_to_canonical.py::TestToCanonical::test_las_to_ras - AssertionError: Artifact of type=precompile already registered in mega-cache artifact factory
FAILED tests/transforms/preprocessing/test_to_orientation.py::TestToOrientation::test_ras_to_las - AssertionError: Artifact of type=precompile already registered in mega-cache artifact factory
FAILED tests/transforms/preprocessing/test_to_orientation.py::TestToOrientation::test_ras_to_las_to_ras - AssertionError: Artifact of type=precompile already registered in mega-cache artifact factory
FAILED tests/transforms/preprocessing/test_transpose.py::TestTranspose::test_orientation_reversed - AssertionError: Artifact of type=precompile already registered in mega-cache artifact factory
FAILED tests/transforms/preprocessing/test_transpose.py::TestTranspose::test_transpose - AssertionError: Artifact of type=precompile already registered in mega-cache artifact factory
FAILED tests/transforms/test_transforms.py::TestTransforms::test_original_unchanged - AssertionError: Artifact of type=precompile already registered in mega-cache artifact factory
FAILED tests/transforms/test_transforms.py::TestTransforms::test_transforms_sitk - AssertionError: Artifact of type=precompile already registered in mega-cache artifact factory
FAILED tests/transforms/test_transforms.py::TestTransforms::test_transforms_subject_4d - AssertionError: Artifact of type=precompile already registered in mega-cache artifact factory
========= 11 failed, 556 passed, 18 deselected, 17 warnings in 26.33s ==========</pre>

python314Packages.mim-solvers
<pre>Traceback (most recent call last):
  File &quot;/nix/var/nix/builds/nix-1699888-2578416761/source/tests/python/test_qp_solo_all.py&quot;, line 268, in &lt;module&gt;
    converged = ddp0.solve(xs_init, us_init, 0)
  File &quot;/nix/var/nix/builds/nix-1699888-2578416761/source/tests/python/test_qp_solo_all.py&quot;, line 44, in calc
    data.r[0] = np.array([self.mu * F[2] - np.sqrt(F[0] ** 2 + F[1] ** 2)])
    ~~~~~~^^^
ValueError: setting an array element with a sequence.

5/8 Test  #3: py-test-clqr-stagewise-admm ......   Passed    5.38 sec
6/8 Test  #8: py-test-csqp-ur5 .................   Passed   19.32 sec
7/8 Test  #1: py-test-clqr-convergence-all .....   Passed   32.00 sec
8/8 Test  #6: py-test-sqp-taichi-convergence ...   Passed  112.23 sec

88% tests passed, 1 tests failed out of 8

Total Test time (real) = 112.23 sec

The following tests FAILED:
	 10 - py-test-qp-solo-all (Failed)
Errors while running CTest</pre>

python314Packages.torchio
<pre>    self._check_truncation(image, self.padding_mode)

tests/transforms/preprocessing/test_pad.py::TestPad::test_padding_modes_global
  /nix/store/irxjjhxl46nf68la66mgx5xra7vc7608-python3.14-torchio-0.21.2/lib/python3.14/site-packages/torchio/transforms/preprocessing/spatial/pad.py:100: RuntimeWarning: The constant value computed for padding mode &quot;mean&quot; might be truncated  in the output, as the data type of the input image is not float. Consider converting the image to a floating point type before applying this transform.
    self._check_truncation(image, self.padding_mode)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/data/test_image.py::TestImage::test_plot - OSError: No username set in the environment
FAILED tests/data/test_subject.py::TestSubject::test_plot - AssertionError: Artifact of type=precompile already registered in mega-cache artifact factory
FAILED tests/data/test_subject.py::TestSubject::test_plot_one_image - AssertionError: Artifact of type=precompile already registered in mega-cache artifact factory
FAILED tests/transforms/preprocessing/test_to_canonical.py::TestToCanonical::test_las_to_ras - AssertionError: Artifact of type=precompile already registered in mega-cache artifact factory
FAILED tests/transforms/preprocessing/test_to_orientation.py::TestToOrientation::test_ras_to_las - AssertionError: Artifact of type=precompile already registered in mega-cache artifact factory
FAILED tests/transforms/preprocessing/test_to_orientation.py::TestToOrientation::test_ras_to_las_to_ras - AssertionError: Artifact of type=precompile already registered in mega-cache artifact factory
FAILED tests/transforms/preprocessing/test_transpose.py::TestTranspose::test_orientation_reversed - AssertionError: Artifact of type=precompile already registered in mega-cache artifact factory
FAILED tests/transforms/preprocessing/test_transpose.py::TestTranspose::test_transpose - AssertionError: Artifact of type=precompile already registered in mega-cache artifact factory
FAILED tests/transforms/test_transforms.py::TestTransforms::test_original_unchanged - AssertionError: Artifact of type=precompile already registered in mega-cache artifact factory
FAILED tests/transforms/test_transforms.py::TestTransforms::test_transforms_sitk - AssertionError: Artifact of type=precompile already registered in mega-cache artifact factory
FAILED tests/transforms/test_transforms.py::TestTransforms::test_transforms_subject_4d - AssertionError: Artifact of type=precompile already registered in mega-cache artifact factory
========= 11 failed, 556 passed, 18 deselected, 15 warnings in 30.23s ==========</pre>

---

Error logs: `aarch64-linux`

openems
<pre>This warning is for project developers.  Use -Wno-dev to suppress it.

CMake Error at /nix/store/qpqc4z8j4ipw4y5sbclad2q153pjacqr-boost-1.89.0-dev/lib/cmake/Boost-1.89.0/BoostConfig.cmake:141 (find_package):
  Could not find a package configuration file provided by &quot;boost_system&quot;
  (requested version 1.89.0) with any of the following names:

    boost_systemConfig.cmake
    boost_system-config.cmake

  Add the installation prefix of &quot;boost_system&quot; to CMAKE_PREFIX_PATH or set
  &quot;boost_system_DIR&quot; to a directory containing one of the above files.  If
  &quot;boost_system&quot; provides a separate development package or SDK, be sure it
  has been installed.
Call Stack (most recent call first):
  /nix/store/qpqc4z8j4ipw4y5sbclad2q153pjacqr-boost-1.89.0-dev/lib/cmake/Boost-1.89.0/BoostConfig.cmake:262 (boost_find_component)
  /nix/store/c6nifbmj811vfarih9x5bsyn7qhv0in7-cmake-4.1.2/share/cmake-4.1/Modules/FindBoost.cmake:609 (find_package)
  CMakeLists.txt:128 (find_package)

-- Configuring incomplete, errors occurred!</pre>

python313Packages.aerosandbox
<pre>Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Running phase: unpackPhase
Executing wheelUnpackPhase
Finished executing wheelUnpackPhase
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: pythonRuntimeDepsCheckHook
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

3/8 Test  #9: py-test-qp-ur5-all ...............   Passed    1.24 sec
4/8 Test  #7: py-test-sqp-ur5-convergence ......   Passed    1.46 sec
5/8 Test  #3: py-test-clqr-stagewise-admm ......   Passed    4.85 sec
6/8 Test  #8: py-test-csqp-ur5 .................   Passed   16.34 sec
7/8 Test  #6: py-test-sqp-taichi-convergence ...   Passed   20.01 sec
8/8 Test  #1: py-test-clqr-convergence-all .....   Passed   25.68 sec

88% tests passed, 1 tests failed out of 8

Total Test time (real) =  25.68 sec

The following tests FAILED:
         10 - py-test-qp-solo-all (Failed)
Errors while running CTest</pre>

python314Packages.mim-solvers
<pre>    converged = ddp0.solve(xs_init, us_init, 0)
  File &quot;/build/source/tests/python/test_qp_solo_all.py&quot;, line 44, in calc
    data.r[0] = np.array([self.mu * F[2] - np.sqrt(F[0] ** 2 + F[1] ** 2)])
    ~~~~~~^^^
ValueError: setting an array element with a sequence.

3/8 Test  #9: py-test-qp-ur5-all ...............   Passed    1.25 sec
4/8 Test  #7: py-test-sqp-ur5-convergence ......   Passed    1.48 sec
5/8 Test  #3: py-test-clqr-stagewise-admm ......   Passed    4.97 sec
6/8 Test  #8: py-test-csqp-ur5 .................   Passed   15.08 sec
7/8 Test  #6: py-test-sqp-taichi-convergence ...   Passed   19.83 sec
8/8 Test  #1: py-test-clqr-convergence-all .....   Passed   25.91 sec

88% tests passed, 1 tests failed out of 8

Total Test time (real) =  25.91 sec

The following tests FAILED:
         10 - py-test-qp-solo-all (Failed)
Errors while running CTest</pre>

---

Error logs: `aarch64-darwin`

python313Packages.aerosandbox
<pre>Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Running phase: unpackPhase
Executing wheelUnpackPhase
Finished executing wheelUnpackPhase
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for AeroSandbox-4.2.8-py3-none-any.whl
  - casadi not installed
  - neuralfoil not installed</pre>

python313Packages.aligator
<pre>
/nix/store/69pqq2sag4cycws3z7js3yjhh5h3ik33-python3.13-matplotlib-3.10.8/lib/python3.13/site-packages/matplotlib/backends/backend_macosx.py:155: RuntimeError
=========================== short test summary info ============================
ERROR ../../../tests/python/test_rollout.py::test_euler - RuntimeError: *** -...
ERROR ../../../tests/python/test_rollout.py::test_rk2 - RuntimeError: *** -[_...
ERROR ../../../tests/python/test_rollout.py::test_midpoint - RuntimeError: **...
============================== 3 errors in 0.98s ===============================

      Start 17: aligator-test-py-solver
16/17 Test #15: aligator-test-py-mpc .....................   Passed    5.81 sec
17/17 Test #17: aligator-test-py-solver ..................   Passed    2.01 sec

94% tests passed, 1 tests failed out of 17

Total Test time (real) =  22.54 sec

The following tests FAILED:
         16 - aligator-test-py-rollout (Failed)
Errors while running CTest
make: *** [Makefile:71: test] Error 8</pre>

python313Packages.mim-solvers
<pre>
The above exception was the direct cause of the following exception:

Traceback (most recent call last):
  File &quot;/nix/var/nix/builds/nix-72950-2577359786/source/tests/python/test_qp_solo_all.py&quot;, line 268, in &lt;module&gt;
    converged = ddp0.solve(xs_init, us_init, 0)
  File &quot;/nix/var/nix/builds/nix-72950-2577359786/source/tests/python/test_qp_solo_all.py&quot;, line 44, in calc
    data.r[0] = np.array([self.mu * F[2] - np.sqrt(F[0] ** 2 + F[1] ** 2)])
    ~~~~~~^^^
ValueError: setting an array element with a sequence.

8/8 Test  #6: py-test-sqp-taichi-convergence ...   Passed   75.68 sec

88% tests passed, 1 tests failed out of 8

Total Test time (real) =  79.46 sec

The following tests FAILED:
         10 - py-test-qp-solo-all (Failed)
Errors while running CTest</pre>

python314Packages.aligator
<pre>
/nix/store/glndxxhzvv2lryqkd61xrva3fl4i6pyv-python3.14-matplotlib-3.10.8/lib/python3.14/site-packages/matplotlib/backends/backend_macosx.py:155: RuntimeError
=========================== short test summary info ============================
ERROR ../../../tests/python/test_rollout.py::test_euler - RuntimeError: *** -...
ERROR ../../../tests/python/test_rollout.py::test_rk2 - RuntimeError: *** -[_...
ERROR ../../../tests/python/test_rollout.py::test_midpoint - RuntimeError: **...
============================== 3 errors in 1.17s ===============================

      Start 17: aligator-test-py-solver
16/17 Test #15: aligator-test-py-mpc .....................   Passed    5.60 sec
17/17 Test #17: aligator-test-py-solver ..................   Passed    1.77 sec

94% tests passed, 1 tests failed out of 17

Total Test time (real) =  22.84 sec

The following tests FAILED:
         16 - aligator-test-py-rollout (Failed)
Errors while running CTest
make: *** [Makefile:71: test] Error 8</pre>

python314Packages.mim-solvers
<pre>
The above exception was the direct cause of the following exception:

Traceback (most recent call last):
  File &quot;/nix/var/nix/builds/nix-77350-4212182458/source/tests/python/test_qp_solo_all.py&quot;, line 268, in &lt;module&gt;
    converged = ddp0.solve(xs_init, us_init, 0)
  File &quot;/nix/var/nix/builds/nix-77350-4212182458/source/tests/python/test_qp_solo_all.py&quot;, line 44, in calc
    data.r[0] = np.array([self.mu * F[2] - np.sqrt(F[0] ** 2 + F[1] ** 2)])
    ~~~~~~^^^
ValueError: setting an array element with a sequence.

8/8 Test  #6: py-test-sqp-taichi-convergence ...   Passed   85.34 sec

88% tests passed, 1 tests failed out of 8

Total Test time (real) =  89.35 sec

The following tests FAILED:
         10 - py-test-qp-solo-all (Failed)
Errors while running CTest</pre>
