From: "grimmauld-bot" <grimmauld-bot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cminpack: 1.3.8 -> 1.3.11
Date: Mon, 22 Sep 2025 23:22:14 +0000
Message-ID: <445320.c3321856675@nixpkgs.nixlore.dev>
In-Reply-To: <445320@nixpkgs.nixlore.dev>
References: <445320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445320#issuecomment-3321856675
X-GitHub-Login: grimmauld-bot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 445320`
Commit: `51ad9da919eac7d21131809aaf0d0af3402e5d85`

---
### `aarch64-linux`

  :fast_forward: 6 packages marked as broken and skipped:

- python312Packages.spyder
- python312Packages.spyder.dist
- python313Packages.spyder
- python313Packages.spyder.dist
- spyder
- spyder.dist

  :x: 8 packages failed to build:

- expliot
- expliot.dist
- python312Packages.dipy
- python312Packages.dipy.dist
- python313Packages.dipy
- python313Packages.dipy.dist
- python313Packages.pynetdicom
- python313Packages.pynetdicom.dist

  :white_check_mark: 179 packages built:

- ants
- appcsxcad
- cloudcompare
- cminpack
- csxcad
- elmerfem
- exhibit
- ezminc
- f3d
- f3d.man
- freecad
- gdcm
- intensity-normalization (python313Packages.intensity-normalization)
- intensity-normalization.dist (python313Packages.intensity-normalization.dist)
- itk (itk_5)
- itk_5_2
- mirtk
- octavePackages.dicom
- openems
- openturns
- otb
- paraview
- pcl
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
- python312Packages.f3d
- python312Packages.f3d.man
- python312Packages.fast-simplification
- python312Packages.fast-simplification.dist
- python312Packages.fslpy
- python312Packages.fslpy.dist
- python312Packages.gdcm
- python312Packages.gstools
- python312Packages.gstools.dist
- python312Packages.heudiconv
- python312Packages.heudiconv.dist
- python312Packages.highdicom
- python312Packages.highdicom.dist
- python312Packages.intensity-normalization
- python312Packages.intensity-normalization.dist
- python312Packages.mayavi
- python312Packages.mayavi.dist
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
- python312Packages.openturns
- python312Packages.pybids
- python312Packages.pybids.dist
- python312Packages.pydicom
- python312Packages.pydicom.dist
- python312Packages.pykrige
- python312Packages.pykrige.dist
- python312Packages.pylibjpeg
- python312Packages.pylibjpeg-openjpeg
- python312Packages.pylibjpeg-openjpeg.dist
- python312Packages.pylibjpeg-rle
- python312Packages.pylibjpeg-rle.dist
- python312Packages.pylibjpeg.dist
- python312Packages.pymatgen
- python312Packages.pymatgen.dist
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
- python312Packages.pyvista
- python312Packages.pyvista.dist
- python312Packages.sfepy
- python312Packages.sfepy.dist
- python312Packages.spyder-kernels
- python312Packages.spyder-kernels.dist
- python312Packages.sumo
- python312Packages.sumo.dist
- python312Packages.templateflow
- python312Packages.templateflow.dist
- python312Packages.trx-python
- python312Packages.trx-python.dist
- python312Packages.vtk
- python312Packages.xnatpy
- python312Packages.xnatpy.dist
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
- python313Packages.f3d
- python313Packages.f3d.man
- python313Packages.fast-simplification
- python313Packages.fast-simplification.dist
- python313Packages.fslpy
- python313Packages.fslpy.dist
- python313Packages.gdcm
- python313Packages.gstools
- python313Packages.gstools.dist
- python313Packages.heudiconv
- python313Packages.heudiconv.dist
- python313Packages.highdicom
- python313Packages.highdicom.dist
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
- python313Packages.openturns
- python313Packages.pybids
- python313Packages.pybids.dist
- python313Packages.pydicom
- python313Packages.pydicom.dist
- python313Packages.pykrige
- python313Packages.pykrige.dist
- python313Packages.pylibjpeg
- python313Packages.pylibjpeg-openjpeg
- python313Packages.pylibjpeg-openjpeg.dist
- python313Packages.pylibjpeg-rle
- python313Packages.pylibjpeg-rle.dist
- python313Packages.pylibjpeg.dist
- python313Packages.pyorthanc
- python313Packages.pyorthanc.dist
- python313Packages.pyotb
- python313Packages.pyotb.dist
- python313Packages.python-csxcad
- python313Packages.python-csxcad.dist
- python313Packages.pyvista
- python313Packages.pyvista.dist
- python313Packages.spyder-kernels
- python313Packages.spyder-kernels.dist
- python313Packages.templateflow
- python313Packages.templateflow.dist
- python313Packages.trx-python
- python313Packages.trx-python.dist
- python313Packages.vtk
- python313Packages.xnatpy
- python313Packages.xnatpy.dist
- qcsxcad
- qcsxcad.dev
- rtabmap
- therion
- vtk (vtk_9_5)
- vtk-dicom
- vtk-full
- vtkWithQt6

---

Error logs: `aarch64-linux`

python312Packages.dipy
<pre>[30/123] Generating &#x27;dipy/align/crosscorr.cpython-312-aarch64-linux-gnu.so.p/crosscorr.c&#x27;
[31/123] Generating &#x27;dipy/align/parzenhist.cpython-312-aarch64-linux-gnu.so.p/parzenhist.c&#x27;
[32/123] Generating &#x27;dipy/tracking/localtrack.cpython-312-aarch64-linux-gnu.so.p/localtrack.c&#x27;
[33/123] Generating &#x27;dipy/reconst/quick_squash.cpython-312-aarch64-linux-gnu.so.p/quick_squash.c&#x27;
[34/123] Generating &#x27;dipy/reconst/eudx_direction_getter.cpython-312-aarch64-linux-gnu.so.p/eudx_direction_getter.c&#x27;
[35/123] Generating &#x27;dipy/reconst/recspeed.cpython-312-aarch64-linux-gnu.so.p/recspeed.c&#x27;
[36/123] Generating &#x27;dipy/reconst/vec_val_sum.cpython-312-aarch64-linux-gnu.so.p/vec_val_sum.c&#x27;
[37/123] Generating &#x27;dipy/utils/tests/test_fast_numpy.cpython-312-aarch64-linux-gnu.so.p/test_fast_numpy.c&#x27;
[38/123] Compiling C object dipy/utils/omp.cpython-312-aarch64-linux-gnu.so.p/meson-generated_omp.c.o
[39/123] Generating &#x27;dipy/direction/bootstrap_direction_getter.cpython-312-aarch64-linux-gnu.so.p/bootstrap_direction_getter.c&#x27;
[40/123] Generating &#x27;dipy/tracking/propspeed.cpython-312-aarch64-linux-gnu.so.p/propspeed.c&#x27;
[41/123] Generating &#x27;dipy/denoise/shift_twist_convolution.cpython-312-aarch64-linux-gnu.so.p/shift_twist_convolution.c&#x27;
[42/123] Generating &#x27;dipy/segment/clustering_algorithms.cpython-312-aarch64-linux-gnu.so.p/clustering_algorithms.c&#x27;
[43/123] Generating &#x27;dipy/direction/ptt_direction_getter.cpython-312-aarch64-linux-gnu.so.p/ptt_direction_getter.c&#x27;
[44/123] Generating &#x27;dipy/align/transforms.cpython-312-aarch64-linux-gnu.so.p/transforms.c&#x27;
[45/123] Generating &#x27;dipy/core/interpolation.cpython-312-aarch64-linux-gnu.so.p/interpolation.c&#x27;
[46/123] Generating &#x27;dipy/align/vector_fields.cpython-312-aarch64-linux-gnu.so.p/vector_fields.c&#x27;
ninja: build stopped: subcommand failed.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python313Packages.dipy
<pre>[30/123] Generating &#x27;dipy/align/bundlemin.cpython-313-aarch64-linux-gnu.so.p/bundlemin.c&#x27;
[31/123] Generating &#x27;dipy/reconst/vec_val_sum.cpython-313-aarch64-linux-gnu.so.p/vec_val_sum.c&#x27;
[32/123] Generating &#x27;dipy/reconst/eudx_direction_getter.cpython-313-aarch64-linux-gnu.so.p/eudx_direction_getter.c&#x27;
[33/123] Generating &#x27;dipy/segment/cythonutils.cpython-313-aarch64-linux-gnu.so.p/cythonutils.c&#x27;
[34/123] Generating &#x27;dipy/direction/ptt_direction_getter.cpython-313-aarch64-linux-gnu.so.p/ptt_direction_getter.c&#x27;
[35/123] Generating &#x27;dipy/segment/mrf.cpython-313-aarch64-linux-gnu.so.p/mrf.c&#x27;
[36/123] Generating &#x27;dipy/align/sumsqdiff.cpython-313-aarch64-linux-gnu.so.p/sumsqdiff.c&#x27;
[37/123] Generating &#x27;dipy/tracking/stopping_criterion.cpython-313-aarch64-linux-gnu.so.p/stopping_criterion.c&#x27;
[38/123] Generating &#x27;dipy/tracking/fbcmeasures.cpython-313-aarch64-linux-gnu.so.p/fbcmeasures.c&#x27;
[39/123] Generating &#x27;dipy/align/crosscorr.cpython-313-aarch64-linux-gnu.so.p/crosscorr.c&#x27;
[40/123] Generating &#x27;dipy/segment/metricspeed.cpython-313-aarch64-linux-gnu.so.p/metricspeed.c&#x27;
[41/123] Compiling C object dipy/utils/omp.cpython-313-aarch64-linux-gnu.so.p/meson-generated_omp.c.o
[42/123] Generating &#x27;dipy/tracking/localtrack.cpython-313-aarch64-linux-gnu.so.p/localtrack.c&#x27;
[43/123] Generating &#x27;dipy/direction/pmf.cpython-313-aarch64-linux-gnu.so.p/pmf.c&#x27;
[44/123] Generating &#x27;dipy/core/interpolation.cpython-313-aarch64-linux-gnu.so.p/interpolation.c&#x27;
[45/123] Generating &#x27;dipy/segment/featurespeed.cpython-313-aarch64-linux-gnu.so.p/featurespeed.c&#x27;
[46/123] Generating &#x27;dipy/align/vector_fields.cpython-313-aarch64-linux-gnu.so.p/vector_fields.c&#x27;
ninja: build stopped: subcommand failed.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python313Packages.pynetdicom
<pre>D: ============================= END A-ABORT PDU ==============================
I: Association Aborted
I: Aborting Association
---------------------------- Captured log teardown -----------------------------
INFO     pynetdicom.association:association.py:242 Aborting Association
DEBUG    pynetdicom._handlers:_handlers.py:654 Abort Parameters:
DEBUG    pynetdicom._handlers:_handlers.py:654 =========================== OUTGOING A-ABORT PDU ===========================
DEBUG    pynetdicom._handlers:_handlers.py:654 Abort Source: DUL service-user
DEBUG    pynetdicom._handlers:_handlers.py:654 Abort Reason: (no value available)
DEBUG    pynetdicom._handlers:_handlers.py:654 ============================= END A-ABORT PDU ==============================
DEBUG    pynetdicom._handlers:_handlers.py:377 Abort Parameters:
DEBUG    pynetdicom._handlers:_handlers.py:377 =========================== INCOMING A-ABORT PDU ===========================
DEBUG    pynetdicom._handlers:_handlers.py:377 Abort Source: DUL service-user
DEBUG    pynetdicom._handlers:_handlers.py:377 Abort Reason: (no value available)
DEBUG    pynetdicom._handlers:_handlers.py:377 ============================= END A-ABORT PDU ==============================
INFO     pynetdicom.association:association.py:749 Association Aborted
INFO     pynetdicom.association:association.py:242 Aborting Association
=========================== short test summary info ============================
FAILED pynetdicom/tests/test_service_verification.py::TestVerificationServiceClass::test_dimse_network_timeout - assert (0000,0900) S...         US: 0 ==
==== 1 failed, 2390 passed, 4 skipped, 594 deselected in 675.07s (0:11:15) =====</pre>
