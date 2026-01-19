From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mumps: 5.8.1 -> 5.8.2
Date: Mon, 19 Jan 2026 19:41:12 +0000
Message-ID: <479728.r3679378192@nixpkgs.nixlore.dev>
In-Reply-To: <479728@nixpkgs.nixlore.dev>
References: <479728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479728#pullrequestreview-3679378192
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 479728`
Commit: `5d19b525c148d033e6e0854345d165d3a2061a4b`

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- ezminc
- itk_5_2
- otb
- python313Packages.pyotb
- python313Packages.pyotb.dist
- python314Packages.ortools (python314Packages.ortools.python)
- python314Packages.pyotb
- python314Packages.pyotb.dist

  :white_check_mark: 201 packages built:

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
- dolfinx
- elastix
- elmerfem
- exhibit
- f3d
- f3d.man
- freecad
- gdcm
- getdp
- haskellPackages.casadi-bindings-internal
- haskellPackages.casadi-bindings-internal.doc
- ipopt
- ipopt.bin
- ipopt.dev
- ipopt.doc
- itk (itk_5)
- mim-solvers
- mirtk
- mrtrix
- mumps
- mumps-mpi
- ndcurves
- ndcurves.doc
- octavePackages.dicom
- openems
- openroad
- openturns
- or-tools
- or-tools.python (python313Packages.ortools, python313Packages.ortools.python)
- pagmo2
- paraview
- parmmg
- parmmg.dev
- pcl
- petsc
- pflotran
- pinocchio
- pinocchio.doc
- precice
- python313Packages.aerosandbox
- python313Packages.aerosandbox.dist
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
- python313Packages.fenics-dolfinx
- python313Packages.fenics-dolfinx.dist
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
- python313Packages.mim-solvers
- python313Packages.napari-nifti
- python313Packages.napari-nifti.dist
- python313Packages.ndcurves
- python313Packages.ndcurves.doc
- python313Packages.neuralfoil
- python313Packages.neuralfoil.dist
- python313Packages.opencv4Full
- python313Packages.opencv4Full.cxxdev
- python313Packages.opencv4Full.package_tests
- python313Packages.openturns
- python313Packages.petsc4py
- python313Packages.petsctools
- python313Packages.petsctools.dist
- python313Packages.pinocchio
- python313Packages.pinocchio.doc
- python313Packages.pygmo
- python313Packages.pykrige
- python313Packages.pykrige.dist
- python313Packages.pymedio
- python313Packages.pymedio.dist
- python313Packages.pyprecice
- python313Packages.pyprecice.dist
- python313Packages.pyradiomics
- python313Packages.pyradiomics.dist
- python313Packages.python-csxcad
- python313Packages.python-csxcad.dist
- python313Packages.pyvista
- python313Packages.pyvista.dist
- python313Packages.simpleitk
- python313Packages.simpleitk.dist
- python313Packages.slepc4py
- python313Packages.torchio
- python313Packages.torchio.dist
- python313Packages.tsid
- python313Packages.tsid.doc
- python313Packages.vtk
- python314Packages.aerosandbox
- python314Packages.aerosandbox.dist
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
- python314Packages.mim-solvers
- python314Packages.napari-nifti
- python314Packages.napari-nifti.dist
- python314Packages.ndcurves
- python314Packages.ndcurves.doc
- python314Packages.neuralfoil
- python314Packages.neuralfoil.dist
- python314Packages.opencv4Full
- python314Packages.opencv4Full.cxxdev
- python314Packages.opencv4Full.package_tests
- python314Packages.openturns
- python314Packages.petsc4py
- python314Packages.petsctools
- python314Packages.petsctools.dist
- python314Packages.pinocchio
- python314Packages.pinocchio.doc
- python314Packages.pykrige
- python314Packages.pykrige.dist
- python314Packages.pymedio
- python314Packages.pymedio.dist
- python314Packages.pyprecice
- python314Packages.pyprecice.dist
- python314Packages.pyradiomics
- python314Packages.pyradiomics.dist
- python314Packages.python-csxcad
- python314Packages.python-csxcad.dist
- python314Packages.pyvista
- python314Packages.pyvista.dist
- python314Packages.simpleitk
- python314Packages.simpleitk.dist
- python314Packages.slepc4py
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
- slepc
- therion
- tsid
- tsid.doc
- vtk (vtk_9_5)
- vtk-dicom
- vtk-full
- vtkWithQt6

---

Error logs: `x86_64-linux`

itk_5_2
<pre>[ 48%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector+vnl_rational-.cxx.o
[ 48%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+complex_double.allsizes-.cxx.o
[ 48%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+complex_float.allsizes-.cxx.o
[ 48%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+double.allsizes-.cxx.o
[ 49%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+float.allsizes-.cxx.o
[ 49%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+int.allsizes-.cxx.o
[ 49%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+slonglong.allsizes-.cxx.o
[ 49%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+sshort.allsizes-.cxx.o
[ 49%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+uchar.allsizes-.cxx.o
[ 49%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+uint.allsizes-.cxx.o
[ 49%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+ulonglong.allsizes-.cxx.o
[ 49%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+ushort.allsizes-.cxx.o
[ 49%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+vnl_bignum.allsizes-.cxx.o
[ 49%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+vnl_rational.allsizes-.cxx.o
[ 49%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed_ref+double.allsizes-.cxx.o
[ 49%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed_ref+float.allsizes-.cxx.o
[ 50%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_ref+alltypes.cxx.o
[ 50%] Linking CXX shared library ../../../../../../../lib/libitkvnl-5.2.so
[ 50%] Built target itkvnl
make: *** [Makefile:156: all] Error 2</pre>

itk fail because unrelated
```
itk> In file included from /build/source/Modules/ThirdParty/GoogleTest/src/itkgoogletest/googletest/src/gtest-all.cc:42:
itk> /build/source/Modules/ThirdParty/GoogleTest/src/itkgoogletest/googletest/src/gtest-death-test.cc: In function 'pid_t testing::internal::ExecDeathTestSpawnChild(char* const*, int)':
itk> /build/source/Modules/ThirdParty/GoogleTest/src/itkgoogletest/googletest/src/gtest-death-test.cc:1385:26: error: 'uintptr_t' does not name a type
itk>  1385 |         reinterpret_cast<uintptr_t>(stack_top) % kMaxStackAlignment == 0);
itk>       |                          ^~~~~~~~~
itk> /build/source/Modules/ThirdParty/GoogleTest/src/itkgoogletest/googletest/src/gtest-death-test.cc:308:38: note: in definition of macro 'GTEST_DEATH_TEST_CHECK_'
itk>   308 |     if (!::testing::internal::IsTrue(expression)) { \
itk>       |                                      ^~~~~~~~~~
itk> /build/source/Modules/ThirdParty/GoogleTest/src/itkgoogletest/googletest/src/gtest-death-test.cc:49:1: note: 'uintptr_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
itk>    48 | # include <limits.h>
itk>   +++ |+#include <cstdint>
itk>    49 |
```
and with it ezminc & otb / pyotb. So everything looks good to me !

Reviewed-by: nim65s <nim65s@users.noreply.github.com>
