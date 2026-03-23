From: "Knuspii" <Knuspii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.pydicom: 3.0.1 -> 3.0.2
Date: Mon, 23 Mar 2026 15:41:28 +0000
Message-ID: <502655.c4111607210@nixpkgs.nixlore.dev>
In-Reply-To: <502655@nixpkgs.nixlore.dev>
References: <502655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502655#issuecomment-4111607210
X-GitHub-Login: Knuspii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502655`
Commit: [`7421792993d3a03392077354d65a7a0651829029`](https://github.com/NixOS/nixpkgs/commit/7421792993d3a03392077354d65a7a0651829029) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7421792993d3a03392077354d65a7a0651829029..pull/502655/head))
Merge: [`9ac5877e8301e2be0c2243dde471bc58226d9e72`](https://github.com/NixOS/nixpkgs/commit/9ac5877e8301e2be0c2243dde471bc58226d9e72)

Logs: https://github.com/Knuspii/nixpkgs-review-gha/actions/runs/23442317895

---
### `x86_64-linux`

  :x: 18 packages failed to build:

- expliot
- expliot.dist
- intensity-normalization (python313Packages.intensity-normalization)
- intensity-normalization.dist (python313Packages.intensity-normalization.dist)
- python313Packages.nitime
- python313Packages.nitime.dist
- spyder (python313Packages.spyder)
- python313Packages.spyder-kernels
- python313Packages.spyder-kernels.dist
- spyder.dist (python313Packages.spyder.dist)
- python314Packages.intensity-normalization
- python314Packages.intensity-normalization.dist
- python314Packages.nitime
- python314Packages.nitime.dist
- python314Packages.spyder
- python314Packages.spyder-kernels
- python314Packages.spyder-kernels.dist
- python314Packages.spyder.dist

  :white_check_mark: 114 packages built:

- exo
- exo.dist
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
- python313Packages.fslpy
- python313Packages.fslpy.dist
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
- python313Packages.nitransforms
- python313Packages.nitransforms.dist
- python313Packages.niworkflows
- python313Packages.niworkflows.dist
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
- python313Packages.pymedio
- python313Packages.pymedio.dist
- python313Packages.pynetdicom
- python313Packages.pynetdicom.dist
- python313Packages.pyorthanc
- python313Packages.pyorthanc.dist
- python313Packages.templateflow
- python313Packages.templateflow.dist
- python313Packages.tinygrad
- python313Packages.tinygrad.dist
- python313Packages.torchio
- python313Packages.torchio.dist
- python313Packages.trx-python
- python313Packages.trx-python.dist
- python313Packages.xnatpy
- python313Packages.xnatpy.dist
- python314Packages.dcmstack
- python314Packages.dcmstack.dist
- python314Packages.deid
- python314Packages.deid.dist
- python314Packages.dicom-numpy
- python314Packages.dicom-numpy.dist
- python314Packages.dicom2nifti
- python314Packages.dicom2nifti.dist
- python314Packages.dicomweb-client
- python314Packages.dicomweb-client.dist
- python314Packages.dipy
- python314Packages.dipy.dist
- python314Packages.fslpy
- python314Packages.fslpy.dist
- python314Packages.heudiconv
- python314Packages.heudiconv.dist
- python314Packages.highdicom
- python314Packages.highdicom.dist
- python314Packages.nibabel
- python314Packages.nibabel.dist
- python314Packages.nilearn
- python314Packages.nilearn.dist
- python314Packages.nipy
- python314Packages.nipy.dist
- python314Packages.nipype
- python314Packages.nipype.dist
- python314Packages.nitransforms
- python314Packages.nitransforms.dist
- python314Packages.niworkflows
- python314Packages.niworkflows.dist
- python314Packages.pybids
- python314Packages.pybids.dist
- python314Packages.pydicom
- python314Packages.pydicom.dist
- python314Packages.pylibjpeg
- python314Packages.pylibjpeg-openjpeg
- python314Packages.pylibjpeg-openjpeg.dist
- python314Packages.pylibjpeg-rle
- python314Packages.pylibjpeg-rle.dist
- python314Packages.pylibjpeg.dist
- python314Packages.pymedio
- python314Packages.pymedio.dist
- python314Packages.pynetdicom
- python314Packages.pynetdicom.dist
- python314Packages.pyorthanc
- python314Packages.pyorthanc.dist
- python314Packages.templateflow
- python314Packages.templateflow.dist
- python314Packages.tinygrad
- python314Packages.tinygrad.dist
- python314Packages.torchio
- python314Packages.torchio.dist
- python314Packages.trx-python
- python314Packages.trx-python.dist
- python314Packages.xnatpy
- python314Packages.xnatpy.dist

---

Error logs: `x86_64-linux`

intensity-normalization
<pre>
            normalized_data = data / scaling_factor
            return image.with_data(normalized_data)

        except Exception as e:
&gt;           raise NormalizationError(f&quot;LSQ transform failed: {e}&quot;) from e
E           intensity_normalization.domain.exceptions.NormalizationError: LSQ transform failed: only 0-dimensional arrays can be converted to Python scalars

/nix/store/knbbw4ic78pychh3vi5sfxckg9mv36ab-python3.13-intensity-normalization-3.0.1/lib/python3.13/site-packages/intensity_normalization/normalizers/population/lsq.py:77: NormalizationError
=============================== warnings summary ===============================
tests/test_normalizers.py::TestNyulNormalizer::test_fit_transform_multiple
tests/test_services.py::TestNormalizationService::test_normalize_multiple_images_population_method
  /nix/store/vsl4jyf85d5z3x38ax0fp4qqg125v5wf-python3.13-scipy-1.17.1/lib/python3.13/site-packages/scipy/interpolate/_interpolate.py:501: RuntimeWarning: invalid value encountered in divide
    slope = (y_hi - y_lo) / (x_hi - x_lo)[:, None]

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_normalizers.py::TestLSQNormalizer::test_fit_transform_multiple - intensity_normalization.domain.exceptions.NormalizationError: LSQ transform...
FAILED tests/test_services.py::TestIntegration::test_all_population_methods[lsq] - intensity_normalization.domain.exceptions.NormalizationError: LSQ transform...
=================== 2 failed, 69 passed, 2 warnings in 5.15s ===================</pre>

python313Packages.nitime
<pre>Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: nitime
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest
ERROR: usage: __main__.py [options] [file_or_dir] [file_or_dir] [...]
__main__.py: error: unrecognized arguments: --cov=nitime --cov-report=xml
  inifile: /build/nitime-0.12.1/pyproject.toml
  rootdir: /build/nitime-0.12.1
</pre>

python313Packages.spyder-kernels
<pre>adding &#x27;spyder_kernels/utils/mpl.py&#x27;
adding &#x27;spyder_kernels/utils/nsview.py&#x27;
adding &#x27;spyder_kernels/utils/pythonenv.py&#x27;
adding &#x27;spyder_kernels/utils/style.py&#x27;
adding &#x27;spyder_kernels/utils/test_utils.py&#x27;
adding &#x27;spyder_kernels-3.1.3.dist-info/licenses/AUTHORS.txt&#x27;
adding &#x27;spyder_kernels-3.1.3.dist-info/licenses/LICENSE.txt&#x27;
adding &#x27;spyder_kernels-3.1.3.dist-info/METADATA&#x27;
adding &#x27;spyder_kernels-3.1.3.dist-info/WHEEL&#x27;
adding &#x27;spyder_kernels-3.1.3.dist-info/top_level.txt&#x27;
adding &#x27;spyder_kernels-3.1.3.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built spyder_kernels-3.1.3-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for spyder_kernels-3.1.3-py3-none-any.whl
  - ipykernel&lt;7,&gt;=6.29.3 not satisfied by version 7.1.0</pre>

python314Packages.intensity-normalization
<pre>
            normalized_data = data / scaling_factor
            return image.with_data(normalized_data)

        except Exception as e:
&gt;           raise NormalizationError(f&quot;LSQ transform failed: {e}&quot;) from e
E           intensity_normalization.domain.exceptions.NormalizationError: LSQ transform failed: only 0-dimensional arrays can be converted to Python scalars

/nix/store/hx412pvhjgxnsvjrgmw6wkb6hk8dhjmi-python3.14-intensity-normalization-3.0.1/lib/python3.14/site-packages/intensity_normalization/normalizers/population/lsq.py:77: NormalizationError
=============================== warnings summary ===============================
tests/test_normalizers.py::TestNyulNormalizer::test_fit_transform_multiple
tests/test_services.py::TestNormalizationService::test_normalize_multiple_images_population_method
  /nix/store/xxswsw9nn7v8j2ib1z1vlkazsil8gip1-python3.14-scipy-1.17.1/lib/python3.14/site-packages/scipy/interpolate/_interpolate.py:501: RuntimeWarning: invalid value encountered in divide
    slope = (y_hi - y_lo) / (x_hi - x_lo)[:, None]

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_normalizers.py::TestLSQNormalizer::test_fit_transform_multiple - intensity_normalization.domain.exceptions.NormalizationError: LSQ transform...
FAILED tests/test_services.py::TestIntegration::test_all_population_methods[lsq] - intensity_normalization.domain.exceptions.NormalizationError: LSQ transform...
=================== 2 failed, 69 passed, 2 warnings in 4.93s ===================</pre>

python314Packages.nitime
<pre>Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: nitime
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest
ERROR: usage: python3.14 -m pytest [options] [file_or_dir] [file_or_dir] [...]
python3.14 -m pytest: error: unrecognized arguments: --cov=nitime --cov-report=xml
  inifile: /build/nitime-0.12.1/pyproject.toml
  rootdir: /build/nitime-0.12.1
</pre>

---
### `aarch64-linux`

  :x: 18 packages failed to build:

- expliot
- expliot.dist
- intensity-normalization (python313Packages.intensity-normalization)
- intensity-normalization.dist (python313Packages.intensity-normalization.dist)
- python313Packages.nitime
- python313Packages.nitime.dist
- spyder (python313Packages.spyder)
- python313Packages.spyder-kernels
- python313Packages.spyder-kernels.dist
- spyder.dist (python313Packages.spyder.dist)
- python314Packages.intensity-normalization
- python314Packages.intensity-normalization.dist
- python314Packages.nitime
- python314Packages.nitime.dist
- python314Packages.spyder
- python314Packages.spyder-kernels
- python314Packages.spyder-kernels.dist
- python314Packages.spyder.dist

  :white_check_mark: 106 packages built:

- exo
- exo.dist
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
- python313Packages.fslpy
- python313Packages.fslpy.dist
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
- python313Packages.nitransforms
- python313Packages.nitransforms.dist
- python313Packages.niworkflows
- python313Packages.niworkflows.dist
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
- python313Packages.templateflow
- python313Packages.templateflow.dist
- python313Packages.tinygrad
- python313Packages.tinygrad.dist
- python313Packages.trx-python
- python313Packages.trx-python.dist
- python313Packages.xnatpy
- python313Packages.xnatpy.dist
- python314Packages.dcmstack
- python314Packages.dcmstack.dist
- python314Packages.deid
- python314Packages.deid.dist
- python314Packages.dicom-numpy
- python314Packages.dicom-numpy.dist
- python314Packages.dicom2nifti
- python314Packages.dicom2nifti.dist
- python314Packages.dicomweb-client
- python314Packages.dicomweb-client.dist
- python314Packages.dipy
- python314Packages.dipy.dist
- python314Packages.fslpy
- python314Packages.fslpy.dist
- python314Packages.heudiconv
- python314Packages.heudiconv.dist
- python314Packages.highdicom
- python314Packages.highdicom.dist
- python314Packages.nibabel
- python314Packages.nibabel.dist
- python314Packages.nilearn
- python314Packages.nilearn.dist
- python314Packages.nipy
- python314Packages.nipy.dist
- python314Packages.nipype
- python314Packages.nipype.dist
- python314Packages.nitransforms
- python314Packages.nitransforms.dist
- python314Packages.niworkflows
- python314Packages.niworkflows.dist
- python314Packages.pybids
- python314Packages.pybids.dist
- python314Packages.pydicom
- python314Packages.pydicom.dist
- python314Packages.pylibjpeg
- python314Packages.pylibjpeg-openjpeg
- python314Packages.pylibjpeg-openjpeg.dist
- python314Packages.pylibjpeg-rle
- python314Packages.pylibjpeg-rle.dist
- python314Packages.pylibjpeg.dist
- python314Packages.pynetdicom
- python314Packages.pynetdicom.dist
- python314Packages.pyorthanc
- python314Packages.pyorthanc.dist
- python314Packages.templateflow
- python314Packages.templateflow.dist
- python314Packages.tinygrad
- python314Packages.tinygrad.dist
- python314Packages.trx-python
- python314Packages.trx-python.dist
- python314Packages.xnatpy
- python314Packages.xnatpy.dist

---

Error logs: `aarch64-linux`

intensity-normalization
<pre>
            normalized_data = data / scaling_factor
            return image.with_data(normalized_data)

        except Exception as e:
&gt;           raise NormalizationError(f&quot;LSQ transform failed: {e}&quot;) from e
E           intensity_normalization.domain.exceptions.NormalizationError: LSQ transform failed: only 0-dimensional arrays can be converted to Python scalars

/nix/store/ik6dgg0xrl2dnkl8zpk96yisf8jwrnrq-python3.13-intensity-normalization-3.0.1/lib/python3.13/site-packages/intensity_normalization/normalizers/population/lsq.py:77: NormalizationError
=============================== warnings summary ===============================
tests/test_normalizers.py::TestNyulNormalizer::test_fit_transform_multiple
tests/test_services.py::TestNormalizationService::test_normalize_multiple_images_population_method
  /nix/store/a12khdy18hbrwk5kjrrl58sm440b4hkm-python3.13-scipy-1.17.1/lib/python3.13/site-packages/scipy/interpolate/_interpolate.py:501: RuntimeWarning: invalid value encountered in divide
    slope = (y_hi - y_lo) / (x_hi - x_lo)[:, None]

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_normalizers.py::TestLSQNormalizer::test_fit_transform_multiple - intensity_normalization.domain.exceptions.NormalizationError: LSQ transform...
FAILED tests/test_services.py::TestIntegration::test_all_population_methods[lsq] - intensity_normalization.domain.exceptions.NormalizationError: LSQ transform...
=================== 2 failed, 69 passed, 2 warnings in 2.50s ===================</pre>

python313Packages.nitime
<pre>Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: nitime
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest
ERROR: usage: __main__.py [options] [file_or_dir] [file_or_dir] [...]
__main__.py: error: unrecognized arguments: --cov=nitime --cov-report=xml
  inifile: /build/nitime-0.12.1/pyproject.toml
  rootdir: /build/nitime-0.12.1
</pre>

python313Packages.spyder-kernels
<pre>adding &#x27;spyder_kernels/utils/mpl.py&#x27;
adding &#x27;spyder_kernels/utils/nsview.py&#x27;
adding &#x27;spyder_kernels/utils/pythonenv.py&#x27;
adding &#x27;spyder_kernels/utils/style.py&#x27;
adding &#x27;spyder_kernels/utils/test_utils.py&#x27;
adding &#x27;spyder_kernels-3.1.3.dist-info/licenses/AUTHORS.txt&#x27;
adding &#x27;spyder_kernels-3.1.3.dist-info/licenses/LICENSE.txt&#x27;
adding &#x27;spyder_kernels-3.1.3.dist-info/METADATA&#x27;
adding &#x27;spyder_kernels-3.1.3.dist-info/WHEEL&#x27;
adding &#x27;spyder_kernels-3.1.3.dist-info/top_level.txt&#x27;
adding &#x27;spyder_kernels-3.1.3.dist-info/RECORD&#x27;
removing build/bdist.linux-aarch64/wheel
Successfully built spyder_kernels-3.1.3-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for spyder_kernels-3.1.3-py3-none-any.whl
  - ipykernel&lt;7,&gt;=6.29.3 not satisfied by version 7.1.0</pre>

python314Packages.intensity-normalization
<pre>
            normalized_data = data / scaling_factor
            return image.with_data(normalized_data)

        except Exception as e:
&gt;           raise NormalizationError(f&quot;LSQ transform failed: {e}&quot;) from e
E           intensity_normalization.domain.exceptions.NormalizationError: LSQ transform failed: only 0-dimensional arrays can be converted to Python scalars

/nix/store/4l0ynnbba8q8n0g8hf671y30ndy5yw4b-python3.14-intensity-normalization-3.0.1/lib/python3.14/site-packages/intensity_normalization/normalizers/population/lsq.py:77: NormalizationError
=============================== warnings summary ===============================
tests/test_normalizers.py::TestNyulNormalizer::test_fit_transform_multiple
tests/test_services.py::TestNormalizationService::test_normalize_multiple_images_population_method
  /nix/store/5m1apd2pvb1h82ra61y2vj918ygbddhw-python3.14-scipy-1.17.1/lib/python3.14/site-packages/scipy/interpolate/_interpolate.py:501: RuntimeWarning: invalid value encountered in divide
    slope = (y_hi - y_lo) / (x_hi - x_lo)[:, None]

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_normalizers.py::TestLSQNormalizer::test_fit_transform_multiple - intensity_normalization.domain.exceptions.NormalizationError: LSQ transform...
FAILED tests/test_services.py::TestIntegration::test_all_population_methods[lsq] - intensity_normalization.domain.exceptions.NormalizationError: LSQ transform...
=================== 2 failed, 69 passed, 2 warnings in 2.54s ===================</pre>

python314Packages.nitime
<pre>Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: nitime
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest
ERROR: usage: python3.14 -m pytest [options] [file_or_dir] [file_or_dir] [...]
python3.14 -m pytest: error: unrecognized arguments: --cov=nitime --cov-report=xml
  inifile: /build/nitime-0.12.1/pyproject.toml
  rootdir: /build/nitime-0.12.1
</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 68 packages failed to build:

- intensity-normalization (python313Packages.intensity-normalization)
- intensity-normalization.dist (python313Packages.intensity-normalization.dist)
- python313Packages.dcmstack
- python313Packages.dcmstack.dist
- python313Packages.deid
- python313Packages.deid.dist
- python313Packages.dicom2nifti
- python313Packages.dicom2nifti.dist
- python313Packages.dicomweb-client
- python313Packages.dicomweb-client.dist
- python313Packages.dipy
- python313Packages.dipy.dist
- python313Packages.fslpy
- python313Packages.fslpy.dist
- python313Packages.heudiconv
- python313Packages.heudiconv.dist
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
- python313Packages.pylibjpeg-rle
- python313Packages.pylibjpeg-rle.dist
- python313Packages.pynetdicom
- python313Packages.pynetdicom.dist
- python313Packages.trx-python
- python313Packages.trx-python.dist
- python314Packages.dcmstack
- python314Packages.dcmstack.dist
- python314Packages.deid
- python314Packages.deid.dist
- python314Packages.dicom2nifti
- python314Packages.dicom2nifti.dist
- python314Packages.dicomweb-client
- python314Packages.dicomweb-client.dist
- python314Packages.dipy
- python314Packages.dipy.dist
- python314Packages.fslpy
- python314Packages.fslpy.dist
- python314Packages.heudiconv
- python314Packages.heudiconv.dist
- python314Packages.intensity-normalization
- python314Packages.intensity-normalization.dist
- python314Packages.nibabel
- python314Packages.nibabel.dist
- python314Packages.nilearn
- python314Packages.nilearn.dist
- python314Packages.nipy
- python314Packages.nipy.dist
- python314Packages.nipype
- python314Packages.nipype.dist
- python314Packages.nitime
- python314Packages.nitime.dist
- python314Packages.nitransforms
- python314Packages.nitransforms.dist
- python314Packages.pylibjpeg-rle
- python314Packages.pylibjpeg-rle.dist
- python314Packages.pynetdicom
- python314Packages.pynetdicom.dist
- python314Packages.trx-python
- python314Packages.trx-python.dist

  :white_check_mark: 20 packages built:

- python313Packages.dicom-numpy
- python313Packages.dicom-numpy.dist
- python313Packages.pydicom
- python313Packages.pydicom.dist
- python313Packages.pylibjpeg
- python313Packages.pylibjpeg.dist
- python313Packages.pyorthanc
- python313Packages.pyorthanc.dist
- python313Packages.xnatpy
- python313Packages.xnatpy.dist
- python314Packages.dicom-numpy
- python314Packages.dicom-numpy.dist
- python314Packages.pydicom
- python314Packages.pydicom.dist
- python314Packages.pylibjpeg
- python314Packages.pylibjpeg.dist
- python314Packages.pyorthanc
- python314Packages.pyorthanc.dist
- python314Packages.xnatpy
- python314Packages.xnatpy.dist

---

Error logs: `x86_64-darwin`

python313Packages.deid
<pre>FAILED deid/tests/test_sequence_jitter.py::TestSequenceJitter::test_jitter_multiple_levels_multiple_occurrences - StopIteration
FAILED deid/tests/test_sequence_jitter.py::TestSequenceJitter::test_jitter_one_level_multiple_occurrences - StopIteration
FAILED deid/tests/test_sequence_jitter.py::TestSequenceJitter::test_jitter_one_level_one_occurrence - StopIteration
FAILED deid/tests/test_sequence_jitter.py::TestSequenceJitter::test_jitter_single_named_field - StopIteration
FAILED deid/tests/test_sequence_jitter.py::TestSequenceJitter::test_jitter_single_tag_field - StopIteration
FAILED deid/tests/test_sequence_remove.py::TestSequenceRemove::test_remove_multiple_levels_multiple_occurrences - StopIteration
FAILED deid/tests/test_sequence_remove.py::TestSequenceRemove::test_remove_nested_named_field - StopIteration
FAILED deid/tests/test_sequence_remove.py::TestSequenceRemove::test_remove_one_level_multiple_occurrences - StopIteration
FAILED deid/tests/test_sequence_remove.py::TestSequenceRemove::test_remove_one_level_one_occurrence - StopIteration
FAILED deid/tests/test_sequence_remove.py::TestSequenceRemove::test_remove_single_named_field - StopIteration
FAILED deid/tests/test_sequence_remove.py::TestSequenceRemove::test_remove_single_tag_field - StopIteration
FAILED deid/tests/test_sequence_replace.py::TestSequenceReplace::test_replace_multiple_levels_multiple_occurrences - StopIteration
FAILED deid/tests/test_sequence_replace.py::TestSequenceReplace::test_replace_nested_named_field - StopIteration
FAILED deid/tests/test_sequence_replace.py::TestSequenceReplace::test_replace_one_level_multiple_occurrences - StopIteration
FAILED deid/tests/test_sequence_replace.py::TestSequenceReplace::test_replace_one_level_one_occurrence - StopIteration
FAILED deid/tests/test_sequence_replace.py::TestSequenceReplace::test_replace_single_named_field - StopIteration
FAILED deid/tests/test_sequence_replace.py::TestSequenceReplace::test_replace_single_tag_field - StopIteration
FAILED deid/tests/test_utils_files.py::TestDicom::test_get_files - AssertionError: 0 != 2
FAILED deid/tests/test_utils_files.py::TestDicom::test_get_files_as_list - AssertionError: 0 != 2
============ 221 failed, 30 passed, 1 skipped, 3 warnings in 47.79s ============</pre>

python313Packages.dicomweb-client
<pre>ERROR tests/test_web.py::test_uid_permissive_validation_pass[13-abc] - SystemExit: 1
ERROR tests/test_web.py::test_uid_permissive_validation_pass[hello] - SystemExit: 1
ERROR tests/test_web.py::test_uid_permissive_validation_pass[is it] - SystemExit: 1
ERROR tests/test_web.py::test_uid_permissive_validation_pass[you&#x27;re me] - SystemExit: 1
ERROR tests/test_web.py::test_uid_permissive_validation_fail[1.23.5@] - SystemExit: 1
ERROR tests/test_web.py::test_uid_permissive_validation_fail[1/23.4] - SystemExit: 1
FAILED tests/test_file.py::test_search_for_studies_with_filters - assert 0 &gt; 0
FAILED tests/test_file.py::test_search_for_series_in_study - assert 0 &gt; 0
FAILED tests/test_file.py::test_search_for_instances_in_study - assert 0 &gt; 0
FAILED tests/test_file.py::test_search_for_instances_in_series - assert 0 &gt; 0
FAILED tests/test_file.py::test_retrieve_study_metadata - assert 0 &gt; 0
FAILED tests/test_file.py::test_retrieve_series_metadata - assert 0 &gt; 0
FAILED tests/test_file.py::test_retrieve_instance_metadata - requests.exceptions.HTTPError: 500 Server Error:  Could not find instance &quot;...
FAILED tests/test_file.py::test_retrieve_instance - requests.exceptions.HTTPError: 500 Server Error:  Could not find instance &quot;...
FAILED tests/test_file.py::test_retrieve_instance_rle - requests.exceptions.HTTPError: 500 Server Error:  Could not find instance &quot;...
FAILED tests/test_file.py::test_retrieve_instance_with_default_media_type - requests.exceptions.HTTPError: 500 Server Error:  Could not find instance &quot;...
FAILED tests/test_file.py::test_retrieve_instance_with_any_transfer_syntax - requests.exceptions.HTTPError: 500 Server Error:  Could not find instance &quot;...
FAILED tests/test_file.py::test_retrieve_instance_frames - requests.exceptions.HTTPError: 500 Server Error:  Could not find instance &quot;...
FAILED tests/test_file.py::test_retrieve_instance_frames_rendered - requests.exceptions.HTTPError: 500 Server Error:  Could not find instance &quot;...
====== 13 failed, 194 passed, 2 warnings, 94 errors in 103.25s (0:01:43) =======</pre>

python313Packages.nibabel
<pre>ERROR nibabel/tests/test_image_api.py::TestMGHAPI::test_shape - SystemExit: 1
ERROR nibabel/tests/test_image_api.py::TestMGHAPI::test_to_from_bytes - SystemExit: 1
ERROR nibabel/tests/test_image_api.py::TestMGHAPI::test_to_from_stream - SystemExit: 1
ERROR nibabel/tests/test_image_api.py::TestGiftiAPI::test_affine - SystemExit: 1
ERROR nibabel/tests/test_image_api.py::TestGiftiAPI::test_data_interface - SystemExit: 1
ERROR nibabel/tests/test_image_api.py::TestGiftiAPI::test_dtype - SystemExit: 1
ERROR nibabel/tests/test_image_api.py::TestGiftiAPI::test_file_stream_equivalence - SystemExit: 1
ERROR nibabel/tests/test_image_api.py::TestGiftiAPI::test_filenames - SystemExit: 1
ERROR nibabel/tests/test_image_api.py::TestGiftiAPI::test_from_url - SystemExit: 1
ERROR nibabel/tests/test_image_api.py::TestGiftiAPI::test_get_data_deprecated - SystemExit: 1
ERROR nibabel/tests/test_image_api.py::TestGiftiAPI::test_header - SystemExit: 1
ERROR nibabel/tests/test_image_api.py::TestGiftiAPI::test_header_shape - SystemExit: 1
ERROR nibabel/tests/test_image_api.py::TestGiftiAPI::test_mmap_parameter - SystemExit: 1
ERROR nibabel/tests/test_image_api.py::TestGiftiAPI::test_ndim - SystemExit: 1
ERROR nibabel/tests/test_image_api.py::TestGiftiAPI::test_no_slicing - SystemExit: 1
ERROR nibabel/tests/test_image_api.py::TestGiftiAPI::test_path_maybe_image - SystemExit: 1
ERROR nibabel/tests/test_image_api.py::TestGiftiAPI::test_shape - SystemExit: 1
ERROR nibabel/tests/test_image_api.py::TestGiftiAPI::test_to_from_bytes - SystemExit: 1
ERROR nibabel/tests/test_image_api.py::TestGiftiAPI::test_to_from_stream - SystemExit: 1
= 5319 passed, 54 skipped, 39 xfailed, 5 xpassed, 26985 warnings, 91 errors in 236.61s (0:03:56) =</pre>

python313Packages.pylibjpeg-rle
<pre>    INDEX_LEE = get_indexed_datasets(&quot;1.2.840.10008.1.2.1&quot;)
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/knspc9wgxn49dc4338h932a0xl86gcp0-python3.13-pylibjpeg-data-unstable-2024-03-28/lib/python3.13/site-packages/ljdata/manager.py:79: in get_indexed_datasets
    index[fname][&quot;ds&quot;] = dcmread(fpath)
                         ^^^^^^^^^^^^^^
/nix/store/jb5kx6nr0ckf3m1z047hkm110x1flvbq-python3.13-pydicom-3.0.2/lib/python3.13/site-packages/pydicom/filereader.py:1078: in dcmread
    dataset = read_partial(
/nix/store/jb5kx6nr0ckf3m1z047hkm110x1flvbq-python3.13-pydicom-3.0.2/lib/python3.13/site-packages/pydicom/filereader.py:839: in read_partial
    preamble = read_preamble(fileobj, force)
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/jb5kx6nr0ckf3m1z047hkm110x1flvbq-python3.13-pydicom-3.0.2/lib/python3.13/site-packages/pydicom/filereader.py:784: in read_preamble
    raise InvalidDicomError(
E   pydicom.errors.InvalidDicomError: File is missing DICOM File Meta Information header or the &#x27;DICM&#x27; prefix is missing from the header. Use force=True to force reading.
=========================== short test summary info ============================
ERROR tests/test_decode.py - pydicom.errors.InvalidDicomError: File is missing DICOM File Meta Informati...
ERROR tests/test_encode.py - pydicom.errors.InvalidDicomError: File is missing DICOM File Meta Informati...
ERROR tests/test_handler.py - pydicom.errors.InvalidDicomError: File is missing DICOM File Meta Informati...
ERROR tests/test_utils.py - pydicom.errors.InvalidDicomError: File is missing DICOM File Meta Informati...
!!!!!!!!!!!!!!!!!!! Interrupted: 4 errors during collection !!!!!!!!!!!!!!!!!!!!
============================== 4 errors in 1.78s ===============================</pre>

python313Packages.pynetdicom
<pre>FAILED pynetdicom/tests/test_acse.py::TestAsyncOpsNegotiation::test_req_response_reject - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED pynetdicom/tests/test_acse.py::TestAsyncOpsNegotiation::test_req_response_no_response - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED pynetdicom/tests/test_acse.py::TestAsyncOpsNegotiation::test_req_response_async - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED pynetdicom/tests/test_acse.py::TestNegotiateRelease::test_collision_req - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED pynetdicom/tests/test_acse.py::TestNegotiateRelease::test_release_no_response - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED pynetdicom/tests/test_acse.py::TestNegotiateRelease::test_coll_acc - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED pynetdicom/tests/test_acse.py::TestNegotiateRelease::test_collision_req_abort - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED pynetdicom/tests/test_acse.py::TestNegotiateRelease::test_collision_req_ap_abort - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED pynetdicom/tests/test_acse.py::TestNegotiateRelease::test_release_n_event_report - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED pynetdicom/tests/test_acse.py::TestNegotiateRelease::test_release_c_echo_request - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED pynetdicom/tests/test_ae.py::TestMakeServer::test_default_arguments - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED pynetdicom/tests/test_ae.py::TestMakeServer::test_custom_request_handler - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED pynetdicom/tests/test_ae.py::TestMakeServer::test_aet_bytes_deprecation - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED pynetdicom/tests/test_ae.py::TestStartServer::test_ae_title - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED pynetdicom/tests/test_ae.py::TestStartServer::test_contexts - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED pynetdicom/tests/test_ae.py::TestStartServer::test_ipv6 - PermissionError: [Errno 1] Operation not permitted
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!! KeyboardInterrupt !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
/nix/store/qcpx0pjlgkigibqijdy1wsy2kmc8shd2-python3-3.13.12/lib/python3.13/warnings.py:513: KeyboardInterrupt
(to show a full traceback on KeyboardInterrupt use --full-trace)
===== 128 failed, 50 passed, 594 deselected, 1 warning in 63.77s (0:01:03) =====</pre>

python314Packages.deid
<pre>FAILED deid/tests/test_sequence_jitter.py::TestSequenceJitter::test_jitter_multiple_levels_multiple_occurrences - StopIteration
FAILED deid/tests/test_sequence_jitter.py::TestSequenceJitter::test_jitter_one_level_multiple_occurrences - StopIteration
FAILED deid/tests/test_sequence_jitter.py::TestSequenceJitter::test_jitter_one_level_one_occurrence - StopIteration
FAILED deid/tests/test_sequence_jitter.py::TestSequenceJitter::test_jitter_single_named_field - StopIteration
FAILED deid/tests/test_sequence_jitter.py::TestSequenceJitter::test_jitter_single_tag_field - StopIteration
FAILED deid/tests/test_sequence_remove.py::TestSequenceRemove::test_remove_multiple_levels_multiple_occurrences - StopIteration
FAILED deid/tests/test_sequence_remove.py::TestSequenceRemove::test_remove_nested_named_field - StopIteration
FAILED deid/tests/test_sequence_remove.py::TestSequenceRemove::test_remove_one_level_multiple_occurrences - StopIteration
FAILED deid/tests/test_sequence_remove.py::TestSequenceRemove::test_remove_one_level_one_occurrence - StopIteration
FAILED deid/tests/test_sequence_remove.py::TestSequenceRemove::test_remove_single_named_field - StopIteration
FAILED deid/tests/test_sequence_remove.py::TestSequenceRemove::test_remove_single_tag_field - StopIteration
FAILED deid/tests/test_sequence_replace.py::TestSequenceReplace::test_replace_multiple_levels_multiple_occurrences - StopIteration
FAILED deid/tests/test_sequence_replace.py::TestSequenceReplace::test_replace_nested_named_field - StopIteration
FAILED deid/tests/test_sequence_replace.py::TestSequenceReplace::test_replace_one_level_multiple_occurrences - StopIteration
FAILED deid/tests/test_sequence_replace.py::TestSequenceReplace::test_replace_one_level_one_occurrence - StopIteration
FAILED deid/tests/test_sequence_replace.py::TestSequenceReplace::test_replace_single_named_field - StopIteration
FAILED deid/tests/test_sequence_replace.py::TestSequenceReplace::test_replace_single_tag_field - StopIteration
FAILED deid/tests/test_utils_files.py::TestDicom::test_get_files - AssertionError: 0 != 2
FAILED deid/tests/test_utils_files.py::TestDicom::test_get_files_as_list - AssertionError: 0 != 2
============ 221 failed, 30 passed, 1 skipped, 3 warnings in 18.03s ============</pre>

python314Packages.dicomweb-client
<pre>ERROR tests/test_web.py::test_uid_permissive_validation_pass[13-abc] - SystemExit: 1
ERROR tests/test_web.py::test_uid_permissive_validation_pass[hello] - SystemExit: 1
ERROR tests/test_web.py::test_uid_permissive_validation_pass[is it] - SystemExit: 1
ERROR tests/test_web.py::test_uid_permissive_validation_pass[you&#x27;re me] - SystemExit: 1
ERROR tests/test_web.py::test_uid_permissive_validation_fail[1.23.5@] - SystemExit: 1
ERROR tests/test_web.py::test_uid_permissive_validation_fail[1/23.4] - SystemExit: 1
FAILED tests/test_file.py::test_search_for_studies_with_filters - assert 0 &gt; 0
FAILED tests/test_file.py::test_search_for_series_in_study - assert 0 &gt; 0
FAILED tests/test_file.py::test_search_for_instances_in_study - assert 0 &gt; 0
FAILED tests/test_file.py::test_search_for_instances_in_series - assert 0 &gt; 0
FAILED tests/test_file.py::test_retrieve_study_metadata - assert 0 &gt; 0
FAILED tests/test_file.py::test_retrieve_series_metadata - assert 0 &gt; 0
FAILED tests/test_file.py::test_retrieve_instance_metadata - requests.exceptions.HTTPError: 500 Server Error:  Could not find instance &quot;...
FAILED tests/test_file.py::test_retrieve_instance - requests.exceptions.HTTPError: 500 Server Error:  Could not find instance &quot;...
FAILED tests/test_file.py::test_retrieve_instance_rle - requests.exceptions.HTTPError: 500 Server Error:  Could not find instance &quot;...
FAILED tests/test_file.py::test_retrieve_instance_with_default_media_type - requests.exceptions.HTTPError: 500 Server Error:  Could not find instance &quot;...
FAILED tests/test_file.py::test_retrieve_instance_with_any_transfer_syntax - requests.exceptions.HTTPError: 500 Server Error:  Could not find instance &quot;...
FAILED tests/test_file.py::test_retrieve_instance_frames - requests.exceptions.HTTPError: 500 Server Error:  Could not find instance &quot;...
FAILED tests/test_file.py::test_retrieve_instance_frames_rendered - requests.exceptions.HTTPError: 500 Server Error:  Could not find instance &quot;...
============ 13 failed, 194 passed, 2 warnings, 94 errors in 45.24s ============</pre>

python314Packages.nibabel
<pre>ERROR nibabel/tests/test_image_api.py::TestMGHAPI::test_shape - SystemExit: 1
ERROR nibabel/tests/test_image_api.py::TestMGHAPI::test_to_from_bytes - SystemExit: 1
ERROR nibabel/tests/test_image_api.py::TestMGHAPI::test_to_from_stream - SystemExit: 1
ERROR nibabel/tests/test_image_api.py::TestGiftiAPI::test_affine - SystemExit: 1
ERROR nibabel/tests/test_image_api.py::TestGiftiAPI::test_data_interface - SystemExit: 1
ERROR nibabel/tests/test_image_api.py::TestGiftiAPI::test_dtype - SystemExit: 1
ERROR nibabel/tests/test_image_api.py::TestGiftiAPI::test_file_stream_equivalence - SystemExit: 1
ERROR nibabel/tests/test_image_api.py::TestGiftiAPI::test_filenames - SystemExit: 1
ERROR nibabel/tests/test_image_api.py::TestGiftiAPI::test_from_url - SystemExit: 1
ERROR nibabel/tests/test_image_api.py::TestGiftiAPI::test_get_data_deprecated - SystemExit: 1
ERROR nibabel/tests/test_image_api.py::TestGiftiAPI::test_header - SystemExit: 1
ERROR nibabel/tests/test_image_api.py::TestGiftiAPI::test_header_shape - SystemExit: 1
ERROR nibabel/tests/test_image_api.py::TestGiftiAPI::test_mmap_parameter - SystemExit: 1
ERROR nibabel/tests/test_image_api.py::TestGiftiAPI::test_ndim - SystemExit: 1
ERROR nibabel/tests/test_image_api.py::TestGiftiAPI::test_no_slicing - SystemExit: 1
ERROR nibabel/tests/test_image_api.py::TestGiftiAPI::test_path_maybe_image - SystemExit: 1
ERROR nibabel/tests/test_image_api.py::TestGiftiAPI::test_shape - SystemExit: 1
ERROR nibabel/tests/test_image_api.py::TestGiftiAPI::test_to_from_bytes - SystemExit: 1
ERROR nibabel/tests/test_image_api.py::TestGiftiAPI::test_to_from_stream - SystemExit: 1
= 5318 passed, 54 skipped, 39 xfailed, 5 xpassed, 26973 warnings, 91 errors in 117.50s (0:01:57) =</pre>

python314Packages.pylibjpeg-rle
<pre>    INDEX_LEE = get_indexed_datasets(&quot;1.2.840.10008.1.2.1&quot;)
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/dz1rm8mms5ya2yh3b9clcr6va4k8qvhn-python3.14-pylibjpeg-data-unstable-2024-03-28/lib/python3.14/site-packages/ljdata/manager.py:79: in get_indexed_datasets
    index[fname][&quot;ds&quot;] = dcmread(fpath)
                         ^^^^^^^^^^^^^^
/nix/store/9ybv9zw7w8ggkjl96dnd1lvfabdzrwv2-python3.14-pydicom-3.0.2/lib/python3.14/site-packages/pydicom/filereader.py:1078: in dcmread
    dataset = read_partial(
/nix/store/9ybv9zw7w8ggkjl96dnd1lvfabdzrwv2-python3.14-pydicom-3.0.2/lib/python3.14/site-packages/pydicom/filereader.py:839: in read_partial
    preamble = read_preamble(fileobj, force)
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/9ybv9zw7w8ggkjl96dnd1lvfabdzrwv2-python3.14-pydicom-3.0.2/lib/python3.14/site-packages/pydicom/filereader.py:784: in read_preamble
    raise InvalidDicomError(
E   pydicom.errors.InvalidDicomError: File is missing DICOM File Meta Information header or the &#x27;DICM&#x27; prefix is missing from the header. Use force=True to force reading.
=========================== short test summary info ============================
ERROR tests/test_decode.py - pydicom.errors.InvalidDicomError: File is missing DICOM File Meta Informati...
ERROR tests/test_encode.py - pydicom.errors.InvalidDicomError: File is missing DICOM File Meta Informati...
ERROR tests/test_handler.py - pydicom.errors.InvalidDicomError: File is missing DICOM File Meta Informati...
ERROR tests/test_utils.py - pydicom.errors.InvalidDicomError: File is missing DICOM File Meta Informati...
!!!!!!!!!!!!!!!!!!! Interrupted: 4 errors during collection !!!!!!!!!!!!!!!!!!!!
============================== 4 errors in 2.76s ===============================</pre>

python314Packages.pynetdicom
<pre>FAILED pynetdicom/tests/test_acse.py::TestAsyncOpsNegotiation::test_req_response_no_response - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED pynetdicom/tests/test_acse.py::TestAsyncOpsNegotiation::test_req_response_async - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED pynetdicom/tests/test_acse.py::TestNegotiateRelease::test_collision_req - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED pynetdicom/tests/test_acse.py::TestNegotiateRelease::test_release_no_response - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED pynetdicom/tests/test_acse.py::TestNegotiateRelease::test_coll_acc - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED pynetdicom/tests/test_acse.py::TestNegotiateRelease::test_collision_req_abort - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED pynetdicom/tests/test_acse.py::TestNegotiateRelease::test_collision_req_ap_abort - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED pynetdicom/tests/test_acse.py::TestNegotiateRelease::test_release_n_event_report - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED pynetdicom/tests/test_acse.py::TestNegotiateRelease::test_release_c_echo_request - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED pynetdicom/tests/test_ae.py::TestMakeServer::test_default_arguments - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED pynetdicom/tests/test_ae.py::TestMakeServer::test_custom_request_handler - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED pynetdicom/tests/test_ae.py::TestMakeServer::test_aet_bytes_deprecation - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED pynetdicom/tests/test_ae.py::TestStartServer::test_ae_title - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED pynetdicom/tests/test_ae.py::TestStartServer::test_contexts - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED pynetdicom/tests/test_ae.py::TestStartServer::test_ipv6 - PermissionError: [Errno 1] Operation not permitted
FAILED pynetdicom/tests/test_ae.py::TestAEVerificationSCP::test_start_server_keyboard_interrupt - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!! KeyboardInterrupt !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
/nix/store/vinh1kffaxdk2x5s2fqx3x56x4hgcpwr-python3-3.14.3/lib/python3.14/linecache.py:98: KeyboardInterrupt
(to show a full traceback on KeyboardInterrupt use --full-trace)
===== 129 failed, 53 passed, 594 deselected, 1 warning in 60.26s (0:01:00) =====</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 90 packages failed to build:

- exo
- exo.dist
- intensity-normalization (python313Packages.intensity-normalization)
- intensity-normalization.dist (python313Packages.intensity-normalization.dist)
- python313Packages.dcmstack
- python313Packages.dcmstack.dist
- python313Packages.deid
- python313Packages.deid.dist
- python313Packages.dicom2nifti
- python313Packages.dicom2nifti.dist
- python313Packages.dicomweb-client
- python313Packages.dicomweb-client.dist
- python313Packages.dipy
- python313Packages.dipy.dist
- python313Packages.fslpy
- python313Packages.fslpy.dist
- python313Packages.heudiconv
- python313Packages.heudiconv.dist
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
- python313Packages.pybids
- python313Packages.pybids.dist
- python313Packages.pylibjpeg-rle
- python313Packages.pylibjpeg-rle.dist
- python313Packages.pynetdicom
- python313Packages.pynetdicom.dist
- python313Packages.spyder-kernels
- python313Packages.spyder-kernels.dist
- python313Packages.templateflow
- python313Packages.templateflow.dist
- python313Packages.tinygrad
- python313Packages.tinygrad.dist
- python313Packages.trx-python
- python313Packages.trx-python.dist
- python314Packages.dcmstack
- python314Packages.dcmstack.dist
- python314Packages.deid
- python314Packages.deid.dist
- python314Packages.dicom2nifti
- python314Packages.dicom2nifti.dist
- python314Packages.dicomweb-client
- python314Packages.dicomweb-client.dist
- python314Packages.dipy
- python314Packages.dipy.dist
- python314Packages.fslpy
- python314Packages.fslpy.dist
- python314Packages.heudiconv
- python314Packages.heudiconv.dist
- python314Packages.intensity-normalization
- python314Packages.intensity-normalization.dist
- python314Packages.nibabel
- python314Packages.nibabel.dist
- python314Packages.nilearn
- python314Packages.nilearn.dist
- python314Packages.nipy
- python314Packages.nipy.dist
- python314Packages.nipype
- python314Packages.nipype.dist
- python314Packages.nitime
- python314Packages.nitime.dist
- python314Packages.nitransforms
- python314Packages.nitransforms.dist
- python314Packages.niworkflows
- python314Packages.niworkflows.dist
- python314Packages.pybids
- python314Packages.pybids.dist
- python314Packages.pylibjpeg-rle
- python314Packages.pylibjpeg-rle.dist
- python314Packages.pynetdicom
- python314Packages.pynetdicom.dist
- python314Packages.spyder-kernels
- python314Packages.spyder-kernels.dist
- python314Packages.templateflow
- python314Packages.templateflow.dist
- python314Packages.tinygrad
- python314Packages.tinygrad.dist
- python314Packages.trx-python
- python314Packages.trx-python.dist

  :white_check_mark: 20 packages built:

- python313Packages.dicom-numpy
- python313Packages.dicom-numpy.dist
- python313Packages.pydicom
- python313Packages.pydicom.dist
- python313Packages.pylibjpeg
- python313Packages.pylibjpeg.dist
- python313Packages.pyorthanc
- python313Packages.pyorthanc.dist
- python313Packages.xnatpy
- python313Packages.xnatpy.dist
- python314Packages.dicom-numpy
- python314Packages.dicom-numpy.dist
- python314Packages.pydicom
- python314Packages.pydicom.dist
- python314Packages.pylibjpeg
- python314Packages.pylibjpeg.dist
- python314Packages.pyorthanc
- python314Packages.pyorthanc.dist
- python314Packages.xnatpy
- python314Packages.xnatpy.dist

---

Error logs: `aarch64-darwin`

python313Packages.deid
<pre>FAILED deid/tests/test_sequence_jitter.py::TestSequenceJitter::test_jitter_multiple_levels_multiple_occurrences - StopIteration
FAILED deid/tests/test_sequence_jitter.py::TestSequenceJitter::test_jitter_one_level_multiple_occurrences - StopIteration
FAILED deid/tests/test_sequence_jitter.py::TestSequenceJitter::test_jitter_one_level_one_occurrence - StopIteration
FAILED deid/tests/test_sequence_jitter.py::TestSequenceJitter::test_jitter_single_named_field - StopIteration
FAILED deid/tests/test_sequence_jitter.py::TestSequenceJitter::test_jitter_single_tag_field - StopIteration
FAILED deid/tests/test_sequence_remove.py::TestSequenceRemove::test_remove_multiple_levels_multiple_occurrences - StopIteration
FAILED deid/tests/test_sequence_remove.py::TestSequenceRemove::test_remove_nested_named_field - StopIteration
FAILED deid/tests/test_sequence_remove.py::TestSequenceRemove::test_remove_one_level_multiple_occurrences - StopIteration
FAILED deid/tests/test_sequence_remove.py::TestSequenceRemove::test_remove_one_level_one_occurrence - StopIteration
FAILED deid/tests/test_sequence_remove.py::TestSequenceRemove::test_remove_single_named_field - StopIteration
FAILED deid/tests/test_sequence_remove.py::TestSequenceRemove::test_remove_single_tag_field - StopIteration
FAILED deid/tests/test_sequence_replace.py::TestSequenceReplace::test_replace_multiple_levels_multiple_occurrences - StopIteration
FAILED deid/tests/test_sequence_replace.py::TestSequenceReplace::test_replace_nested_named_field - StopIteration
FAILED deid/tests/test_sequence_replace.py::TestSequenceReplace::test_replace_one_level_multiple_occurrences - StopIteration
FAILED deid/tests/test_sequence_replace.py::TestSequenceReplace::test_replace_one_level_one_occurrence - StopIteration
FAILED deid/tests/test_sequence_replace.py::TestSequenceReplace::test_replace_single_named_field - StopIteration
FAILED deid/tests/test_sequence_replace.py::TestSequenceReplace::test_replace_single_tag_field - StopIteration
FAILED deid/tests/test_utils_files.py::TestDicom::test_get_files - AssertionError: 0 != 2
FAILED deid/tests/test_utils_files.py::TestDicom::test_get_files_as_list - AssertionError: 0 != 2
============ 221 failed, 30 passed, 1 skipped, 3 warnings in 12.01s ============</pre>

python313Packages.dicomweb-client
<pre>ERROR tests/test_web.py::test_uid_permissive_validation_pass[13-abc] - SystemExit: 1
ERROR tests/test_web.py::test_uid_permissive_validation_pass[hello] - SystemExit: 1
ERROR tests/test_web.py::test_uid_permissive_validation_pass[is it] - SystemExit: 1
ERROR tests/test_web.py::test_uid_permissive_validation_pass[you&#x27;re me] - SystemExit: 1
ERROR tests/test_web.py::test_uid_permissive_validation_fail[1.23.5@] - SystemExit: 1
ERROR tests/test_web.py::test_uid_permissive_validation_fail[1/23.4] - SystemExit: 1
FAILED tests/test_file.py::test_search_for_studies_with_filters - assert 0 &gt; 0
FAILED tests/test_file.py::test_search_for_series_in_study - assert 0 &gt; 0
FAILED tests/test_file.py::test_search_for_instances_in_study - assert 0 &gt; 0
FAILED tests/test_file.py::test_search_for_instances_in_series - assert 0 &gt; 0
FAILED tests/test_file.py::test_retrieve_study_metadata - assert 0 &gt; 0
FAILED tests/test_file.py::test_retrieve_series_metadata - assert 0 &gt; 0
FAILED tests/test_file.py::test_retrieve_instance_metadata - requests.exceptions.HTTPError: 500 Server Error:  Could not find instance &quot;...
FAILED tests/test_file.py::test_retrieve_instance - requests.exceptions.HTTPError: 500 Server Error:  Could not find instance &quot;...
FAILED tests/test_file.py::test_retrieve_instance_rle - requests.exceptions.HTTPError: 500 Server Error:  Could not find instance &quot;...
FAILED tests/test_file.py::test_retrieve_instance_with_default_media_type - requests.exceptions.HTTPError: 500 Server Error:  Could not find instance &quot;...
FAILED tests/test_file.py::test_retrieve_instance_with_any_transfer_syntax - requests.exceptions.HTTPError: 500 Server Error:  Could not find instance &quot;...
FAILED tests/test_file.py::test_retrieve_instance_frames - requests.exceptions.HTTPError: 500 Server Error:  Could not find instance &quot;...
FAILED tests/test_file.py::test_retrieve_instance_frames_rendered - requests.exceptions.HTTPError: 500 Server Error:  Could not find instance &quot;...
============ 13 failed, 194 passed, 2 warnings, 94 errors in 22.37s ============</pre>

python313Packages.nibabel
<pre>ERROR nibabel/tests/test_image_api.py::TestMGHAPI::test_shape - SystemExit: 1
ERROR nibabel/tests/test_image_api.py::TestMGHAPI::test_to_from_bytes - SystemExit: 1
ERROR nibabel/tests/test_image_api.py::TestMGHAPI::test_to_from_stream - SystemExit: 1
ERROR nibabel/tests/test_image_api.py::TestGiftiAPI::test_affine - SystemExit: 1
ERROR nibabel/tests/test_image_api.py::TestGiftiAPI::test_data_interface - SystemExit: 1
ERROR nibabel/tests/test_image_api.py::TestGiftiAPI::test_dtype - SystemExit: 1
ERROR nibabel/tests/test_image_api.py::TestGiftiAPI::test_file_stream_equivalence - SystemExit: 1
ERROR nibabel/tests/test_image_api.py::TestGiftiAPI::test_filenames - SystemExit: 1
ERROR nibabel/tests/test_image_api.py::TestGiftiAPI::test_from_url - SystemExit: 1
ERROR nibabel/tests/test_image_api.py::TestGiftiAPI::test_get_data_deprecated - SystemExit: 1
ERROR nibabel/tests/test_image_api.py::TestGiftiAPI::test_header - SystemExit: 1
ERROR nibabel/tests/test_image_api.py::TestGiftiAPI::test_header_shape - SystemExit: 1
ERROR nibabel/tests/test_image_api.py::TestGiftiAPI::test_mmap_parameter - SystemExit: 1
ERROR nibabel/tests/test_image_api.py::TestGiftiAPI::test_ndim - SystemExit: 1
ERROR nibabel/tests/test_image_api.py::TestGiftiAPI::test_no_slicing - SystemExit: 1
ERROR nibabel/tests/test_image_api.py::TestGiftiAPI::test_path_maybe_image - SystemExit: 1
ERROR nibabel/tests/test_image_api.py::TestGiftiAPI::test_shape - SystemExit: 1
ERROR nibabel/tests/test_image_api.py::TestGiftiAPI::test_to_from_bytes - SystemExit: 1
ERROR nibabel/tests/test_image_api.py::TestGiftiAPI::test_to_from_stream - SystemExit: 1
= 5459 passed, 54 skipped, 39 xfailed, 5 xpassed, 24968 warnings, 91 errors in 167.74s (0:02:47) =</pre>

python313Packages.pylibjpeg-rle
<pre>    INDEX_LEE = get_indexed_datasets(&quot;1.2.840.10008.1.2.1&quot;)
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/vfa5vm44a05zha6n9ccki0jcaw4acflz-python3.13-pylibjpeg-data-unstable-2024-03-28/lib/python3.13/site-packages/ljdata/manager.py:79: in get_indexed_datasets
    index[fname][&quot;ds&quot;] = dcmread(fpath)
                         ^^^^^^^^^^^^^^
/nix/store/lmhnndi4xlbnzir4k0iapzwy4wgnhkj4-python3.13-pydicom-3.0.2/lib/python3.13/site-packages/pydicom/filereader.py:1078: in dcmread
    dataset = read_partial(
/nix/store/lmhnndi4xlbnzir4k0iapzwy4wgnhkj4-python3.13-pydicom-3.0.2/lib/python3.13/site-packages/pydicom/filereader.py:839: in read_partial
    preamble = read_preamble(fileobj, force)
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/lmhnndi4xlbnzir4k0iapzwy4wgnhkj4-python3.13-pydicom-3.0.2/lib/python3.13/site-packages/pydicom/filereader.py:784: in read_preamble
    raise InvalidDicomError(
E   pydicom.errors.InvalidDicomError: File is missing DICOM File Meta Information header or the &#x27;DICM&#x27; prefix is missing from the header. Use force=True to force reading.
=========================== short test summary info ============================
ERROR tests/test_decode.py - pydicom.errors.InvalidDicomError: File is missing DICOM File Meta Informati...
ERROR tests/test_encode.py - pydicom.errors.InvalidDicomError: File is missing DICOM File Meta Informati...
ERROR tests/test_handler.py - pydicom.errors.InvalidDicomError: File is missing DICOM File Meta Informati...
ERROR tests/test_utils.py - pydicom.errors.InvalidDicomError: File is missing DICOM File Meta Informati...
!!!!!!!!!!!!!!!!!!! Interrupted: 4 errors during collection !!!!!!!!!!!!!!!!!!!!
============================== 4 errors in 1.52s ===============================</pre>

python313Packages.pynetdicom
<pre>FAILED pynetdicom/tests/test_acse.py::TestAsyncOpsNegotiation::test_req_response_reject - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED pynetdicom/tests/test_acse.py::TestAsyncOpsNegotiation::test_req_response_no_response - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED pynetdicom/tests/test_acse.py::TestAsyncOpsNegotiation::test_req_response_async - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED pynetdicom/tests/test_acse.py::TestNegotiateRelease::test_collision_req - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED pynetdicom/tests/test_acse.py::TestNegotiateRelease::test_release_no_response - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED pynetdicom/tests/test_acse.py::TestNegotiateRelease::test_coll_acc - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED pynetdicom/tests/test_acse.py::TestNegotiateRelease::test_collision_req_abort - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED pynetdicom/tests/test_acse.py::TestNegotiateRelease::test_collision_req_ap_abort - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED pynetdicom/tests/test_acse.py::TestNegotiateRelease::test_release_n_event_report - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED pynetdicom/tests/test_acse.py::TestNegotiateRelease::test_release_c_echo_request - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED pynetdicom/tests/test_ae.py::TestMakeServer::test_default_arguments - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED pynetdicom/tests/test_ae.py::TestMakeServer::test_custom_request_handler - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED pynetdicom/tests/test_ae.py::TestMakeServer::test_aet_bytes_deprecation - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED pynetdicom/tests/test_ae.py::TestStartServer::test_ae_title - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED pynetdicom/tests/test_ae.py::TestStartServer::test_contexts - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED pynetdicom/tests/test_ae.py::TestStartServer::test_ipv6 - PermissionError: [Errno 1] Operation not permitted
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!! KeyboardInterrupt !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
/nix/store/qabiwfbf61gaky68k0klvyjvd8zavmxb-python3-3.13.12/lib/python3.13/linecache.py:88: KeyboardInterrupt
(to show a full traceback on KeyboardInterrupt use --full-trace)
========== 128 failed, 50 passed, 594 deselected, 1 warning in 48.82s ==========</pre>

python313Packages.spyder-kernels
<pre>adding &#x27;spyder_kernels/utils/mpl.py&#x27;
adding &#x27;spyder_kernels/utils/nsview.py&#x27;
adding &#x27;spyder_kernels/utils/pythonenv.py&#x27;
adding &#x27;spyder_kernels/utils/style.py&#x27;
adding &#x27;spyder_kernels/utils/test_utils.py&#x27;
adding &#x27;spyder_kernels-3.1.3.dist-info/licenses/AUTHORS.txt&#x27;
adding &#x27;spyder_kernels-3.1.3.dist-info/licenses/LICENSE.txt&#x27;
adding &#x27;spyder_kernels-3.1.3.dist-info/METADATA&#x27;
adding &#x27;spyder_kernels-3.1.3.dist-info/WHEEL&#x27;
adding &#x27;spyder_kernels-3.1.3.dist-info/top_level.txt&#x27;
adding &#x27;spyder_kernels-3.1.3.dist-info/RECORD&#x27;
removing build/bdist.macosx-14.0-arm64/wheel
Successfully built spyder_kernels-3.1.3-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for spyder_kernels-3.1.3-py3-none-any.whl
  - ipykernel&lt;7,&gt;=6.29.3 not satisfied by version 7.1.0</pre>

python314Packages.deid
<pre>FAILED deid/tests/test_sequence_jitter.py::TestSequenceJitter::test_jitter_multiple_levels_multiple_occurrences - StopIteration
FAILED deid/tests/test_sequence_jitter.py::TestSequenceJitter::test_jitter_one_level_multiple_occurrences - StopIteration
FAILED deid/tests/test_sequence_jitter.py::TestSequenceJitter::test_jitter_one_level_one_occurrence - StopIteration
FAILED deid/tests/test_sequence_jitter.py::TestSequenceJitter::test_jitter_single_named_field - StopIteration
FAILED deid/tests/test_sequence_jitter.py::TestSequenceJitter::test_jitter_single_tag_field - StopIteration
FAILED deid/tests/test_sequence_remove.py::TestSequenceRemove::test_remove_multiple_levels_multiple_occurrences - StopIteration
FAILED deid/tests/test_sequence_remove.py::TestSequenceRemove::test_remove_nested_named_field - StopIteration
FAILED deid/tests/test_sequence_remove.py::TestSequenceRemove::test_remove_one_level_multiple_occurrences - StopIteration
FAILED deid/tests/test_sequence_remove.py::TestSequenceRemove::test_remove_one_level_one_occurrence - StopIteration
FAILED deid/tests/test_sequence_remove.py::TestSequenceRemove::test_remove_single_named_field - StopIteration
FAILED deid/tests/test_sequence_remove.py::TestSequenceRemove::test_remove_single_tag_field - StopIteration
FAILED deid/tests/test_sequence_replace.py::TestSequenceReplace::test_replace_multiple_levels_multiple_occurrences - StopIteration
FAILED deid/tests/test_sequence_replace.py::TestSequenceReplace::test_replace_nested_named_field - StopIteration
FAILED deid/tests/test_sequence_replace.py::TestSequenceReplace::test_replace_one_level_multiple_occurrences - StopIteration
FAILED deid/tests/test_sequence_replace.py::TestSequenceReplace::test_replace_one_level_one_occurrence - StopIteration
FAILED deid/tests/test_sequence_replace.py::TestSequenceReplace::test_replace_single_named_field - StopIteration
FAILED deid/tests/test_sequence_replace.py::TestSequenceReplace::test_replace_single_tag_field - StopIteration
FAILED deid/tests/test_utils_files.py::TestDicom::test_get_files - AssertionError: 0 != 2
FAILED deid/tests/test_utils_files.py::TestDicom::test_get_files_as_list - AssertionError: 0 != 2
============ 221 failed, 30 passed, 1 skipped, 3 warnings in 19.62s ============</pre>

python314Packages.dicomweb-client
<pre>ERROR tests/test_web.py::test_uid_permissive_validation_pass[13-abc] - SystemExit: 1
ERROR tests/test_web.py::test_uid_permissive_validation_pass[hello] - SystemExit: 1
ERROR tests/test_web.py::test_uid_permissive_validation_pass[is it] - SystemExit: 1
ERROR tests/test_web.py::test_uid_permissive_validation_pass[you&#x27;re me] - SystemExit: 1
ERROR tests/test_web.py::test_uid_permissive_validation_fail[1.23.5@] - SystemExit: 1
ERROR tests/test_web.py::test_uid_permissive_validation_fail[1/23.4] - SystemExit: 1
FAILED tests/test_file.py::test_search_for_studies_with_filters - assert 0 &gt; 0
FAILED tests/test_file.py::test_search_for_series_in_study - assert 0 &gt; 0
FAILED tests/test_file.py::test_search_for_instances_in_study - assert 0 &gt; 0
FAILED tests/test_file.py::test_search_for_instances_in_series - assert 0 &gt; 0
FAILED tests/test_file.py::test_retrieve_study_metadata - assert 0 &gt; 0
FAILED tests/test_file.py::test_retrieve_series_metadata - assert 0 &gt; 0
FAILED tests/test_file.py::test_retrieve_instance_metadata - requests.exceptions.HTTPError: 500 Server Error:  Could not find instance &quot;...
FAILED tests/test_file.py::test_retrieve_instance - requests.exceptions.HTTPError: 500 Server Error:  Could not find instance &quot;...
FAILED tests/test_file.py::test_retrieve_instance_rle - requests.exceptions.HTTPError: 500 Server Error:  Could not find instance &quot;...
FAILED tests/test_file.py::test_retrieve_instance_with_default_media_type - requests.exceptions.HTTPError: 500 Server Error:  Could not find instance &quot;...
FAILED tests/test_file.py::test_retrieve_instance_with_any_transfer_syntax - requests.exceptions.HTTPError: 500 Server Error:  Could not find instance &quot;...
FAILED tests/test_file.py::test_retrieve_instance_frames - requests.exceptions.HTTPError: 500 Server Error:  Could not find instance &quot;...
FAILED tests/test_file.py::test_retrieve_instance_frames_rendered - requests.exceptions.HTTPError: 500 Server Error:  Could not find instance &quot;...
============ 13 failed, 194 passed, 2 warnings, 94 errors in 24.00s ============</pre>

python314Packages.nibabel
<pre>ERROR nibabel/tests/test_image_api.py::TestMGHAPI::test_shape - SystemExit: 1
ERROR nibabel/tests/test_image_api.py::TestMGHAPI::test_to_from_bytes - SystemExit: 1
ERROR nibabel/tests/test_image_api.py::TestMGHAPI::test_to_from_stream - SystemExit: 1
ERROR nibabel/tests/test_image_api.py::TestGiftiAPI::test_affine - SystemExit: 1
ERROR nibabel/tests/test_image_api.py::TestGiftiAPI::test_data_interface - SystemExit: 1
ERROR nibabel/tests/test_image_api.py::TestGiftiAPI::test_dtype - SystemExit: 1
ERROR nibabel/tests/test_image_api.py::TestGiftiAPI::test_file_stream_equivalence - SystemExit: 1
ERROR nibabel/tests/test_image_api.py::TestGiftiAPI::test_filenames - SystemExit: 1
ERROR nibabel/tests/test_image_api.py::TestGiftiAPI::test_from_url - SystemExit: 1
ERROR nibabel/tests/test_image_api.py::TestGiftiAPI::test_get_data_deprecated - SystemExit: 1
ERROR nibabel/tests/test_image_api.py::TestGiftiAPI::test_header - SystemExit: 1
ERROR nibabel/tests/test_image_api.py::TestGiftiAPI::test_header_shape - SystemExit: 1
ERROR nibabel/tests/test_image_api.py::TestGiftiAPI::test_mmap_parameter - SystemExit: 1
ERROR nibabel/tests/test_image_api.py::TestGiftiAPI::test_ndim - SystemExit: 1
ERROR nibabel/tests/test_image_api.py::TestGiftiAPI::test_no_slicing - SystemExit: 1
ERROR nibabel/tests/test_image_api.py::TestGiftiAPI::test_path_maybe_image - SystemExit: 1
ERROR nibabel/tests/test_image_api.py::TestGiftiAPI::test_shape - SystemExit: 1
ERROR nibabel/tests/test_image_api.py::TestGiftiAPI::test_to_from_bytes - SystemExit: 1
ERROR nibabel/tests/test_image_api.py::TestGiftiAPI::test_to_from_stream - SystemExit: 1
= 5458 passed, 54 skipped, 39 xfailed, 5 xpassed, 24956 warnings, 91 errors in 133.82s (0:02:13) =</pre>

python314Packages.pylibjpeg-rle
<pre>    INDEX_LEE = get_indexed_datasets(&quot;1.2.840.10008.1.2.1&quot;)
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/hy6z8cb8a6rhnmng0g8csbir83aknh9d-python3.14-pylibjpeg-data-unstable-2024-03-28/lib/python3.14/site-packages/ljdata/manager.py:79: in get_indexed_datasets
    index[fname][&quot;ds&quot;] = dcmread(fpath)
                         ^^^^^^^^^^^^^^
/nix/store/8sggbhwzyzfci2brvsan13srjhgb6wrw-python3.14-pydicom-3.0.2/lib/python3.14/site-packages/pydicom/filereader.py:1078: in dcmread
    dataset = read_partial(
/nix/store/8sggbhwzyzfci2brvsan13srjhgb6wrw-python3.14-pydicom-3.0.2/lib/python3.14/site-packages/pydicom/filereader.py:839: in read_partial
    preamble = read_preamble(fileobj, force)
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/8sggbhwzyzfci2brvsan13srjhgb6wrw-python3.14-pydicom-3.0.2/lib/python3.14/site-packages/pydicom/filereader.py:784: in read_preamble
    raise InvalidDicomError(
E   pydicom.errors.InvalidDicomError: File is missing DICOM File Meta Information header or the &#x27;DICM&#x27; prefix is missing from the header. Use force=True to force reading.
=========================== short test summary info ============================
ERROR tests/test_decode.py - pydicom.errors.InvalidDicomError: File is missing DICOM File Meta Informati...
ERROR tests/test_encode.py - pydicom.errors.InvalidDicomError: File is missing DICOM File Meta Informati...
ERROR tests/test_handler.py - pydicom.errors.InvalidDicomError: File is missing DICOM File Meta Informati...
ERROR tests/test_utils.py - pydicom.errors.InvalidDicomError: File is missing DICOM File Meta Informati...
!!!!!!!!!!!!!!!!!!! Interrupted: 4 errors during collection !!!!!!!!!!!!!!!!!!!!
============================== 4 errors in 1.64s ===============================</pre>

python314Packages.pynetdicom
<pre>FAILED pynetdicom/tests/test_acse.py::TestAsyncOpsNegotiation::test_req_response_reject - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED pynetdicom/tests/test_acse.py::TestAsyncOpsNegotiation::test_req_response_no_response - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED pynetdicom/tests/test_acse.py::TestAsyncOpsNegotiation::test_req_response_async - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED pynetdicom/tests/test_acse.py::TestNegotiateRelease::test_collision_req - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED pynetdicom/tests/test_acse.py::TestNegotiateRelease::test_release_no_response - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED pynetdicom/tests/test_acse.py::TestNegotiateRelease::test_coll_acc - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED pynetdicom/tests/test_acse.py::TestNegotiateRelease::test_collision_req_abort - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED pynetdicom/tests/test_acse.py::TestNegotiateRelease::test_collision_req_ap_abort - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED pynetdicom/tests/test_acse.py::TestNegotiateRelease::test_release_n_event_report - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED pynetdicom/tests/test_acse.py::TestNegotiateRelease::test_release_c_echo_request - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED pynetdicom/tests/test_ae.py::TestMakeServer::test_default_arguments - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED pynetdicom/tests/test_ae.py::TestMakeServer::test_custom_request_handler - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED pynetdicom/tests/test_ae.py::TestMakeServer::test_aet_bytes_deprecation - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED pynetdicom/tests/test_ae.py::TestStartServer::test_ae_title - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED pynetdicom/tests/test_ae.py::TestStartServer::test_contexts - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED pynetdicom/tests/test_ae.py::TestStartServer::test_ipv6 - PermissionError: [Errno 1] Operation not permitted
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!! KeyboardInterrupt !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
/nix/store/dfkim8vahgdqhk1lrxz1j4mcighlrk99-python3-3.14.3/lib/python3.14/ast.py:397: KeyboardInterrupt
(to show a full traceback on KeyboardInterrupt use --full-trace)
========== 128 failed, 50 passed, 594 deselected, 1 warning in 52.11s ==========</pre>
