From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mumps: 5.8.0 -> 5.8.1
Date: Fri, 05 Sep 2025 01:44:34 +0000
Message-ID: <439776.c3256802658@nixpkgs.nixlore.dev>
In-Reply-To: <439776@nixpkgs.nixlore.dev>
References: <439776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439776#issuecomment-3256802658
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 439776`
Commit: `6b9fb3a556c15bf99f2d56e664c997b87aa5309c`

---
### `x86_64-linux`

  :x: 22 packages failed to build:

- expliot
- expliot.dist
- python312Packages.dipy
- python312Packages.dipy.dist
- python312Packages.gstools
- python312Packages.gstools.dist
- python312Packages.nilearn
- python312Packages.nilearn.dist
- python312Packages.niworkflows
- python312Packages.niworkflows.dist
- python312Packages.pykrige
- python312Packages.pykrige.dist
- python313Packages.dipy
- python313Packages.dipy.dist
- python313Packages.gstools
- python313Packages.gstools.dist
- python313Packages.nilearn
- python313Packages.nilearn.dist
- python313Packages.niworkflows
- python313Packages.niworkflows.dist
- python313Packages.pykrige
- python313Packages.pykrige.dist

  :white_check_mark: 285 packages built:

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
- ezminc
- f3d
- f3d.man
- freecad
- gdcm
- getdp
- haskellPackages.casadi-bindings-internal
- haskellPackages.casadi-bindings-internal.doc
- intensity-normalization (python313Packages.intensity-normalization)
- intensity-normalization.dist (python313Packages.intensity-normalization.dist)
- ipopt
- itk (itk_5)
- itk_5_2
- libsForQt5.qcsxcad (plasma5Packages.qcsxcad)
- libsForQt5.qcsxcad.dev (plasma5Packages.qcsxcad.dev)
- mim-solvers
- mirtk
- mrtrix
- mumps
- mumps-mpi
- ndcurves
- ndcurves.doc
- octavePackages.dicom
- openems
- openturns
- otb
- pagmo2
- paraview
- pcl
- petsc
- pflotran
- pinocchio
- pinocchio.doc
- precice
- proxsuite-nlp
- proxsuite-nlp.doc
- python312Packages.aerosandbox
- python312Packages.aerosandbox.dist
- python312Packages.aligator
- python312Packages.aligator.doc
- python312Packages.casadi
- python312Packages.crocoddyl
- python312Packages.crocoddyl.doc
- python312Packages.cyipopt
- python312Packages.cyipopt.dist
- python312Packages.dartsim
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
- python312Packages.example-robot-data
- python312Packages.example-robot-data.doc
- python312Packages.f3d
- python312Packages.f3d.man
- python312Packages.fast-simplification
- python312Packages.fast-simplification.dist
- python312Packages.fenics-dolfinx
- python312Packages.fenics-dolfinx.dist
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
- python312Packages.itk
- python312Packages.mayavi
- python312Packages.mayavi.dist
- python312Packages.medpy
- python312Packages.medpy.dist
- python312Packages.medvol
- python312Packages.medvol.dist
- python312Packages.mim-solvers
- python312Packages.napari-nifti
- python312Packages.napari-nifti.dist
- python312Packages.ndcurves
- python312Packages.ndcurves.doc
- python312Packages.neuralfoil
- python312Packages.neuralfoil.dist
- python312Packages.nibabel
- python312Packages.nibabel.dist
- python312Packages.nipy
- python312Packages.nipy.dist
- python312Packages.nipype
- python312Packages.nipype.dist
- python312Packages.nitime
- python312Packages.nitime.dist
- python312Packages.nitransforms
- python312Packages.nitransforms.dist
- python312Packages.openturns
- python312Packages.petsc4py
- python312Packages.pinocchio
- python312Packages.pinocchio.doc
- python312Packages.proxsuite-nlp
- python312Packages.proxsuite-nlp.doc
- python312Packages.pybids
- python312Packages.pybids.dist
- python312Packages.pydicom
- python312Packages.pydicom.dist
- python312Packages.pygmo
- python312Packages.pylibjpeg
- python312Packages.pylibjpeg-openjpeg
- python312Packages.pylibjpeg-openjpeg.dist
- python312Packages.pylibjpeg.dist
- python312Packages.pymatgen
- python312Packages.pymatgen.dist
- python312Packages.pymedio
- python312Packages.pymedio.dist
- python312Packages.pynetdicom
- python312Packages.pynetdicom.dist
- python312Packages.pyorthanc
- python312Packages.pyorthanc.dist
- python312Packages.pyotb
- python312Packages.pyotb.dist
- python312Packages.pyprecice
- python312Packages.pyprecice.dist
- python312Packages.pyradiomics
- python312Packages.pyradiomics.dist
- python312Packages.python-csxcad
- python312Packages.python-csxcad.dist
- python312Packages.python-openems
- python312Packages.python-openems.dist
- python312Packages.pyvista
- python312Packages.pyvista.dist
- python312Packages.sfepy
- python312Packages.sfepy.dist
- python312Packages.simpleitk
- python312Packages.simpleitk.dist
- python312Packages.slepc4py
- python312Packages.sumo
- python312Packages.sumo.dist
- python312Packages.templateflow
- python312Packages.templateflow.dist
- python312Packages.torchio
- python312Packages.torchio.dist
- python312Packages.trx-python
- python312Packages.trx-python.dist
- python312Packages.tsid
- python312Packages.tsid.doc
- python312Packages.vtk
- python312Packages.xnatpy
- python312Packages.xnatpy.dist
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
- python313Packages.fslpy
- python313Packages.fslpy.dist
- python313Packages.gdcm
- python313Packages.heudiconv
- python313Packages.heudiconv.dist
- python313Packages.highdicom
- python313Packages.highdicom.dist
- python313Packages.itk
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
- python313Packages.nibabel
- python313Packages.nibabel.dist
- python313Packages.nipy
- python313Packages.nipy.dist
- python313Packages.nipype
- python313Packages.nipype.dist
- python313Packages.nitime
- python313Packages.nitime.dist
- python313Packages.nitransforms
- python313Packages.nitransforms.dist
- python313Packages.openturns
- python313Packages.petsc4py
- python313Packages.pinocchio
- python313Packages.pinocchio.doc
- python313Packages.proxsuite-nlp
- python313Packages.proxsuite-nlp.doc
- python313Packages.pybids
- python313Packages.pybids.dist
- python313Packages.pydicom
- python313Packages.pydicom.dist
- python313Packages.pygmo
- python313Packages.pylibjpeg
- python313Packages.pylibjpeg-openjpeg
- python313Packages.pylibjpeg-openjpeg.dist
- python313Packages.pylibjpeg.dist
- python313Packages.pymedio
- python313Packages.pymedio.dist
- python313Packages.pynetdicom
- python313Packages.pynetdicom.dist
- python313Packages.pyorthanc
- python313Packages.pyorthanc.dist
- python313Packages.pyotb
- python313Packages.pyotb.dist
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
- python313Packages.templateflow
- python313Packages.templateflow.dist
- python313Packages.torchio
- python313Packages.torchio.dist
- python313Packages.trx-python
- python313Packages.trx-python.dist
- python313Packages.tsid
- python313Packages.tsid.doc
- python313Packages.vtk
- python313Packages.xnatpy
- python313Packages.xnatpy.dist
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
- vtk-full
- vtkWithQt5
- vtkWithQt6

---

Error logs: `x86_64-linux`

python312Packages.dipy
<pre>[32/123] Generating &#x27;dipy/tracking/vox2track.cpython-312-x86_64-linux-gnu.so.p/vox2track.c&#x27;
[33/123] Generating &#x27;dipy/tracking/direction_getter.cpython-312-x86_64-linux-gnu.so.p/direction_getter.c&#x27;
[34/123] Generating &#x27;dipy/tracking/stopping_criterion.cpython-312-x86_64-linux-gnu.so.p/stopping_criterion.c&#x27;
[35/123] Generating &#x27;dipy/align/bundlemin.cpython-312-x86_64-linux-gnu.so.p/bundlemin.c&#x27;
[36/123] Generating &#x27;dipy/segment/clusteringspeed.cpython-312-x86_64-linux-gnu.so.p/clusteringspeed.c&#x27;
[37/123] Generating &#x27;dipy/align/transforms.cpython-312-x86_64-linux-gnu.so.p/transforms.c&#x27;
[38/123] Generating &#x27;dipy/tracking/streamlinespeed.cpython-312-x86_64-linux-gnu.so.p/streamlinespeed.c&#x27;
[39/123] Generating &#x27;dipy/direction/ptt_direction_getter.cpython-312-x86_64-linux-gnu.so.p/ptt_direction_getter.c&#x27;
[40/123] Generating &#x27;dipy/segment/featurespeed.cpython-312-x86_64-linux-gnu.so.p/featurespeed.c&#x27;
[41/123] Generating &#x27;dipy/align/expectmax.cpython-312-x86_64-linux-gnu.so.p/expectmax.c&#x27;
[42/123] Compiling C object dipy/utils/fast_numpy.cpython-312-x86_64-linux-gnu.so.p/meson-generated_fast_numpy.c.o
[43/123] Generating &#x27;dipy/align/sumsqdiff.cpython-312-x86_64-linux-gnu.so.p/sumsqdiff.c&#x27;
[44/123] Compiling C object dipy/utils/omp.cpython-312-x86_64-linux-gnu.so.p/meson-generated_omp.c.o
[45/123] Generating &#x27;dipy/align/crosscorr.cpython-312-x86_64-linux-gnu.so.p/crosscorr.c&#x27;
[46/123] Generating &#x27;dipy/core/interpolation.cpython-312-x86_64-linux-gnu.so.p/interpolation.c&#x27;
[47/123] Generating &#x27;dipy/align/vector_fields.cpython-312-x86_64-linux-gnu.so.p/vector_fields.c&#x27;
[48/123] Compiling C object dipy/segment/cythonutils.cpython-312-x86_64-linux-gnu.so.p/meson-generated_cythonutils.c.o
ninja: build stopped: subcommand failed.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python312Packages.nilearn
<pre>Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest nilearn/connectome/tests -k not\ \(test_clean_confounds\)\ and\ not\ \(test_check_estimator_invalid_group_sparse_covariance\)
ERROR: usage: __main__.py [options] [file_or_dir] [file_or_dir] [...]
__main__.py: error: unrecognized arguments: --timeout=45
  inifile: /build/source/pyproject.toml
  rootdir: /build/source
</pre>

python313Packages.dipy
<pre>[34/123] Generating &#x27;dipy/align/transforms.cpython-313-x86_64-linux-gnu.so.p/transforms.c&#x27;
[35/123] Generating &#x27;dipy/segment/mrf.cpython-313-x86_64-linux-gnu.so.p/mrf.c&#x27;
[36/123] Generating &#x27;dipy/segment/clusteringspeed.cpython-313-x86_64-linux-gnu.so.p/clusteringspeed.c&#x27;
[37/123] Generating &#x27;dipy/tracking/localtrack.cpython-313-x86_64-linux-gnu.so.p/localtrack.c&#x27;
[38/123] Generating &#x27;dipy/direction/ptt_direction_getter.cpython-313-x86_64-linux-gnu.so.p/ptt_direction_getter.c&#x27;
[39/123] Generating &#x27;dipy/segment/metricspeed.cpython-313-x86_64-linux-gnu.so.p/metricspeed.c&#x27;
[40/123] Generating &#x27;dipy/tracking/direction_getter.cpython-313-x86_64-linux-gnu.so.p/direction_getter.c&#x27;
[41/123] Compiling C object dipy/utils/omp.cpython-313-x86_64-linux-gnu.so.p/meson-generated_omp.c.o
[42/123] Generating &#x27;dipy/align/expectmax.cpython-313-x86_64-linux-gnu.so.p/expectmax.c&#x27;
[43/123] Compiling C object dipy/utils/fast_numpy.cpython-313-x86_64-linux-gnu.so.p/meson-generated_fast_numpy.c.o
[44/123] Generating &#x27;dipy/align/crosscorr.cpython-313-x86_64-linux-gnu.so.p/crosscorr.c&#x27;
[45/123] Generating &#x27;dipy/align/sumsqdiff.cpython-313-x86_64-linux-gnu.so.p/sumsqdiff.c&#x27;
[46/123] Generating &#x27;dipy/core/interpolation.cpython-313-x86_64-linux-gnu.so.p/interpolation.c&#x27;
[47/123] Generating &#x27;dipy/align/vector_fields.cpython-313-x86_64-linux-gnu.so.p/vector_fields.c&#x27;
[48/123] Compiling C object dipy/reconst/quick_squash.cpython-313-x86_64-linux-gnu.so.p/meson-generated_quick_squash.c.o
[49/123] Compiling C object dipy/tracking/vox2track.cpython-313-x86_64-linux-gnu.so.p/meson-generated_vox2track.c.o
[50/123] Compiling C object dipy/direction/closest_peak_direction_getter.cpython-313-x86_64-linux-gnu.so.p/meson-generated_closest_peak_direction_getter.c.o
ninja: build stopped: subcommand failed.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
