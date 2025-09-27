From: "grimmauld-bot" <grimmauld-bot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] scotch: sort build inputs; make ptscotch optional
Date: Sat, 27 Sep 2025 18:46:49 +0000
Message-ID: <446322.c3341975022@nixpkgs.nixlore.dev>
In-Reply-To: <446322@nixpkgs.nixlore.dev>
References: <446322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446322#issuecomment-3341975022
X-GitHub-Login: grimmauld-bot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 446322`
Commit: `c1601a2afa8b504a7e5ec693f8d54eba59f2d613`

---
### `aarch64-linux`

  :fast_forward: 6 packages marked as broken and skipped:

- python312Packages.spyder
- python312Packages.spyder.dist
- python313Packages.spyder
- python313Packages.spyder.dist
- spyder
- spyder.dist

  :x: 202 packages failed to build:

- aligator
- aligator.doc
- ants
- appcsxcad
- cloudcompare
- crocoddyl
- crocoddyl.doc
- csxcad
- elmerfem
- exhibit
- expliot
- expliot.dist
- ezminc
- f3d
- f3d.man
- freecad
- gdcm
- intensity-normalization (python313Packages.intensity-normalization)
- intensity-normalization.dist (python313Packages.intensity-normalization.dist)
- itk (itk_5)
- itk_5_2
- mim-solvers
- mirtk
- ndcurves
- ndcurves.doc
- octavePackages.dicom
- openems
- otb
- pcl
- pinocchio
- pinocchio.doc
- proxsuite-nlp
- proxsuite-nlp.doc
- python312Packages.aligator
- python312Packages.aligator.doc
- python312Packages.crocoddyl
- python312Packages.crocoddyl.doc
- python312Packages.dcmstack
- python312Packages.dcmstack.dist
- python312Packages.deid
- python312Packages.deid.dist
- python312Packages.dicom-numpy
- python312Packages.dicom-numpy.dist
- python312Packages.dicom2nifti
- python312Packages.dicom2nifti.dist
- python312Packages.dicomweb-client
- python312Packages.dicomweb-client.dist
- python312Packages.dipy
- python312Packages.dipy.dist
- python312Packages.example-robot-data
- python312Packages.example-robot-data.doc
- python312Packages.f3d
- python312Packages.f3d.man
- python312Packages.firedrake
- python312Packages.firedrake.dist
- python312Packages.fslpy
- python312Packages.fslpy.dist
- python312Packages.gdcm
- python312Packages.heudiconv
- python312Packages.heudiconv.dist
- python312Packages.highdicom
- python312Packages.highdicom.dist
- python312Packages.intensity-normalization
- python312Packages.intensity-normalization.dist
- python312Packages.mim-solvers
- python312Packages.ndcurves
- python312Packages.ndcurves.doc
- python312Packages.nibabel
- python312Packages.nibabel.dist
- python312Packages.nilearn
- python312Packages.nilearn.dist
- python312Packages.nipy
- python312Packages.nipy.dist
- python312Packages.nipype
- python312Packages.nipype.dist
- python312Packages.nitime
- python312Packages.nitime.dist
- python312Packages.nitransforms
- python312Packages.nitransforms.dist
- python312Packages.niworkflows
- python312Packages.niworkflows.dist
- python312Packages.pinocchio
- python312Packages.pinocchio.doc
- python312Packages.proxsuite-nlp
- python312Packages.proxsuite-nlp.doc
- python312Packages.pybids
- python312Packages.pybids.dist
- python312Packages.pydicom
- python312Packages.pydicom.dist
- python312Packages.pylibjpeg
- python312Packages.pylibjpeg-openjpeg
- python312Packages.pylibjpeg-openjpeg.dist
- python312Packages.pylibjpeg-rle
- python312Packages.pylibjpeg-rle.dist
- python312Packages.pylibjpeg.dist
- python312Packages.pynetdicom
- python312Packages.pynetdicom.dist
- python312Packages.pyorthanc
- python312Packages.pyorthanc.dist
- python312Packages.pyotb
- python312Packages.pyotb.dist
- python312Packages.python-csxcad
- python312Packages.python-csxcad.dist
- python312Packages.python-openems
- python312Packages.python-openems.dist
- python312Packages.spyder-kernels
- python312Packages.spyder-kernels.dist
- python312Packages.templateflow
- python312Packages.templateflow.dist
- python312Packages.trx-python
- python312Packages.trx-python.dist
- python312Packages.tsid
- python312Packages.tsid.doc
- python312Packages.xnatpy
- python312Packages.xnatpy.dist
- python313Packages.aligator
- python313Packages.aligator.doc
- python313Packages.crocoddyl
- python313Packages.crocoddyl.doc
- python313Packages.dcmstack
- python313Packages.dcmstack.dist
- python313Packages.deid
- python313Packages.deid.dist
- python313Packages.dicom-numpy
- python313Packages.dicom-numpy.dist
- python313Packages.dicom2nifti
- python313Packages.dicom2nifti.dist
- python313Packages.dicomweb-client
- python313Packages.dicomweb-client.dist
- python313Packages.dipy
- python313Packages.dipy.dist
- python313Packages.example-robot-data
- python313Packages.example-robot-data.doc
- python313Packages.f3d
- python313Packages.f3d.man
- python313Packages.firedrake
- python313Packages.firedrake.dist
- python313Packages.fslpy
- python313Packages.fslpy.dist
- python313Packages.gdcm
- python313Packages.heudiconv
- python313Packages.heudiconv.dist
- python313Packages.highdicom
- python313Packages.highdicom.dist
- python313Packages.mim-solvers
- python313Packages.ndcurves
- python313Packages.ndcurves.doc
- python313Packages.nibabel
- python313Packages.nibabel.dist
- python313Packages.nilearn
- python313Packages.nilearn.dist
- python313Packages.nipy
- python313Packages.nipy.dist
- python313Packages.nipype
- python313Packages.nipype.dist
- python313Packages.nitime
- python313Packages.nitime.dist
- python313Packages.nitransforms
- python313Packages.nitransforms.dist
- python313Packages.niworkflows
- python313Packages.niworkflows.dist
- python313Packages.pinocchio
- python313Packages.pinocchio.doc
- python313Packages.proxsuite-nlp
- python313Packages.proxsuite-nlp.doc
- python313Packages.pybids
- python313Packages.pybids.dist
- python313Packages.pydicom
- python313Packages.pydicom.dist
- python313Packages.pylibjpeg
- python313Packages.pylibjpeg-openjpeg
- python313Packages.pylibjpeg-openjpeg.dist
- python313Packages.pylibjpeg-rle
- python313Packages.pylibjpeg-rle.dist
- python313Packages.pylibjpeg.dist
- python313Packages.pynetdicom
- python313Packages.pynetdicom.dist
- python313Packages.pyorthanc
- python313Packages.pyorthanc.dist
- python313Packages.pyotb
- python313Packages.pyotb.dist
- python313Packages.python-csxcad
- python313Packages.python-csxcad.dist
- python313Packages.spyder-kernels
- python313Packages.spyder-kernels.dist
- python313Packages.templateflow
- python313Packages.templateflow.dist
- python313Packages.trx-python
- python313Packages.trx-python.dist
- python313Packages.tsid
- python313Packages.tsid.doc
- python313Packages.xnatpy
- python313Packages.xnatpy.dist
- qcsxcad
- qcsxcad.dev
- rtabmap
- therion
- tsid
- tsid.doc
- vtk (vtk_9_5)
- vtk-dicom
- vtkWithQt6

  :white_check_mark: 82 packages built:

- bonmin
- casadi
- dartsim
- dolfinx
- getdp
- haskellPackages.casadi-bindings-internal
- haskellPackages.casadi-bindings-internal.doc
- ipopt
- mumps
- mumps-mpi
- openturns
- pagmo2
- paraview
- petsc
- pflotran
- precice
- python312Packages.aerosandbox
- python312Packages.aerosandbox.dist
- python312Packages.casadi
- python312Packages.cyipopt
- python312Packages.cyipopt.dist
- python312Packages.dartsim
- python312Packages.fast-simplification
- python312Packages.fast-simplification.dist
- python312Packages.fenics-dolfinx
- python312Packages.fenics-dolfinx.dist
- python312Packages.gstools
- python312Packages.gstools.dist
- python312Packages.mayavi
- python312Packages.mayavi.dist
- python312Packages.neuralfoil
- python312Packages.neuralfoil.dist
- python312Packages.openturns
- python312Packages.petsc4py
- python312Packages.pygmo
- python312Packages.pykrige
- python312Packages.pykrige.dist
- python312Packages.pymatgen
- python312Packages.pymatgen.dist
- python312Packages.pyprecice
- python312Packages.pyprecice.dist
- python312Packages.pyvista
- python312Packages.pyvista.dist
- python312Packages.sfepy
- python312Packages.sfepy.dist
- python312Packages.slepc4py
- python312Packages.sumo
- python312Packages.sumo.dist
- python312Packages.vtk
- python313Packages.aerosandbox
- python313Packages.aerosandbox.dist
- python313Packages.casadi
- python313Packages.cyipopt
- python313Packages.cyipopt.dist
- python313Packages.dartsim
- python313Packages.fast-simplification
- python313Packages.fast-simplification.dist
- python313Packages.fenics-dolfinx
- python313Packages.fenics-dolfinx.dist
- python313Packages.gstools
- python313Packages.gstools.dist
- python313Packages.neuralfoil
- python313Packages.neuralfoil.dist
- python313Packages.openturns
- python313Packages.petsc4py
- python313Packages.pygmo
- python313Packages.pykrige
- python313Packages.pykrige.dist
- python313Packages.pyprecice
- python313Packages.pyprecice.dist
- python313Packages.pyvista
- python313Packages.pyvista.dist
- python313Packages.slepc4py
- python313Packages.vtk
- scipopt-gcg
- scipopt-scip
- scipopt-ug
- scotch
- scotch.bin
- scotch.dev
- slepc
- vtk-full

---

Error logs: `aarch64-linux`

pinocchio
<pre>                 from /build/source/include/pinocchio/fwd.hpp:149,
                 from /build/source/include/pinocchio/spatial/fwd.hpp:9,
                 from /build/source/include/pinocchio/multibody/model.hpp:9,
                 from /build/source/include/pinocchio/algorithm/joint-configuration.hpp:8,
                 from /build/source/src/algorithm/joint-configuration.cpp:5:
/build/source/include/pinocchio/autodiff/casadi/utils/static-if.hpp: In static member function &#x27;static pinocchio::internal::if_then_else_impl&lt;casadi::Matrix&lt;T&gt;, casadi::Matrix&lt;T&gt;, ThenType, ElseType&gt;::ReturnType pinocchio::internal::if_then_else_impl&lt;casadi::Matrix&lt;T&gt;, casadi::Matrix&lt;T&gt;, ThenType, ElseType&gt;::run(pinocchio::internal::ComparisonOperators, const CasadiType&amp;, const CasadiType&amp;, const ThenType&amp;, const ElseType&amp;) [with Scalar = casadi::SXElem; ThenType = casadi::Matrix&lt;casadi::SXElem&gt;; ElseType = casadi::Matrix&lt;casadi::SXElem&gt;]&#x27;:
/build/source/include/pinocchio/autodiff/casadi/utils/static-if.hpp:47:7: warning: control reaches end of non-void function [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wno-return-type-Wreturn-type8;;]
   47 |       }
      |       ^
make[2]: Leaving directory &#x27;/build/source/build&#x27;
make[1]: *** [CMakeFiles/Makefile2:3222: src/CMakeFiles/pinocchio_default.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 23%] Linking CXX shared library libpinocchio_casadi.so
cd /build/source/build/src &amp;&amp; /nix/store/9v4ip3df0nx55vwqm1gvfiff0j0as7ik-cmake-3.31.7/bin/cmake -E cmake_link_script CMakeFiles/pinocchio_casadi.dir/link.txt --verbose=1
/nix/store/hf8w753nxqwkc5y5kjx33fx8fxw2dczp-gcc-wrapper-14.3.0/bin/g++ -fPIC -pedantic -Wno-long-long -Wall -Wextra -Wcast-align -Wcast-qual -Wformat -Wwrite-strings -Wconversion  -O3 -DNDEBUG -Wl,--dependency-file=CMakeFiles/pinocchio_casadi.dir/link.d -shared -Wl,-soname,libpinocchio_casadi.so.3.7.0 -o libpinocchio_casadi.so.3.7.0 CMakeFiles/pinocchio_casadi.dir/algorithm/cholesky.cpp.o CMakeFiles/pinocchio_casadi.dir/algorithm/aba.cpp.o CMakeFiles/pinocchio_casadi.dir/algorithm/regressor.cpp.o &quot;CMakeFiles/pinocchio_casadi.dir/algorithm/contact-dynamics.cpp.o&quot; &quot;CMakeFiles/pinocchio_casadi.dir/algorithm/frames-derivatives.cpp.o&quot; &quot;CMakeFiles/pinocchio_casadi.dir/algorithm/impulse-dynamics.cpp.o&quot; CMakeFiles/pinocchio_casadi.dir/algorithm/model.cpp.o &quot;CMakeFiles/pinocchio_casadi.dir/algorithm/constrained-dynamics.cpp.o&quot; &quot;CMakeFiles/pinocchio_casadi.dir/algorithm/rnea-derivatives.cpp.o&quot; &quot;CMakeFiles/pinocchio_casadi.dir/algorithm/compute-all-terms.cpp.o&quot; CMakeFiles/pinocchio_casadi.dir/algorithm/jacobian.cpp.o CMakeFiles/pinocchio_casadi.dir/algorithm/energy.cpp.o &quot;CMakeFiles/pinocchio_casadi.dir/algorithm/centroidal-derivatives.cpp.o&quot; CMakeFiles/pinocchio_casadi.dir/algorithm/frames.cpp.o &quot;CMakeFiles/pinocchio_casadi.dir/algorithm/constrained-dynamics-derivatives.cpp.o&quot; &quot;CMakeFiles/pinocchio_casadi.dir/algorithm/center-of-mass.cpp.o&quot; CMakeFiles/pinocchio_casadi.dir/algorithm/geometry.cpp.o CMakeFiles/pinocchio_casadi.dir/algorithm/kinematics.cpp.o CMakeFiles/pinocchio_casadi.dir/algorithm/rnea.cpp.o CMakeFiles/pinocchio_casadi.dir/algorithm/centroidal.cpp.o &quot;CMakeFiles/pinocchio_casadi.dir/algorithm/aba-derivatives.cpp.o&quot; CMakeFiles/pinocchio_casadi.dir/algorithm/crba.cpp.o &quot;CMakeFiles/pinocchio_casadi.dir/algorithm/contact-cholesky.cpp.o&quot; &quot;CMakeFiles/pinocchio_casadi.dir/algorithm/joint-configuration.cpp.o&quot; &quot;CMakeFiles/pinocchio_casadi.dir/algorithm/center-of-mass-derivatives.cpp.o&quot; CMakeFiles/pinocchio_casadi.dir/algorithm/proximal.cpp.o &quot;CMakeFiles/pinocchio_casadi.dir/algorithm/kinematics-derivatives.cpp.o&quot; &quot;CMakeFiles/pinocchio_casadi.dir/algorithm/contact-jacobian.cpp.o&quot; CMakeFiles/pinocchio_casadi.dir/multibody/model.cpp.o CMakeFiles/pinocchio_casadi.dir/multibody/data.cpp.o &quot;CMakeFiles/pinocchio_casadi.dir/multibody/sample-models.cpp.o&quot;  -Wl,-rpath,::::::: -lcasadi /nix/store/iz1ilvs065d6jw8p1ashz906y6nazhwr-boost-1.87.0/lib/libboost_serialization.so.1.87.0
cd /build/source/build/src &amp;&amp; /nix/store/9v4ip3df0nx55vwqm1gvfiff0j0as7ik-cmake-3.31.7/bin/cmake -E cmake_symlink_library libpinocchio_casadi.so.3.7.0 libpinocchio_casadi.so.3.7.0 libpinocchio_casadi.so
make[2]: Leaving directory &#x27;/build/source/build&#x27;
[ 23%] Built target pinocchio_casadi
make[1]: Leaving directory &#x27;/build/source/build&#x27;
make: *** [Makefile:149: all] Error 2</pre>

python312Packages.pinocchio
<pre>/nix/store/kpqn36kjki3brwi41yc8xdz4c9346gyv-boost-1.87.0-dev/include/boost/python/suite/indexing/container_utils.hpp:41:36: note: &#x27;x&#x27; declared here
   41 |                 extract&lt;data_type&gt; x(elem);
      |                                    ^
In file included from /build/source/include/pinocchio/autodiff/casadi.hpp:442,
                 from /build/source/include/pinocchio/bindings/python/context/casadi.hpp:8,
                 from /build/source/include/pinocchio/bindings/python/context.hpp:16,
                 from /build/source/include/pinocchio/bindings/python/fwd.hpp:9,
                 from /build/source/bindings/python/multibody/joint/expose-joints.cpp:5:
/build/source/include/pinocchio/autodiff/casadi/utils/static-if.hpp: In static member function &#x27;static pinocchio::internal::if_then_else_impl&lt;casadi::Matrix&lt;T&gt;, casadi::Matrix&lt;T&gt;, ThenType, ElseType&gt;::ReturnType pinocchio::internal::if_then_else_impl&lt;casadi::Matrix&lt;T&gt;, casadi::Matrix&lt;T&gt;, ThenType, ElseType&gt;::run(pinocchio::internal::ComparisonOperators, const CasadiType&amp;, const CasadiType&amp;, const ThenType&amp;, const ElseType&amp;) [with Scalar = casadi::SXElem; ThenType = casadi::Matrix&lt;casadi::SXElem&gt;; ElseType = casadi::Matrix&lt;casadi::SXElem&gt;]&#x27;:
/build/source/include/pinocchio/autodiff/casadi/utils/static-if.hpp:47:7: warning: control reaches end of non-void function [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wno-return-type-Wreturn-type8;;]
   47 |       }
      |       ^
[100%] Linking CXX shared library pinocchio/pinocchio_pywrap_casadi.cpython-312-aarch64-linux-gnu.so
cd /build/source/build/bindings/python &amp;&amp; /nix/store/9v4ip3df0nx55vwqm1gvfiff0j0as7ik-cmake-3.31.7/bin/cmake -E cmake_link_script CMakeFiles/pinocchio_pywrap_casadi.dir/link.txt --verbose=1
/nix/store/hf8w753nxqwkc5y5kjx33fx8fxw2dczp-gcc-wrapper-14.3.0/bin/g++ -fPIC -pedantic -Wno-long-long -Wall -Wextra -Wcast-align -Wcast-qual -Wformat -Wwrite-strings -Wconversion  -O3 -DNDEBUG -Wl,--dependency-file=CMakeFiles/pinocchio_pywrap_casadi.dir/link.d -shared -Wl,-soname,pinocchio_pywrap_casadi.cpython-312-aarch64-linux-gnu.so.3.7.0 -o pinocchio/pinocchio_pywrap_casadi.cpython-312-aarch64-linux-gnu.so.3.7.0 &quot;CMakeFiles/pinocchio_pywrap_casadi.dir/spatial/expose-symmetric3.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_casadi.dir/spatial/expose-force.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_casadi.dir/spatial/expose-inertia.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_casadi.dir/spatial/expose-SE3.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_casadi.dir/spatial/expose-motion.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_casadi.dir/spatial/expose-explog.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_casadi.dir/spatial/expose-skew.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_casadi.dir/algorithm/expose-impulse-dynamics.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_casadi.dir/algorithm/expose-model.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_casadi.dir/algorithm/expose-centroidal.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_casadi.dir/algorithm/expose-aba.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_casadi.dir/algorithm/expose-algorithms.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_casadi.dir/algorithm/admm-solver.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_casadi.dir/algorithm/pgs-solver.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_casadi.dir/algorithm/expose-com.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_casadi.dir/algorithm/expose-frames.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_casadi.dir/algorithm/expose-energy.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_casadi.dir/algorithm/expose-contact-dynamics.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_casadi.dir/algorithm/expose-constrained-dynamics-derivatives.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_casadi.dir/algorithm/expose-rnea-derivatives.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_casadi.dir/algorithm/expose-kinematics.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_casadi.dir/algorithm/expose-geometry.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_casadi.dir/algorithm/expose-aba-derivatives.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_casadi.dir/algorithm/expose-contact-solvers.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_casadi.dir/algorithm/expose-contact-inverse-dynamics.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_casadi.dir/algorithm/expose-joints.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_casadi.dir/algorithm/expose-constrained-dynamics.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_casadi.dir/algorithm/expose-rnea.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_casadi.dir/algorithm/expose-contact-jacobian.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_casadi.dir/algorithm/constraints/expose-cones.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_casadi.dir/algorithm/expose-cholesky.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_casadi.dir/algorithm/expose-regressor.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_casadi.dir/algorithm/expose-kinematics-derivatives.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_casadi.dir/algorithm/expose-cat.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_casadi.dir/algorithm/expose-frames-derivatives.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_casadi.dir/algorithm/expose-centroidal-derivatives.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_casadi.dir/algorithm/expose-jacobian.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_casadi.dir/algorithm/expose-delassus.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_casadi.dir/algorithm/expose-impulse-dynamics-derivatives.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_casadi.dir/algorithm/expose-kinematic-regressor.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_casadi.dir/algorithm/expose-crba.cpp.o&quot; CMakeFiles/pinocchio_pywrap_casadi.dir/module.cpp.o CMakeFiles/pinocchio_pywrap_casadi.dir/utils/version.cpp.o CMakeFiles/pinocchio_pywrap_casadi.dir/utils/dependencies.cpp.o CMakeFiles/pinocchio_pywrap_casadi.dir/utils/conversions.cpp.o CMakeFiles/pinocchio_pywrap_casadi.dir/utils/path.cpp.o &quot;CMakeFiles/pinocchio_pywrap_casadi.dir/math/expose-linalg.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_casadi.dir/math/expose-tridiagonal-matrix.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_casadi.dir/math/expose-lanczos-decomposition.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_casadi.dir/math/expose-rpy.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_casadi.dir/math/expose-eigen-types.cpp.o&quot; CMakeFiles/pinocchio_pywrap_casadi.dir/serialization/serialization.cpp.o &quot;CMakeFiles/pinocchio_pywrap_casadi.dir/multibody/expose-model.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_casadi.dir/multibody/expose-liegroups.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_casadi.dir/multibody/expose-geometry.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_casadi.dir/multibody/expose-frame.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_casadi.dir/multibody/expose-data.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_casadi.dir/multibody/joint/expose-joints.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_casadi.dir/multibody/sample-models.cpp.o&quot; CMakeFiles/pinocchio_pywrap_casadi.dir/parsers/sdf/model.cpp.o CMakeFiles/pinocchio_pywrap_casadi.dir/parsers/sdf/geometry.cpp.o &quot;CMakeFiles/pinocchio_pywrap_casadi.dir/parsers/expose-parsers.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_casadi.dir/parsers/urdf/console-bridge.cpp.o&quot; CMakeFiles/pinocchio_pywrap_casadi.dir/parsers/urdf/model.cpp.o CMakeFiles/pinocchio_pywrap_casadi.dir/parsers/urdf/geometry.cpp.o CMakeFiles/pinocchio_pywrap_casadi.dir/parsers/srdf.cpp.o CMakeFiles/pinocchio_pywrap_casadi.dir/parsers/mjcf/model.cpp.o CMakeFiles/pinocchio_pywrap_casadi.dir/parsers/mjcf/geometry.cpp.o &quot;CMakeFiles/pinocchio_pywrap_casadi.dir/extra/expose-extras.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_casadi.dir/collision/expose-broadphase.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_casadi.dir/collision/expose-broadphase-callbacks.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_casadi.dir/collision/expose-collision.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_casadi.dir/collision/expose-fcl.cpp.o&quot;  -Wl,-rpath,/build/source/build/src: /nix/store/bmi03m44icinhfg4smi852qkbij3q0jh-python3.12-eigenpy-3.12.0/lib/libeigenpy.so -lcasadi /nix/store/wz45rv3nhzrc71pdn7xr6lwnj49f1dvw-boost-1.87.0/lib/libboost_python312.so.1.87.0 /nix/store/wz45rv3nhzrc71pdn7xr6lwnj49f1dvw-boost-1.87.0/lib/libboost_container.so.1.87.0 /nix/store/wz45rv3nhzrc71pdn7xr6lwnj49f1dvw-boost-1.87.0/lib/libboost_graph.so.1.87.0 ../../src/libpinocchio_parsers.so.3.7.0 /nix/store/p53v6l3xmc3ajmsyzqxvzmclv007941q-urdfdom-4.0.0/lib/liburdfdom_sensor.so.4.0 /nix/store/p53v6l3xmc3ajmsyzqxvzmclv007941q-urdfdom-4.0.0/lib/liburdfdom_model.so.4.0 /nix/store/p53v6l3xmc3ajmsyzqxvzmclv007941q-urdfdom-4.0.0/lib/liburdfdom_world.so.4.0 /nix/store/sb76ddh4x24wanpq94322p2l21abpgr1-console-bridge-1.0.2/lib/libconsole_bridge.so.1.0 ../../src/libpinocchio_collision.so.3.7.0 ../../src/libpinocchio_visualizers.so.3.7.0 ../../src/libpinocchio_default.so.3.7.0 /nix/store/fpkn0a28pajw4vk6gmmmm1im1gxpkgpq-coal-3.0.1/lib/libcoal.so.3.0.1 /nix/store/wz45rv3nhzrc71pdn7xr6lwnj49f1dvw-boost-1.87.0/lib/libboost_filesystem.so.1.87.0 /nix/store/wz45rv3nhzrc71pdn7xr6lwnj49f1dvw-boost-1.87.0/lib/libboost_atomic.so.1.87.0 /nix/store/wz45rv3nhzrc71pdn7xr6lwnj49f1dvw-boost-1.87.0/lib/libboost_serialization.so.1.87.0 /nix/store/wz45rv3nhzrc71pdn7xr6lwnj49f1dvw-boost-1.87.0/lib/libboost_chrono.so.1.87.0 /nix/store/wz45rv3nhzrc71pdn7xr6lwnj49f1dvw-boost-1.87.0/lib/libboost_system.so.1.87.0 /nix/store/is3qhdjlwxrw4rzwhy56n51w62jn6apm-octomap-1.10.0/lib/liboctomap.so.1.10.0 /nix/store/is3qhdjlwxrw4rzwhy56n51w62jn6apm-octomap-1.10.0/lib/liboctomath.so.1.10.0
cd /build/source/build/bindings/python &amp;&amp; /nix/store/9v4ip3df0nx55vwqm1gvfiff0j0as7ik-cmake-3.31.7/bin/cmake -E cmake_symlink_library pinocchio/pinocchio_pywrap_casadi.cpython-312-aarch64-linux-gnu.so.3.7.0 pinocchio/pinocchio_pywrap_casadi.cpython-312-aarch64-linux-gnu.so.3.7.0 pinocchio/pinocchio_pywrap_casadi.cpython-312-aarch64-linux-gnu.so
make[2]: Leaving directory &#x27;/build/source/build&#x27;
[100%] Built target pinocchio_pywrap_casadi
make[1]: Leaving directory &#x27;/build/source/build&#x27;
make: *** [Makefile:149: all] Error 2</pre>

python313Packages.pinocchio
<pre>    inlined from &#x27;static void boost::mpl::aux::for_each_impl&lt;false&gt;::execute(Iterator*, LastIterator*, TransformFunc*, F) [with Iterator = boost::mpl::l_iter&lt;boost::mpl::l_item&lt;mpl_::long_&lt;8&gt;, pinocchio::JointModelRevoluteUnboundedUnalignedTpl&lt;double&gt;, boost::mpl::l_item&lt;mpl_::long_&lt;7&gt;, pinocchio::JointModelHelicalTpl&lt;double, 0, 0&gt;, boost::mpl::l_item&lt;mpl_::long_&lt;6&gt;, pinocchio::JointModelHelicalTpl&lt;double, 0, 1&gt;, boost::mpl::l_item&lt;mpl_::long_&lt;5&gt;, pinocchio::JointModelHelicalTpl&lt;double, 0, 2&gt;, boost::mpl::l_item&lt;mpl_::long_&lt;4&gt;, pinocchio::JointModelHelicalUnalignedTpl&lt;double&gt;, boost::mpl::l_item&lt;mpl_::long_&lt;3&gt;, pinocchio::JointModelUniversalTpl&lt;double&gt;, boost::mpl::l_item&lt;mpl_::long_&lt;2&gt;, pinocchio::JointModelCompositeTpl&lt;double&gt;, boost::mpl::l_item&lt;mpl_::long_&lt;1&gt;, pinocchio::JointModelMimicTpl&lt;double&gt;, boost::mpl::l_end&gt; &gt; &gt; &gt; &gt; &gt; &gt; &gt; &gt;; LastIterator = boost::mpl::l_iter&lt;boost::mpl::l_end&gt;; TransformFunc = boost::mpl::identity&lt;mpl_::na&gt;; F = pinocchio::python::JointModelExposer]&#x27; at /nix/store/9wv7a6gkxdpiy0k8a1xd5glv7lk3c4m6-boost-1.87.0-dev/include/boost/mpl/for_each.hpp:82:22,
    inlined from &#x27;static void boost::mpl::aux::for_each_impl&lt;false&gt;::execute(Iterator*, LastIterator*, TransformFunc*, F) [with Iterator = boost::mpl::l_iter&lt;boost::mpl::l_item&lt;mpl_::long_&lt;9&gt;, pinocchio::JointModelRevoluteUnboundedTpl&lt;double, 0, 2&gt;, boost::mpl::l_item&lt;mpl_::long_&lt;8&gt;, pinocchio::JointModelRevoluteUnboundedUnalignedTpl&lt;double&gt;, boost::mpl::l_item&lt;mpl_::long_&lt;7&gt;, pinocchio::JointModelHelicalTpl&lt;double, 0, 0&gt;, boost::mpl::l_item&lt;mpl_::long_&lt;6&gt;, pinocchio::JointModelHelicalTpl&lt;double, 0, 1&gt;, boost::mpl::l_item&lt;mpl_::long_&lt;5&gt;, pinocchio::JointModelHelicalTpl&lt;double, 0, 2&gt;, boost::mpl::l_item&lt;mpl_::long_&lt;4&gt;, pinocchio::JointModelHelicalUnalignedTpl&lt;double&gt;, boost::mpl::l_item&lt;mpl_::long_&lt;3&gt;, pinocchio::JointModelUniversalTpl&lt;double&gt;, boost::mpl::l_item&lt;mpl_::long_&lt;2&gt;, pinocchio::JointModelCompositeTpl&lt;double&gt;, boost::mpl::l_item&lt;mpl_::long_&lt;1&gt;, pinocchio::JointModelMimicTpl&lt;double&gt;, boost::mpl::l_end&gt; &gt; &gt; &gt; &gt; &gt; &gt; &gt; &gt; &gt;; LastIterator = boost::mpl::l_iter&lt;boost::mpl::l_end&gt;; TransformFunc = boost::mpl::identity&lt;mpl_::na&gt;; F = pinocchio::python::JointModelExposer]&#x27; at /nix/store/9wv7a6gkxdpiy0k8a1xd5glv7lk3c4m6-boost-1.87.0-dev/include/boost/mpl/for_each.hpp:82:22,
    inlined from &#x27;static void boost::mpl::aux::for_each_impl&lt;false&gt;::execute(Iterator*, LastIterator*, TransformFunc*, F) [with Iterator = boost::mpl::l_iter&lt;boost::mpl::l_item&lt;mpl_::long_&lt;10&gt;, pinocchio::JointModelRevoluteUnboundedTpl&lt;double, 0, 1&gt;, boost::mpl::l_item&lt;mpl_::long_&lt;9&gt;, pinocchio::JointModelRevoluteUnboundedTpl&lt;double, 0, 2&gt;, boost::mpl::l_item&lt;mpl_::long_&lt;8&gt;, pinocchio::JointModelRevoluteUnboundedUnalignedTpl&lt;double&gt;, boost::mpl::l_item&lt;mpl_::long_&lt;7&gt;, pinocchio::JointModelHelicalTpl&lt;double, 0, 0&gt;, boost::mpl::l_item&lt;mpl_::long_&lt;6&gt;, pinocchio::JointModelHelicalTpl&lt;double, 0, 1&gt;, boost::mpl::l_item&lt;mpl_::long_&lt;5&gt;, pinocchio::JointModelHelicalTpl&lt;double, 0, 2&gt;, boost::mpl::l_item&lt;mpl_::long_&lt;4&gt;, pinocchio::JointModelHelicalUnalignedTpl&lt;double&gt;, boost::mpl::l_item&lt;mpl_::long_&lt;3&gt;, pinocchio::JointModelUniversalTpl&lt;double&gt;, boost::mpl::l_item&lt;mpl_::long_&lt;2&gt;, pinocchio::JointModelCompositeTpl&lt;double&gt;, boost::mpl::l_item&lt;mpl_::long_&lt;1&gt;, pinocchio::JointModelMimicTpl&lt;double&gt;, boost::mpl::l_end&gt; &gt; &gt; &gt; &gt; &gt; &gt; &gt; &gt; &gt; &gt;; LastIterator = boost::mpl::l_iter&lt;boost::mpl::l_end&gt;; TransformFunc = boost::mpl::identity&lt;mpl_::na&gt;; F = pinocchio::python::JointModelExposer]&#x27; at /nix/store/9wv7a6gkxdpiy0k8a1xd5glv7lk3c4m6-boost-1.87.0-dev/include/boost/mpl/for_each.hpp:82:22,
    inlined from &#x27;static void boost::mpl::aux::for_each_impl&lt;false&gt;::execute(Iterator*, LastIterator*, TransformFunc*, F) [with Iterator = boost::mpl::l_iter&lt;boost::mpl::l_item&lt;mpl_::long_&lt;11&gt;, pinocchio::JointModelRevoluteUnboundedTpl&lt;double, 0, 0&gt;, boost::mpl::l_item&lt;mpl_::long_&lt;10&gt;, pinocchio::JointModelRevoluteUnboundedTpl&lt;double, 0, 1&gt;, boost::mpl::l_item&lt;mpl_::long_&lt;9&gt;, pinocchio::JointModelRevoluteUnboundedTpl&lt;double, 0, 2&gt;, boost::mpl::l_item&lt;mpl_::long_&lt;8&gt;, pinocchio::JointModelRevoluteUnboundedUnalignedTpl&lt;double&gt;, boost::mpl::l_item&lt;mpl_::long_&lt;7&gt;, pinocchio::JointModelHelicalTpl&lt;double, 0, 0&gt;, boost::mpl::l_item&lt;mpl_::long_&lt;6&gt;, pinocchio::JointModelHelicalTpl&lt;double, 0, 1&gt;, boost::mpl::l_item&lt;mpl_::long_&lt;5&gt;, pinocchio::JointModelHelicalTpl&lt;double, 0, 2&gt;, boost::mpl::l_item&lt;mpl_::long_&lt;4&gt;, pinocchio::JointModelHelicalUnalignedTpl&lt;double&gt;, boost::mpl::l_item&lt;mpl_::long_&lt;3&gt;, pinocchio::JointModelUniversalTpl&lt;double&gt;, boost::mpl::l_item&lt;mpl_::long_&lt;2&gt;, pinocchio::JointModelCompositeTpl&lt;double&gt;, boost::mpl::l_item&lt;mpl_::long_&lt;1&gt;, pinocchio::JointModelMimicTpl&lt;double&gt;, boost::mpl::l_end&gt; &gt; &gt; &gt; &gt; &gt; &gt; &gt; &gt; &gt; &gt; &gt;; LastIterator = boost::mpl::l_iter&lt;boost::mpl::l_end&gt;; TransformFunc = boost::mpl::identity&lt;mpl_::na&gt;; F = pinocchio::python::JointModelExposer]&#x27; at /nix/store/9wv7a6gkxdpiy0k8a1xd5glv7lk3c4m6-boost-1.87.0-dev/include/boost/mpl/for_each.hpp:82:22,
    inlined from &#x27;static void boost::mpl::aux::for_each_impl&lt;false&gt;::execute(Iterator*, LastIterator*, TransformFunc*, F) [with Iterator = boost::mpl::l_iter&lt;boost::mpl::l_item&lt;mpl_::long_&lt;12&gt;, pinocchio::JointModelTranslationTpl&lt;double&gt;, boost::mpl::l_item&lt;mpl_::long_&lt;11&gt;, pinocchio::JointModelRevoluteUnboundedTpl&lt;double, 0, 0&gt;, boost::mpl::l_item&lt;mpl_::long_&lt;10&gt;, pinocchio::JointModelRevoluteUnboundedTpl&lt;double, 0, 1&gt;, boost::mpl::l_item&lt;mpl_::long_&lt;9&gt;, pinocchio::JointModelRevoluteUnboundedTpl&lt;double, 0, 2&gt;, boost::mpl::l_item&lt;mpl_::long_&lt;8&gt;, pinocchio::JointModelRevoluteUnboundedUnalignedTpl&lt;double&gt;, boost::mpl::l_item&lt;mpl_::long_&lt;7&gt;, pinocchio::JointModelHelicalTpl&lt;double, 0, 0&gt;, boost::mpl::l_item&lt;mpl_::long_&lt;6&gt;, pinocchio::JointModelHelicalTpl&lt;double, 0, 1&gt;, boost::mpl::l_item&lt;mpl_::long_&lt;5&gt;, pinocchio::JointModelHelicalTpl&lt;double, 0, 2&gt;, boost::mpl::l_item&lt;mpl_::long_&lt;4&gt;, pinocchio::JointModelHelicalUnalignedTpl&lt;double&gt;, boost::mpl::l_item&lt;mpl_::long_&lt;3&gt;, pinocchio::JointModelUniversalTpl&lt;double&gt;, boost::mpl::l_item&lt;mpl_::long_&lt;2&gt;, pinocchio::JointModelCompositeTpl&lt;double&gt;, boost::mpl::l_item&lt;mpl_::long_&lt;1&gt;, pinocchio::JointModelMimicTpl&lt;double&gt;, boost::mpl::l_end&gt; &gt; &gt; &gt; &gt; &gt; &gt; &gt; &gt; &gt; &gt; &gt; &gt;; LastIterator = boost::mpl::l_iter&lt;boost::mpl::l_end&gt;; TransformFunc = boost::mpl::identity&lt;mpl_::na&gt;; F = pinocchio::python::JointModelExposer]&#x27; at /nix/store/9wv7a6gkxdpiy0k8a1xd5glv7lk3c4m6-boost-1.87.0-dev/include/boost/mpl/for_each.hpp:82:22:
/build/source/include/pinocchio/multibody/joint/joint-mimic.hpp:557:10: warning: &#x27;*(const __vector(2) int*)((char*)&amp;x + offsetof(boost::value_initialized&lt;pinocchio::JointModelMimicTpl&lt;double, 0, pinocchio::JointCollectionDefaultTpl&gt; &gt;,boost::value_initialized&lt;pinocchio::JointModelMimicTpl&lt;double, 0, pinocchio::JointCollectionDefaultTpl&gt; &gt;::m_data.boost::initialized&lt;pinocchio::JointModelMimicTpl&lt;double, 0, pinocchio::JointCollectionDefaultTpl&gt; &gt;::data_.pinocchio::JointModelMimicTpl&lt;double, 0, pinocchio::JointCollectionDefaultTpl&gt;::m_nqExtended))&#x27; is used uninitialized [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wno-uninitialized-Wuninitialized8;;]
  557 |   struct JointModelMimicTpl
      |          ^~~~~~~~~~~~~~~~~~
/nix/store/9wv7a6gkxdpiy0k8a1xd5glv7lk3c4m6-boost-1.87.0-dev/include/boost/mpl/for_each.hpp: In function &#x27;static void boost::mpl::aux::for_each_impl&lt;false&gt;::execute(Iterator*, LastIterator*, TransformFunc*, F) [with Iterator = boost::mpl::l_iter&lt;boost::mpl::l_item&lt;mpl_::long_&lt;12&gt;, pinocchio::JointModelTranslationTpl&lt;double&gt;, boost::mpl::l_item&lt;mpl_::long_&lt;11&gt;, pinocchio::JointModelRevoluteUnboundedTpl&lt;double, 0, 0&gt;, boost::mpl::l_item&lt;mpl_::long_&lt;10&gt;, pinocchio::JointModelRevoluteUnboundedTpl&lt;double, 0, 1&gt;, boost::mpl::l_item&lt;mpl_::long_&lt;9&gt;, pinocchio::JointModelRevoluteUnboundedTpl&lt;double, 0, 2&gt;, boost::mpl::l_item&lt;mpl_::long_&lt;8&gt;, pinocchio::JointModelRevoluteUnboundedUnalignedTpl&lt;double&gt;, boost::mpl::l_item&lt;mpl_::long_&lt;7&gt;, pinocchio::JointModelHelicalTpl&lt;double, 0, 0&gt;, boost::mpl::l_item&lt;mpl_::long_&lt;6&gt;, pinocchio::JointModelHelicalTpl&lt;double, 0, 1&gt;, boost::mpl::l_item&lt;mpl_::long_&lt;5&gt;, pinocchio::JointModelHelicalTpl&lt;double, 0, 2&gt;, boost::mpl::l_item&lt;mpl_::long_&lt;4&gt;, pinocchio::JointModelHelicalUnalignedTpl&lt;double&gt;, boost::mpl::l_item&lt;mpl_::long_&lt;3&gt;, pinocchio::JointModelUniversalTpl&lt;double&gt;, boost::mpl::l_item&lt;mpl_::long_&lt;2&gt;, pinocchio::JointModelCompositeTpl&lt;double&gt;, boost::mpl::l_item&lt;mpl_::long_&lt;1&gt;, pinocchio::JointModelMimicTpl&lt;double&gt;, boost::mpl::l_end&gt; &gt; &gt; &gt; &gt; &gt; &gt; &gt; &gt; &gt; &gt; &gt; &gt;; LastIterator = boost::mpl::l_iter&lt;boost::mpl::l_end&gt;; TransformFunc = boost::mpl::identity&lt;mpl_::na&gt;; F = pinocchio::python::JointModelExposer]&#x27;:
/nix/store/9wv7a6gkxdpiy0k8a1xd5glv7lk3c4m6-boost-1.87.0-dev/include/boost/mpl/for_each.hpp:77:32: note: &#x27;x&#x27; declared here
   77 |         value_initialized&lt;arg&gt; x;
      |                                ^
[100%] Linking CXX shared library pinocchio/pinocchio_pywrap_default.cpython-313-aarch64-linux-gnu.so
cd /build/source/build/bindings/python &amp;&amp; /nix/store/9v4ip3df0nx55vwqm1gvfiff0j0as7ik-cmake-3.31.7/bin/cmake -E cmake_link_script CMakeFiles/pinocchio_pywrap_default.dir/link.txt --verbose=1
/nix/store/hf8w753nxqwkc5y5kjx33fx8fxw2dczp-gcc-wrapper-14.3.0/bin/g++ -fPIC -pedantic -Wno-long-long -Wall -Wextra -Wcast-align -Wcast-qual -Wformat -Wwrite-strings -Wconversion  -O3 -DNDEBUG -Wl,--dependency-file=CMakeFiles/pinocchio_pywrap_default.dir/link.d -shared -Wl,-soname,pinocchio_pywrap_default.cpython-313-aarch64-linux-gnu.so.3.7.0 -o pinocchio/pinocchio_pywrap_default.cpython-313-aarch64-linux-gnu.so.3.7.0 &quot;CMakeFiles/pinocchio_pywrap_default.dir/spatial/expose-symmetric3.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_default.dir/spatial/expose-force.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_default.dir/spatial/expose-inertia.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_default.dir/spatial/expose-SE3.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_default.dir/spatial/expose-motion.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_default.dir/spatial/expose-explog.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_default.dir/spatial/expose-skew.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_default.dir/algorithm/expose-impulse-dynamics.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_default.dir/algorithm/expose-model.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_default.dir/algorithm/expose-centroidal.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_default.dir/algorithm/expose-aba.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_default.dir/algorithm/expose-algorithms.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_default.dir/algorithm/admm-solver.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_default.dir/algorithm/pgs-solver.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_default.dir/algorithm/expose-com.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_default.dir/algorithm/expose-frames.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_default.dir/algorithm/expose-energy.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_default.dir/algorithm/expose-contact-dynamics.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_default.dir/algorithm/expose-constrained-dynamics-derivatives.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_default.dir/algorithm/expose-rnea-derivatives.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_default.dir/algorithm/expose-kinematics.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_default.dir/algorithm/expose-geometry.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_default.dir/algorithm/expose-aba-derivatives.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_default.dir/algorithm/expose-contact-solvers.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_default.dir/algorithm/expose-contact-inverse-dynamics.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_default.dir/algorithm/expose-joints.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_default.dir/algorithm/expose-constrained-dynamics.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_default.dir/algorithm/expose-rnea.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_default.dir/algorithm/expose-contact-jacobian.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_default.dir/algorithm/constraints/expose-cones.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_default.dir/algorithm/expose-cholesky.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_default.dir/algorithm/expose-regressor.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_default.dir/algorithm/expose-kinematics-derivatives.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_default.dir/algorithm/expose-cat.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_default.dir/algorithm/expose-frames-derivatives.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_default.dir/algorithm/expose-centroidal-derivatives.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_default.dir/algorithm/expose-jacobian.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_default.dir/algorithm/expose-delassus.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_default.dir/algorithm/expose-impulse-dynamics-derivatives.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_default.dir/algorithm/expose-kinematic-regressor.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_default.dir/algorithm/expose-crba.cpp.o&quot; CMakeFiles/pinocchio_pywrap_default.dir/module.cpp.o CMakeFiles/pinocchio_pywrap_default.dir/utils/version.cpp.o CMakeFiles/pinocchio_pywrap_default.dir/utils/dependencies.cpp.o CMakeFiles/pinocchio_pywrap_default.dir/utils/conversions.cpp.o CMakeFiles/pinocchio_pywrap_default.dir/utils/path.cpp.o &quot;CMakeFiles/pinocchio_pywrap_default.dir/math/expose-linalg.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_default.dir/math/expose-tridiagonal-matrix.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_default.dir/math/expose-lanczos-decomposition.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_default.dir/math/expose-rpy.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_default.dir/math/expose-eigen-types.cpp.o&quot; CMakeFiles/pinocchio_pywrap_default.dir/serialization/serialization.cpp.o &quot;CMakeFiles/pinocchio_pywrap_default.dir/multibody/expose-model.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_default.dir/multibody/expose-liegroups.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_default.dir/multibody/expose-geometry.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_default.dir/multibody/expose-frame.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_default.dir/multibody/expose-data.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_default.dir/multibody/joint/expose-joints.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_default.dir/multibody/sample-models.cpp.o&quot; CMakeFiles/pinocchio_pywrap_default.dir/parsers/sdf/model.cpp.o CMakeFiles/pinocchio_pywrap_default.dir/parsers/sdf/geometry.cpp.o &quot;CMakeFiles/pinocchio_pywrap_default.dir/parsers/expose-parsers.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_default.dir/parsers/urdf/console-bridge.cpp.o&quot; CMakeFiles/pinocchio_pywrap_default.dir/parsers/urdf/model.cpp.o CMakeFiles/pinocchio_pywrap_default.dir/parsers/urdf/geometry.cpp.o CMakeFiles/pinocchio_pywrap_default.dir/parsers/srdf.cpp.o CMakeFiles/pinocchio_pywrap_default.dir/parsers/mjcf/model.cpp.o CMakeFiles/pinocchio_pywrap_default.dir/parsers/mjcf/geometry.cpp.o &quot;CMakeFiles/pinocchio_pywrap_default.dir/extra/expose-extras.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_default.dir/collision/expose-broadphase.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_default.dir/collision/expose-broadphase-callbacks.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_default.dir/collision/expose-collision.cpp.o&quot; &quot;CMakeFiles/pinocchio_pywrap_default.dir/collision/expose-fcl.cpp.o&quot;  -Wl,-rpath,/build/source/build/src: /nix/store/rdzwzzkhvgmwwcpv9sgd44kh2sm94iq1-python3.13-eigenpy-3.12.0/lib/libeigenpy.so /nix/store/l9dynsmxcibfdy05jnyyrlm9j5hlhwb1-boost-1.87.0/lib/libboost_python313.so.1.87.0 /nix/store/l9dynsmxcibfdy05jnyyrlm9j5hlhwb1-boost-1.87.0/lib/libboost_container.so.1.87.0 /nix/store/l9dynsmxcibfdy05jnyyrlm9j5hlhwb1-boost-1.87.0/lib/libboost_graph.so.1.87.0 ../../src/libpinocchio_parsers.so.3.7.0 /nix/store/p53v6l3xmc3ajmsyzqxvzmclv007941q-urdfdom-4.0.0/lib/liburdfdom_sensor.so.4.0 /nix/store/p53v6l3xmc3ajmsyzqxvzmclv007941q-urdfdom-4.0.0/lib/liburdfdom_model.so.4.0 /nix/store/p53v6l3xmc3ajmsyzqxvzmclv007941q-urdfdom-4.0.0/lib/liburdfdom_world.so.4.0 /nix/store/sb76ddh4x24wanpq94322p2l21abpgr1-console-bridge-1.0.2/lib/libconsole_bridge.so.1.0 ../../src/libpinocchio_collision.so.3.7.0 ../../src/libpinocchio_visualizers.so.3.7.0 ../../src/libpinocchio_default.so.3.7.0 /nix/store/dpflph6fgb4irnkmqc1nxjiiwj5wim2k-coal-3.0.1/lib/libcoal.so.3.0.1 /nix/store/l9dynsmxcibfdy05jnyyrlm9j5hlhwb1-boost-1.87.0/lib/libboost_filesystem.so.1.87.0 /nix/store/l9dynsmxcibfdy05jnyyrlm9j5hlhwb1-boost-1.87.0/lib/libboost_atomic.so.1.87.0 /nix/store/l9dynsmxcibfdy05jnyyrlm9j5hlhwb1-boost-1.87.0/lib/libboost_serialization.so.1.87.0 /nix/store/l9dynsmxcibfdy05jnyyrlm9j5hlhwb1-boost-1.87.0/lib/libboost_chrono.so.1.87.0 /nix/store/l9dynsmxcibfdy05jnyyrlm9j5hlhwb1-boost-1.87.0/lib/libboost_system.so.1.87.0 /nix/store/is3qhdjlwxrw4rzwhy56n51w62jn6apm-octomap-1.10.0/lib/liboctomap.so.1.10.0 /nix/store/is3qhdjlwxrw4rzwhy56n51w62jn6apm-octomap-1.10.0/lib/liboctomath.so.1.10.0
cd /build/source/build/bindings/python &amp;&amp; /nix/store/9v4ip3df0nx55vwqm1gvfiff0j0as7ik-cmake-3.31.7/bin/cmake -E cmake_symlink_library pinocchio/pinocchio_pywrap_default.cpython-313-aarch64-linux-gnu.so.3.7.0 pinocchio/pinocchio_pywrap_default.cpython-313-aarch64-linux-gnu.so.3.7.0 pinocchio/pinocchio_pywrap_default.cpython-313-aarch64-linux-gnu.so
make[2]: Leaving directory &#x27;/build/source/build&#x27;
[100%] Built target pinocchio_pywrap_default
make[1]: Leaving directory &#x27;/build/source/build&#x27;
make: *** [Makefile:149: all] Error 2</pre>

vtk
<pre>[ 51%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkSynchronizedTemplatesCutter3D.cxx.o
[ 51%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkTensorGlyph.cxx.o
[ 51%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkThreshold.cxx.o
[ 51%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkThresholdPoints.cxx.o
[ 51%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkTransposeTable.cxx.o
[ 51%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkTriangleFilter.cxx.o
[ 51%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkTriangleMeshPointNormals.cxx.o
[ 51%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkTubeBender.cxx.o
[ 51%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkTubeFilter.cxx.o
[ 51%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkUnstructuredGridQuadricDecimation.cxx.o
[ 51%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkUnstructuredGridToExplicitStructuredGrid.cxx.o
[ 51%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkVectorDot.cxx.o
[ 51%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkVectorNorm.cxx.o
[ 51%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkVoronoi2D.cxx.o
[ 51%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkWindowedSincPolyDataFilter.cxx.o
g++: fatal error: Killed signal terminated program cc1plus
compilation terminated.
make[2]: *** [Filters/Core/CMakeFiles/FiltersCore.dir/build.make:429: Filters/Core/CMakeFiles/FiltersCore.dir/vtkContour3DLinearGrid.cxx.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:7845: Filters/Core/CMakeFiles/FiltersCore.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

vtkWithQt6
<pre>[ 49%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkSynchronizedTemplatesCutter3D.cxx.o
[ 49%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkTensorGlyph.cxx.o
[ 49%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkThreshold.cxx.o
[ 50%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkThresholdPoints.cxx.o
[ 50%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkTransposeTable.cxx.o
[ 50%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkTriangleFilter.cxx.o
[ 50%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkTriangleMeshPointNormals.cxx.o
[ 50%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkTubeBender.cxx.o
[ 50%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkTubeFilter.cxx.o
[ 50%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkUnstructuredGridQuadricDecimation.cxx.o
[ 50%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkUnstructuredGridToExplicitStructuredGrid.cxx.o
[ 50%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkVectorDot.cxx.o
[ 50%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkVectorNorm.cxx.o
[ 50%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkVoronoi2D.cxx.o
[ 50%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkWindowedSincPolyDataFilter.cxx.o
g++: fatal error: Killed signal terminated program cc1plus
compilation terminated.
make[2]: *** [Filters/Core/CMakeFiles/FiltersCore.dir/build.make:429: Filters/Core/CMakeFiles/FiltersCore.dir/vtkContour3DLinearGrid.cxx.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:7969: Filters/Core/CMakeFiles/FiltersCore.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>
