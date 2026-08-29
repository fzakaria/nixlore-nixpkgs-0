From: "joe-saronic" <joe-saronic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] suitesparse: 5.13.0 -> 7.10.0
Date: Sat, 29 Aug 2026 12:51:56 +0000
Message-ID: <503891.c5462518356@nixpkgs.nixlore.dev>
In-Reply-To: <503891@nixpkgs.nixlore.dev>
References: <503891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503891#issuecomment-5462518356
X-GitHub-Login: joe-saronic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 503891`
Commit: `d7c545ffa80b96af770c4f958c1ef71f2cdcdb1d`

---
### `x86_64-linux`

  :x: 19 packages failed to build:

- cloudcompare
- python313Packages.control
- python313Packages.pyprecice
- python313Packages.pyradiomics
- python313Packages.qutip
- python313Packages.scikit-survival
- python313Packages.scikits-odes
- python314Packages.control
- python314Packages.pyprecice
- python314Packages.pyradiomics
- python314Packages.qutip
- python314Packages.scikit-survival
- python314Packages.scikits-odes
- sage
- sageWithDoc
- therion
- vpv
- vtk_9_6
- xfitter

  :white_check_mark: 268 packages built:

- aligator
- ants
- apbs
- appcsxcad
- bambuddy
- blender
- blendfarm
- c3d
- casadi
- ceres-solver
- cholmod-extra
- coal
- colmap
- colmapWithCuda
- crocoddyl
- csxcad
- dolfinx
- eiquadprog
- elastix
- elmerfem
- example-robot-data
- exhibit
- ezminc
- f3d
- freecad
- g2o
- gama
- gdcm
- gegl
- getdp
- gimp (gimpPlugins.gimp)
- gimp-with-plugins
- gimp2 (gimp2Plugins.gimp)
- gimp2-with-plugins
- gimp2Plugins.bimp
- gimp2Plugins.farbfeld
- gimp2Plugins.fourier
- gimp2Plugins.gimplensfun
- gimp2Plugins.gmic
- gimp2Plugins.lightning
- gimp2Plugins.lqrPlugin
- gimp2Plugins.texturize
- gimp2Plugins.waveletSharpen
- gimpPlugins.gmic
- gimpPlugins.lightning
- gimpPlugins.resynthesizer
- haskellPackages.casadi-bindings-internal
- howdy
- itk (itk_5)
- itk_5_2
- jrl-cmakemodules
- jupyter-all
- linux-enable-ir-emitter
- mim-solvers
- minc_widgets
- mirtk
- mrtrix
- naev
- ndcurves
- octave
- octave-kernel.launcher
- octaveFull
- octavePackages.arduino
- octavePackages.audio
- octavePackages.bim
- octavePackages.bsltl
- octavePackages.cgi
- octavePackages.communications
- octavePackages.control
- octavePackages.database
- octavePackages.dataframe
- octavePackages.datatypes
- octavePackages.dicom
- octavePackages.divand
- octavePackages.doctest
- octavePackages.financial
- octavePackages.fpl
- octavePackages.fuzzy-logic-toolkit
- octavePackages.ga
- octavePackages.general
- octavePackages.generate_html
- octavePackages.geometry
- octavePackages.gsl
- octavePackages.image
- octavePackages.image-acquisition
- octavePackages.instrument-control
- octavePackages.interval
- octavePackages.io
- octavePackages.linear-algebra
- octavePackages.lssa
- octavePackages.mapping
- octavePackages.matgeom
- octavePackages.miscellaneous
- octavePackages.msh
- octavePackages.mvn
- octavePackages.nan
- octavePackages.ncarray
- octavePackages.netcdf
- octavePackages.nurbs
- octavePackages.ocl
- octavePackages.octclip
- octavePackages.octproj
- octavePackages.optics
- octavePackages.optim
- octavePackages.optiminterp
- octavePackages.quaternion
- octavePackages.queueing
- octavePackages.signal
- octavePackages.sockets
- octavePackages.splines
- octavePackages.statistics
- octavePackages.stk
- octavePackages.strings
- octavePackages.struct
- octavePackages.symbolic
- octavePackages.tsa
- octavePackages.video
- octavePackages.zeromq
- openems
- openmvg
- openmvs
- opensplatWithRocm
- openturns
- optiland
- otb
- paraview
- parmmg
- pcl
- petsc
- pflotran
- photonvision
- pinocchio
- precice
- proxsuite
- python313Packages.aerosandbox
- python313Packages.aligator
- python313Packages.amd-aiter
- python313Packages.brax
- python313Packages.casadi
- python313Packages.coal
- python313Packages.crocoddyl
- python313Packages.cvxopt
- python313Packages.cvxpy
- python313Packages.dicom2nifti
- python313Packages.eigenpy
- python313Packages.emerge
- python313Packages.emmiai-noether
- python313Packages.emsutil
- python313Packages.example-robot-data
- python313Packages.f3d
- python313Packages.fast-simplification
- python313Packages.fenics-dolfinx
- python313Packages.firedrake
- python313Packages.gdcm
- python313Packages.gstools
- python313Packages.itk
- python313Packages.jaxopt
- python313Packages.mayavi
- python313Packages.medpy
- python313Packages.medvol
- python313Packages.mim-solvers
- python313Packages.multiscale-spatial-image
- python313Packages.nanoeigenpy
- python313Packages.napari-nifti
- python313Packages.ndcurves
- python313Packages.neuralfoil
- python313Packages.ngff-zarr
- python313Packages.opencv4Full
- python313Packages.opensfm
- python313Packages.openturns
- python313Packages.optiland
- python313Packages.osqp
- python313Packages.pepit
- python313Packages.petsc4py
- python313Packages.petsctools
- python313Packages.picos
- python313Packages.pinocchio
- python313Packages.proxsuite
- python313Packages.pykrige
- python313Packages.pyotb
- python313Packages.python-csxcad
- python313Packages.pyvista
- python313Packages.qpsolvers
- python313Packages.scikits-odes-sundials
- python313Packages.simpleitk
- python313Packages.slepc4py
- python313Packages.sleqp
- python313Packages.torchWithRocm
- python313Packages.torchio
- python313Packages.tsid
- python313Packages.vtk
- python314Packages.aerosandbox
- python314Packages.aligator
- python314Packages.amd-aiter
- python314Packages.casadi
- python314Packages.coal
- python314Packages.crocoddyl
- python314Packages.cvxopt
- python314Packages.cvxpy
- python314Packages.dicom2nifti
- python314Packages.eigenpy
- python314Packages.emerge
- python314Packages.emmiai-noether
- python314Packages.emsutil
- python314Packages.example-robot-data
- python314Packages.f3d
- python314Packages.fast-simplification
- python314Packages.fenics-dolfinx
- python314Packages.firedrake
- python314Packages.gdcm
- python314Packages.gstools
- python314Packages.itk
- python314Packages.jaxopt
- python314Packages.mayavi
- python314Packages.medpy
- python314Packages.medvol
- python314Packages.mim-solvers
- python314Packages.multiscale-spatial-image
- python314Packages.nanoeigenpy
- python314Packages.napari-nifti
- python314Packages.ndcurves
- python314Packages.neuralfoil
- python314Packages.ngff-zarr
- python314Packages.opencv4Full
- python314Packages.opensfm
- python314Packages.openturns
- python314Packages.optiland
- python314Packages.osqp
- python314Packages.pepit
- python314Packages.petsc4py
- python314Packages.petsctools
- python314Packages.picos
- python314Packages.pinocchio
- python314Packages.proxsuite
- python314Packages.pykrige
- python314Packages.pyotb
- python314Packages.python-csxcad
- python314Packages.pyvista
- python314Packages.qpsolvers
- python314Packages.scikits-odes-sundials
- python314Packages.simpleitk
- python314Packages.slepc4py
- python314Packages.sleqp
- python314Packages.torchWithRocm
- python314Packages.torchio
- python314Packages.tsid
- python314Packages.vtk
- qcsxcad
- qgv
- rocmPackages.hipsolver
- rtabmap
- simpleitk
- slepc
- sleqp
- suitesparse
- sundials
- toppra
- trilinos
- trilinos-mpi
- tsid
- vacask
- vtk (vtk_9_5)
- vtk-dicom
- vtk-full
- vtkWithQt6
- xapp-thumbnailers
- xyce
- xyce-parallel

---

Error logs: `x86_64-linux`

cloudcompare
<pre>  612 |     QStringList split(QChar sep, SplitBehavior behavior,
      |                 ^~~~~
/build/source/libs/qCC_db/include/ccGLMatrixTpl.h: In instantiation of &#x27;bool ccGLMatrixTpl&lt;T&gt;::toAsciiFile(QString, int) const [with T = double]&#x27;:
/build/source/libs/qCC_db/include/ccGLMatrixTpl.h:343:15:   required from here
  343 |         virtual bool toAsciiFile(QString filename, int precision = 12) const
      |                      ^~~~~~~~~~~
/build/source/libs/qCC_db/include/ccGLMatrixTpl.h:354:117: warning: &#x27;QTextStream&amp; QTextStreamFunctions::endl(QTextStream&amp;)&#x27; is deprecated: Use Qt::endl [8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
  354 |                         stream &lt;&lt; m_mat[i] &lt;&lt; &quot; &quot; &lt;&lt; m_mat[i + 4] &lt;&lt; &quot; &quot; &lt;&lt; m_mat[i + 8] &lt;&lt; &quot; &quot; &lt;&lt; m_mat[i + 12] &lt;&lt; endl;
      |                                                                                                                     ^~~~
/nix/store/j56y1r9p8v8iin082d27fda0m54qqzj3-qtbase-5.15.19-dev/include/QtCore/qtextstream.h:293:75: note: declared here
  293 | Q_CORE_EXPORT QT_DEPRECATED_VERSION_X(5, 15, &quot;Use Qt::endl&quot;) QTextStream &amp;endl(QTextStream &amp;s);
      |                                                                           ^~~~
/build/source/libs/qCC_db/include/ccGLMatrixTpl.h:354:114: warning: &#x27;QTextStream&amp; QTextStreamFunctions::endl(QTextStream&amp;)&#x27; is deprecated: Use Qt::endl [8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
  354 |                         stream &lt;&lt; m_mat[i] &lt;&lt; &quot; &quot; &lt;&lt; m_mat[i + 4] &lt;&lt; &quot; &quot; &lt;&lt; m_mat[i + 8] &lt;&lt; &quot; &quot; &lt;&lt; m_mat[i + 12] &lt;&lt; endl;
      |                         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~
/nix/store/j56y1r9p8v8iin082d27fda0m54qqzj3-qtbase-5.15.19-dev/include/QtCore/qtextstream.h:293:75: note: declared here
  293 | Q_CORE_EXPORT QT_DEPRECATED_VERSION_X(5, 15, &quot;Use Qt::endl&quot;) QTextStream &amp;endl(QTextStream &amp;s);
      |                                                                           ^~~~
make[1]: *** [CMakeFiles/Makefile2:7762: qCC/CMakeFiles/CloudCompare.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

python313Packages.control
<pre>SKIPPED [1] control/tests/timeresp_test.py:1239: pandas not installed
SKIPPED [1] control/tests/xferfcn_test.py:88: outdated test
SKIPPED [1] control/tests/xferfcn_test.py:1000: slycot not installed
SKIPPED [2] control/tests/xferfcn_test.py:1042: .__matmul__ not implemented
XFAIL control/tests/flatsys_test.py::TestFlatSys::test_kinematic_car[basis3] - system is open loop unstable =&gt; errors can build
XFAIL control/tests/freqresp_test.py::test_dcgain_consistency - statesp evaluation at poles not fully implemented
XFAIL control/tests/interconnect_test.py::test_interconnect_implicit[3] - slycot not installed
XFAIL control/tests/optimal_test.py::test_optimal_doc[shooting-3-None-xfail] - optimization fails to converge
XFAIL control/tests/optimal_test.py::test_optimal_doc[shooting-3-zero-xfail] - optimization fails to converge
XFAIL control/tests/optimal_test.py::test_optimal_doc[shooting-3-input-endpoint] - optimization does not converge to endpoint
XFAIL control/tests/optimal_test.py::test_optimal_doc[shooting-5-input-endpoint] - optimization does not converge to endpoint
XFAIL control/tests/optimal_test.py::test_optimal_doc[collocation-3-u0-endpoint] - optimization does not converge to endpoint
XFAIL control/tests/optimal_test.py::test_optimal_doc[collocation-5-u0-endpoint] - optimization does not converge to endpoint
XFAIL control/tests/statefbk_test.py::TestStatefbk::testLQR_warning - warning not implemented
XFAIL control/tests/statefbk_test.py::TestStatefbk::testDLQR_warning - warning not implemented
XFAIL control/tests/statesp_test.py::test_tf2ss_unstable[slycot] - slycot not installed
XPASS control/tests/nyquist_test.py::test_nyquist_legacy - updated code avoids warning
FAILED control/tests/ctrlplot_test.py::test_pole_zero_subplots - Failed: DID NOT WARN. No warnings of type (&lt;class &#x27;UserWarning&#x27;&gt;,) were emi...
FAILED control/tests/nyquist_test.py::test_nyquist_basic - assert 11 == 2
= 2 failed, 3913 passed, 384 skipped, 12 xfailed, 1 xpassed, 5038 warnings in 81.21s (0:01:21) =</pre>

python313Packages.pyprecice
<pre>patching script interpreter paths in /nix/store/rrv13xmhmzwav50nqzadss3czfj27pji-python3.13-pyprecice-3.4.0-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: pythonCatchConflictsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pythonCatchConflictsPhase&quot;}
Running phase: pythonRemoveBinBytecodePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pythonRemoveBinBytecodePhase&quot;}
Running phase: pythonImportsCheckPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pythonImportsCheckPhase&quot;}
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: precice
hwloc/linux: failed to find sysfs cpu topology directory, aborting linux discovery.
hwloc/linux: failed to find sysfs cpu topology directory, aborting linux discovery.
[1787975930.028715] [localhost:270  :0]       tcp_iface.c:991  UCX  ERROR scandir(/sys/class/net) failed: No such file or directory
Running phase: pythonMetadataCheckPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pythonMetadataCheckPhase&quot;}
Executing pythonMetadataCheckPhase
The &#x27;pyprecice&#x27; derivation has version &#x27;3.4.0&#x27; but .dist-info/METADATA specifies version &#x27;0.0.1&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>

python313Packages.pyradiomics
<pre>Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;installCheckPhase&quot;}
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pythonCatchConflictsPhase&quot;}
Running phase: pythonRemoveBinBytecodePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pythonRemoveBinBytecodePhase&quot;}
Running phase: pythonImportsCheckPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pythonImportsCheckPhase&quot;}
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: radiomics
Running phase: pythonMetadataCheckPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pythonMetadataCheckPhase&quot;}
Executing pythonMetadataCheckPhase
The &#x27;pyradiomics&#x27; derivation has version &#x27;3.1.0&#x27; but .dist-info/METADATA specifies version &#x27;3.0.1a1&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>

python313Packages.qutip
<pre>FAILED ../tests/solver/test_mesolve.py::TestMESolveDecay::testME_TDDecayliouvillian[list_str] - ValueError: array must not contain infs or NaNs
FAILED ../tests/solver/test_mesolve.py::TestMESolveDecay::testME_TDDecayliouvillian[list_array] - ValueError: array must not contain infs or NaNs
FAILED ../tests/solver/test_mesolve.py::TestMESolveDecay::testME_TDDecayliouvillian[QobjEvo] - ValueError: array must not contain infs or NaNs
FAILED ../tests/solver/test_mesolve.py::TestMESolveDecay::testME_TDDecayliouvillian[func] - ValueError: array must not contain infs or NaNs
= 29 failed, 18352 passed, 93 skipped, 21 deselected, 6 xfailed, 175 warnings in 269.18s (0:04:29) =
installCheckPhase completed in 4 minutes 32 seconds
Running phase: pythonCatchConflictsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pythonCatchConflictsPhase&quot;}
Running phase: pythonRemoveBinBytecodePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pythonRemoveBinBytecodePhase&quot;}
Running phase: pythonImportsCheckPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pythonImportsCheckPhase&quot;}
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: qutip
Running phase: pythonMetadataCheckPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pythonMetadataCheckPhase&quot;}
Executing pythonMetadataCheckPhase
The &#x27;qutip&#x27; derivation has version &#x27;5.2.3.post1&#x27; but .dist-info/METADATA specifies version &#x27;5.2.3&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>

python313Packages.scikit-survival
<pre>/nix/store/cr3cbwzyg46v2ccpj7jw1q33b9gramz3-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py:573: in call_extra
    return self._hookexec(self.name, hookimpls, kwargs, firstresult)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/cr3cbwzyg46v2ccpj7jw1q33b9gramz3-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py:120: in _hookexec
    return self._inner_hookexec(hook_name, methods, kwargs, firstresult)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/rlf4zjx3rfa5ychms8f1sl2b11cdvkqi-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/python.py:124: in pytest_generate_tests
    metafunc.parametrize(*marker.args, **marker.kwargs, _param_mark=marker)
/nix/store/rlf4zjx3rfa5ychms8f1sl2b11cdvkqi-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/python.py:1316: in parametrize
    argnames, parametersets = ParameterSet._for_parametrize(
/nix/store/rlf4zjx3rfa5ychms8f1sl2b11cdvkqi-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/mark/structures.py:202: in _for_parametrize
    warnings.warn(
E   pytest.PytestRemovedIn10Warning: Passing a non-Collection iterable to parametrize is deprecated.
E   Test: tests/test_tree.py::test_fit_dtype, argvalues type: product
E   Please convert to a list or tuple.
E   See https://docs.pytest.org/en/stable/deprecations.html#parametrize-iterators
=========================== short test summary info ============================
ERROR tests/test_tree.py - pytest.PytestRemovedIn10Warning: Passing a non-Collection iterable to param...
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
======================= 217 deselected, 1 error in 0.66s =======================</pre>

python314Packages.control
<pre>SKIPPED [1] control/tests/timeresp_test.py:1239: pandas not installed
SKIPPED [1] control/tests/xferfcn_test.py:88: outdated test
SKIPPED [1] control/tests/xferfcn_test.py:1000: slycot not installed
SKIPPED [2] control/tests/xferfcn_test.py:1042: .__matmul__ not implemented
XFAIL control/tests/flatsys_test.py::TestFlatSys::test_kinematic_car[basis3] - system is open loop unstable =&gt; errors can build
XFAIL control/tests/freqresp_test.py::test_dcgain_consistency - statesp evaluation at poles not fully implemented
XFAIL control/tests/interconnect_test.py::test_interconnect_implicit[3] - slycot not installed
XFAIL control/tests/optimal_test.py::test_optimal_doc[shooting-3-None-xfail] - optimization fails to converge
XFAIL control/tests/optimal_test.py::test_optimal_doc[shooting-3-zero-xfail] - optimization fails to converge
XFAIL control/tests/optimal_test.py::test_optimal_doc[shooting-3-input-endpoint] - optimization does not converge to endpoint
XFAIL control/tests/optimal_test.py::test_optimal_doc[shooting-5-input-endpoint] - optimization does not converge to endpoint
XFAIL control/tests/optimal_test.py::test_optimal_doc[collocation-3-u0-endpoint] - optimization does not converge to endpoint
XFAIL control/tests/optimal_test.py::test_optimal_doc[collocation-5-u0-endpoint] - optimization does not converge to endpoint
XFAIL control/tests/statefbk_test.py::TestStatefbk::testLQR_warning - warning not implemented
XFAIL control/tests/statefbk_test.py::TestStatefbk::testDLQR_warning - warning not implemented
XFAIL control/tests/statesp_test.py::test_tf2ss_unstable[slycot] - slycot not installed
XPASS control/tests/nyquist_test.py::test_nyquist_legacy - updated code avoids warning
FAILED control/tests/ctrlplot_test.py::test_pole_zero_subplots - Failed: DID NOT WARN. No warnings of type (&lt;class &#x27;UserWarning&#x27;&gt;,) were emi...
FAILED control/tests/nyquist_test.py::test_nyquist_basic - assert 11 == 2
= 2 failed, 3913 passed, 384 skipped, 12 xfailed, 1 xpassed, 5038 warnings in 128.35s (0:02:08) =</pre>

python314Packages.pyprecice
<pre>patching script interpreter paths in /nix/store/zmlq3zhln9hgy7frjdxkdaxpijl7xkz3-python3.14-pyprecice-3.4.0-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: pythonCatchConflictsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pythonCatchConflictsPhase&quot;}
Running phase: pythonRemoveBinBytecodePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pythonRemoveBinBytecodePhase&quot;}
Running phase: pythonImportsCheckPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pythonImportsCheckPhase&quot;}
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: precice
hwloc/linux: failed to find sysfs cpu topology directory, aborting linux discovery.
hwloc/linux: failed to find sysfs cpu topology directory, aborting linux discovery.
[1787975861.751323] [localhost:272  :0]       tcp_iface.c:991  UCX  ERROR scandir(/sys/class/net) failed: No such file or directory
Running phase: pythonMetadataCheckPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pythonMetadataCheckPhase&quot;}
Executing pythonMetadataCheckPhase
The &#x27;pyprecice&#x27; derivation has version &#x27;3.4.0&#x27; but .dist-info/METADATA specifies version &#x27;0.0.1&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>

python314Packages.qutip
<pre>FAILED ../tests/solver/test_mesolve.py::TestMESolveDecay::testME_TDDecayliouvillian[list_str] - ValueError: array must not contain infs or NaNs
FAILED ../tests/solver/test_mesolve.py::TestMESolveDecay::testME_TDDecayliouvillian[list_array] - ValueError: array must not contain infs or NaNs
FAILED ../tests/solver/test_mesolve.py::TestMESolveDecay::testME_TDDecayliouvillian[QobjEvo] - ValueError: array must not contain infs or NaNs
FAILED ../tests/solver/test_mesolve.py::TestMESolveDecay::testME_TDDecayliouvillian[func] - ValueError: array must not contain infs or NaNs
= 29 failed, 18352 passed, 93 skipped, 21 deselected, 6 xfailed, 175 warnings, 1 rerun in 350.48s (0:05:50) =
installCheckPhase completed in 5 minutes 54 seconds
Running phase: pythonCatchConflictsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pythonCatchConflictsPhase&quot;}
Running phase: pythonRemoveBinBytecodePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pythonRemoveBinBytecodePhase&quot;}
Running phase: pythonImportsCheckPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pythonImportsCheckPhase&quot;}
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: qutip
Running phase: pythonMetadataCheckPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pythonMetadataCheckPhase&quot;}
Executing pythonMetadataCheckPhase
The &#x27;qutip&#x27; derivation has version &#x27;5.2.3.post1&#x27; but .dist-info/METADATA specifies version &#x27;5.2.3&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>

python314Packages.scikit-survival
<pre>/nix/store/kbhbia91jrab9l3zz3y0xml1ml04py90-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_hooks.py:573: in call_extra
    return self._hookexec(self.name, hookimpls, kwargs, firstresult)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/kbhbia91jrab9l3zz3y0xml1ml04py90-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_manager.py:120: in _hookexec
    return self._inner_hookexec(hook_name, methods, kwargs, firstresult)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/6aamjai1shjzq2bmg67pfkimd3l9cj76-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/python.py:124: in pytest_generate_tests
    metafunc.parametrize(*marker.args, **marker.kwargs, _param_mark=marker)
/nix/store/6aamjai1shjzq2bmg67pfkimd3l9cj76-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/python.py:1316: in parametrize
    argnames, parametersets = ParameterSet._for_parametrize(
/nix/store/6aamjai1shjzq2bmg67pfkimd3l9cj76-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/mark/structures.py:202: in _for_parametrize
    warnings.warn(
E   pytest.PytestRemovedIn10Warning: Passing a non-Collection iterable to parametrize is deprecated.
E   Test: tests/test_tree.py::test_fit_dtype, argvalues type: product
E   Please convert to a list or tuple.
E   See https://docs.pytest.org/en/stable/deprecations.html#parametrize-iterators
=========================== short test summary info ============================
ERROR tests/test_tree.py - pytest.PytestRemovedIn10Warning: Passing a non-Collection iterable to param...
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
======================= 217 deselected, 1 error in 0.61s =======================</pre>

therion
<pre>/build/source/src/therion-core/thdataobject.cxx:450:38: error: &#x27;format&#x27; is not a member of &#x27;fmt&#x27;
  450 |               throw thexception(fmt::format(&quot;longitude out of range -- {}&quot;, thcs_get_data(this-&gt;cs)-&gt;swap ? src_y : src_x));
      |                                      ^~~~~~
/build/source/src/therion-core/thdataobject.cxx:453:38: error: &#x27;format&#x27; is not a member of &#x27;fmt&#x27;
  453 |               throw thexception(fmt::format(&quot;latitude out of range -- {}&quot;, thcs_get_data(this-&gt;cs)-&gt;swap ? src_x : src_y));
      |                                      ^~~~~~
/build/source/src/therion-core/thdataobject.cxx: In member function &#x27;void thdataobject::convert_cs(int, double, double, double&amp;, double&amp;)&#x27;:
/build/source/src/therion-core/thdataobject.cxx:512:30: error: &#x27;format&#x27; is not a member of &#x27;fmt&#x27;
  512 |       throw thexception(fmt::format(&quot;mixing local and global coordinate systems not allowed -- {} [{}] conflict with cs specification at {} [{}]&quot;, this-&gt;source.name, this-&gt;source.line, thcfg.outcs_def.name, thcfg.outcs_def.line));
      |                              ^~~~~~
/build/source/src/therion-core/thdataobject.cxx: In member function &#x27;void thdataobject::parse_attribute(const char*, const char*)&#x27;:
/build/source/src/therion-core/thdataobject.cxx:541:28: error: &#x27;format&#x27; is not a member of &#x27;fmt&#x27;
  541 |     throw thexception(fmt::format(&quot;invalid characters in attribute name -- {}&quot;, name));
      |                            ^~~~~~
make[2]: *** [src/therion-core/CMakeFiles/therion-core.dir/build.make:254: src/therion-core/CMakeFiles/therion-core.dir/thdataobject.cxx.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:5327: src/therion-core/CMakeFiles/therion-core.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 48%] Linking CXX executable loch
[ 48%] Built target loch
make: *** [Makefile:136: all] Error 2</pre>

vpv
<pre>[ 89%] Building CXX object CMakeFiles/libvpv.dir/src/OpenGLDebug.cpp.o
[ 89%] Building CXX object CMakeFiles/libvpv.dir/src/icons.cpp.o
[ 89%] Building CXX object CMakeFiles/libvpv.dir/src/collection_expression.cpp.o
[ 90%] Building CXX object CMakeFiles/libvpv.dir/src/strutils.cpp.o
[ 91%] Building CXX object CMakeFiles/libvpv.dir/src/dragndrop.cpp.o
[ 92%] Building CXX object CMakeFiles/libvpv.dir/src/globals.cpp.o
[ 92%] Building C object CMakeFiles/libvpv.dir/external/imgui/examples/libs/gl3w/GL/gl3w.c.o
[ 93%] Building CXX object CMakeFiles/libvpv.dir/luafiles.cpp.o
[ 94%] Building CXX object CMakeFiles/libvpv.dir/src/FuzzyFinder.cpp.o
[ 95%] Building C object CMakeFiles/libvpv.dir/src/wrapplambda.c.o
/build/source/src/ImageCollection.cpp: In function &#x27;std::vector&lt;std::filesystem::__cxx11::path&gt; unpack_gdal_subdatasets(const std::string&amp;)&#x27;:
/build/source/src/ImageCollection.cpp:376:40: error: invalid conversion from &#x27;CSLConstList&#x27; {aka &#x27;const char* const*&#x27;} to &#x27;char**&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-fpermissive-fpermissive8;;]
  376 |     char** subdatasets = g-&gt;GetMetadata(&quot;SUBDATASETS&quot;);
      |                          ~~~~~~~~~~~~~~^~~~~~~~~~~~~~~
      |                                        |
      |                                        CSLConstList {aka const char* const*}
make[2]: *** [CMakeFiles/libvpv.dir/build.make:359: CMakeFiles/libvpv.dir/src/ImageCollection.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:1239: CMakeFiles/libvpv.dir/all] Error 2
make: *** [Makefile:146: all] Error 2</pre>

vtk_9_6
<pre>
  Targets not yet defined: usd_m, boost, python, arch, tf, gf, js, trace,
  work, plug, vt, ts, ar, kind, sdf, sdr, pcp, usd, usdGeom, usdVol,
  usdMedia, usdShade, usdLux, usdProc, usdRender, usdHydra, usdRi,
  usdSemantics, usdSkel, usdUI, usdUtils, usdPhysics, usdAbc, usdDraco,
  sdrOsl, usdShaders, vdf, ef, esf, esfUsd, exec, execUsd, execGeom, execIr,
  usdValidation, usdGeomValidators, usdPhysicsValidators, usdShadeValidators,
  usdSkelValidators, usdUtilsValidators, garch, hf, hio, cameraUtil, pxOsd,
  geomUtil, glf, hgi, hgiGL, hgiInterop, hd, hdar, hdGp, hdsi, hdSt, hdx,
  hdStorm, hdEmbree, hioOpenEXR, hioAvif, usdImaging, usdImagingGL,
  usdProcImaging, usdSkelImaging, usdVolImaging, usdAppUtils, usdviewq,
  sdrGlslfx

Call Stack (most recent call first):
  /nix/store/7dwfxpbxs7kjvq5yp21rjjs88ffyqck3-python3.14-openusd-26.05/pxrConfig.cmake:122 (include)
  CMake/vtkModule.cmake:5394 (find_package)
  IO/USD/CMakeLists.txt:4 (vtk_module_find_package)

-- Configuring incomplete, errors occurred!</pre>
