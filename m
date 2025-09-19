From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.llvmlite: 0.45.0rc1 -> 0.45.0; python313Packages.numba: 0.62.0rc1 -> 0.62.0
Date: Fri, 19 Sep 2025 01:04:33 +0000
Message-ID: <444165.c3310136914@nixpkgs.nixlore.dev>
In-Reply-To: <444165@nixpkgs.nixlore.dev>
References: <444165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444165#issuecomment-3310136914
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 444165`
Commit: `3a12614ab8c21f1f52af92c8c3d0ae22359db7e7`

---
### `aarch64-linux`

  :x: 86 packages failed to build:

- beets-unstable (beetsPackages.beets-unstable)
- beets-unstable.dist (beetsPackages.beets-unstable.dist)
- beets-unstable.doc (beetsPackages.beets-unstable.doc)
- beets-unstable.man (beetsPackages.beets-unstable.man)
- home-assistant-component-tests.tami4
- lacus
- lacus.dist
- newelle
- python312Packages.cnvkit
- python312Packages.cnvkit.dist
- python312Packages.coffea
- python312Packages.coffea.dist
- python312Packages.dask-awkward
- python312Packages.dask-awkward.dist
- python312Packages.dask-histogram
- python312Packages.dask-histogram.dist
- python312Packages.fastjet
- python312Packages.fastjet.dist
- python312Packages.lacuscore
- python312Packages.lacuscore.dist
- python312Packages.plopp
- python312Packages.plopp.dist
- python312Packages.pyannote-audio
- python312Packages.pyannote-audio.dist
- python312Packages.pymoo
- python312Packages.pymoo.dist
- python312Packages.pypasser
- python312Packages.pypasser.dist
- python312Packages.scipp
- python312Packages.scipp.dist
- python312Packages.tami4edgeapi
- python312Packages.tami4edgeapi.dist
- python312Packages.timezonefinder
- python312Packages.timezonefinder.dist
- python312Packages.torch-audiomentations
- python312Packages.torch-audiomentations.dist
- python312Packages.torchcrepe
- python312Packages.torchcrepe.dist
- python312Packages.vector
- python312Packages.vector.dist
- python312Packages.whisperx
- python312Packages.whisperx.dist
- python312Packages.ydata-profiling
- python312Packages.ydata-profiling.dist
- python313Packages.cnvkit
- python313Packages.cnvkit.dist
- python313Packages.coffea
- python313Packages.coffea.dist
- python313Packages.dask-awkward
- python313Packages.dask-awkward.dist
- python313Packages.dask-glm
- python313Packages.dask-glm.dist
- python313Packages.dask-histogram
- python313Packages.dask-histogram.dist
- python313Packages.dask-ml
- python313Packages.dask-ml.dist
- python313Packages.fastjet
- python313Packages.fastjet.dist
- python313Packages.lacuscore
- python313Packages.lacuscore.dist
- python313Packages.plopp
- python313Packages.plopp.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- python313Packages.pymoo
- python313Packages.pymoo.dist
- python313Packages.pypasser
- python313Packages.pypasser.dist
- python313Packages.scipp
- python313Packages.scipp.dist
- python313Packages.tami4edgeapi
- python313Packages.tami4edgeapi.dist
- python313Packages.timezonefinder
- python313Packages.timezonefinder.dist
- python313Packages.torch-audiomentations
- python313Packages.torch-audiomentations.dist
- python313Packages.torchcrepe
- python313Packages.torchcrepe.dist
- python313Packages.vector
- python313Packages.vector.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- python313Packages.ydata-profiling
- python313Packages.ydata-profiling.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist

  :white_check_mark: 217 packages built:

- backgroundremover
- backgroundremover.dist
- beets (beetsPackages.beets, beetsPackages.beets-stable, python313Packages.beets)
- beets.dist (beetsPackages.beets-stable.dist, beetsPackages.beets.dist, python313Packages.beets.dist)
- beets.doc (beetsPackages.beets-stable.doc, beetsPackages.beets.doc, python313Packages.beets.doc)
- beets.man (beetsPackages.beets-stable.man, beetsPackages.beets.man, python313Packages.beets.man)
- dbx
- dbx.dist
- dolfinx
- mlflow-server
- mlflow-server.dist
- molbar (python313Packages.molbar)
- molbar.dist (python313Packages.molbar.dist)
- openai-whisper (python313Packages.openai-whisper)
- openai-whisper.dist (python313Packages.openai-whisper.dist)
- pianotrans
- pianotrans.dist
- pitivi
- python312Packages.ale-py
- python312Packages.ale-py.dist
- python312Packages.anndata
- python312Packages.anndata.dist
- python312Packages.apricot-select
- python312Packages.apricot-select.dist
- python312Packages.array-api-compat
- python312Packages.array-api-compat.dist
- python312Packages.awkward
- python312Packages.awkward-pandas
- python312Packages.awkward-pandas.dist
- python312Packages.awkward.dist
- python312Packages.beetcamp
- python312Packages.beetcamp.dist
- python312Packages.beets
- python312Packages.beets.dist
- python312Packages.beets.doc
- python312Packages.beets.man
- python312Packages.correctionlib
- python312Packages.correctionlib.dist
- python312Packages.cppe
- python312Packages.cppe.dist
- python312Packages.dask-glm
- python312Packages.dask-glm.dist
- python312Packages.dask-ml
- python312Packages.dask-ml.dist
- python312Packages.datashader
- python312Packages.datashader.dist
- python312Packages.dscribe
- python312Packages.dscribe.dist
- python312Packages.fast-array-utils
- python312Packages.fast-array-utils.dist
- python312Packages.fenics-dolfinx
- python312Packages.fenics-dolfinx.dist
- python312Packages.fenics-ffcx
- python312Packages.fenics-ffcx.dist
- python312Packages.galois
- python312Packages.galois.dist
- python312Packages.gumath
- python312Packages.gumath.dist
- python312Packages.gymnasium
- python312Packages.gymnasium.dist
- python312Packages.hyppo
- python312Packages.hyppo.dist
- python312Packages.librosa
- python312Packages.librosa.dist
- python312Packages.llvmlite
- python312Packages.llvmlite.dist
- python312Packages.loompy
- python312Packages.loompy.dist
- python312Packages.miasm
- python312Packages.miasm.dist
- python312Packages.minari
- python312Packages.minari.dist
- python312Packages.mlcroissant
- python312Packages.mlcroissant.dist
- python312Packages.mlflow
- python312Packages.mlflow.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mmengine
- python312Packages.mmengine.dist
- python312Packages.molbar
- python312Packages.molbar.dist
- python312Packages.mplhep
- python312Packages.mplhep.dist
- python312Packages.numba
- python312Packages.numba-scipy
- python312Packages.numba-scipy.dist
- python312Packages.numba.dist
- python312Packages.numbaWithCuda
- python312Packages.numbaWithCuda.dist
- python312Packages.numbagg
- python312Packages.numbagg.dist
- python312Packages.numpy-groupies
- python312Packages.numpy-groupies.dist
- python312Packages.openai-whisper
- python312Packages.openai-whisper.dist
- python312Packages.pettingzoo
- python312Packages.pettingzoo.dist
- python312Packages.piano-transcription-inference
- python312Packages.piano-transcription-inference.dist
- python312Packages.pomegranate
- python312Packages.pomegranate.dist
- python312Packages.pygmo
- python312Packages.pymatgen
- python312Packages.pymatgen.dist
- python312Packages.pymatting
- python312Packages.pymatting.dist
- python312Packages.resampy
- python312Packages.resampy.dist
- python312Packages.sagemaker-mlflow
- python312Packages.sagemaker-mlflow.dist
- python312Packages.shap
- python312Packages.shap.dist
- python312Packages.shimmy
- python312Packages.shimmy.dist
- python312Packages.skrl
- python312Packages.skrl.dist
- python312Packages.sparse
- python312Packages.sparse.dist
- python312Packages.speechrecognition
- python312Packages.speechrecognition.dist
- python312Packages.stable-baselines3
- python312Packages.stable-baselines3.dist
- python312Packages.stytra
- python312Packages.stytra.dist
- python312Packages.sumo
- python312Packages.sumo.dist
- python312Packages.tianshou
- python312Packages.tianshou.dist
- python312Packages.torchlibrosa
- python312Packages.torchlibrosa.dist
- python312Packages.uproot
- python312Packages.uproot.dist
- python312Packages.xarray-einstats
- python312Packages.xarray-einstats.dist
- python313Packages.anndata
- python313Packages.anndata.dist
- python313Packages.apricot-select
- python313Packages.apricot-select.dist
- python313Packages.array-api-compat
- python313Packages.array-api-compat.dist
- python313Packages.awkward
- python313Packages.awkward-pandas
- python313Packages.awkward-pandas.dist
- python313Packages.awkward.dist
- python313Packages.beetcamp
- python313Packages.beetcamp.dist
- python313Packages.correctionlib
- python313Packages.correctionlib.dist
- python313Packages.cppe
- python313Packages.cppe.dist
- python313Packages.datashader
- python313Packages.datashader.dist
- python313Packages.dscribe
- python313Packages.dscribe.dist
- python313Packages.fast-array-utils
- python313Packages.fast-array-utils.dist
- python313Packages.fenics-dolfinx
- python313Packages.fenics-dolfinx.dist
- python313Packages.fenics-ffcx
- python313Packages.fenics-ffcx.dist
- python313Packages.galois
- python313Packages.galois.dist
- python313Packages.gumath
- python313Packages.gumath.dist
- python313Packages.librosa
- python313Packages.librosa.dist
- python313Packages.llvmlite
- python313Packages.llvmlite.dist
- python313Packages.loompy
- python313Packages.loompy.dist
- python313Packages.mlcroissant
- python313Packages.mlcroissant.dist
- python313Packages.mlflow
- python313Packages.mlflow.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.mplhep
- python313Packages.mplhep.dist
- python313Packages.numba
- python313Packages.numba-scipy
- python313Packages.numba-scipy.dist
- python313Packages.numba.dist
- python313Packages.numbaWithCuda
- python313Packages.numbaWithCuda.dist
- python313Packages.numbagg
- python313Packages.numbagg.dist
- python313Packages.numpy-groupies
- python313Packages.numpy-groupies.dist
- python313Packages.piano-transcription-inference
- python313Packages.piano-transcription-inference.dist
- python313Packages.pomegranate
- python313Packages.pomegranate.dist
- python313Packages.pygmo
- python313Packages.pymatting
- python313Packages.pymatting.dist
- python313Packages.resampy
- python313Packages.resampy.dist
- python313Packages.sagemaker-mlflow
- python313Packages.sagemaker-mlflow.dist
- python313Packages.shap
- python313Packages.shap.dist
- python313Packages.sparse
- python313Packages.sparse.dist
- python313Packages.speechrecognition
- python313Packages.speechrecognition.dist
- python313Packages.stytra
- python313Packages.stytra.dist
- python313Packages.torchlibrosa
- python313Packages.torchlibrosa.dist
- python313Packages.uproot
- python313Packages.uproot.dist
- python313Packages.xarray-einstats
- python313Packages.xarray-einstats.dist
- supergee

---

Error logs: `aarch64-linux`

beets-unstable
<pre>play								play
playlist							playlist
plexupdate							plexupdate
random								random
replace							      &lt;
replaygain							replaygain
rewrite								rewrite
scrub								scrub
smartplaylist							smartplaylist
sonosupdate							sonosupdate
spotify								spotify
subsonicplaylist						subsonicplaylist
subsonicupdate							subsonicupdate
substitute							substitute
the								the
thumbnails							thumbnails
types								types
unimported							unimported
web								web
zero								zero</pre>

python312Packages.dask-awkward
<pre>Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Setting SETUPTOOLS_SCM_PRETEND_VERSION to 2025.5.0
Including all tracked files automatically
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built dask_awkward-2025.5.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for dask_awkward-2025.5.0-py3-none-any.whl
  - dask&lt;2025.4.0,&gt;=2023.04.0 not satisfied by version 2025.7.0</pre>

python313Packages.dask-glm
<pre>dask_glm/tests/test_algos_families.py::test_basic_reg_descent[numpy-reg2-0.01-Logistic-10-1000-proximal_grad-kwargs1]
  /build/source/dask_glm/utils.py:66: RuntimeWarning: overflow encountered in exp
    return np.exp(A)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
SKIPPED [147] dask_glm/tests/test_algos_families.py:42: could not import &#x27;cupy&#x27;: No module named &#x27;cupy&#x27;
SKIPPED [12] dask_glm/tests/test_admm.py:60: could not import &#x27;cupy&#x27;: No module named &#x27;cupy&#x27;
SKIPPED [2] dask_glm/tests/test_estimators.py:89: could not import &#x27;cupy&#x27;: No module named &#x27;cupy&#x27;
SKIPPED [2] dask_glm/tests/test_estimators.py:69: could not import &#x27;cupy&#x27;: No module named &#x27;cupy&#x27;
SKIPPED [2] dask_glm/tests/test_estimators.py:108: could not import &#x27;cupy&#x27;: No module named &#x27;cupy&#x27;
SKIPPED [2] dask_glm/tests/test_estimators.py:128: could not import &#x27;cupy&#x27;: No module named &#x27;cupy&#x27;
SKIPPED [1] dask_glm/tests/test_estimators.py:149: could not import &#x27;dask_searchcv&#x27;: No module named &#x27;dask_searchcv&#x27;
SKIPPED [1] dask_glm/tests/test_utils.py:154: could not import &#x27;cupy&#x27;: No module named &#x27;cupy&#x27;
XFAIL dask_glm/tests/test_estimators.py::test_fit[True-False-True] - TODO: ValueError: This operation requires consistent fill-values, but argument 1 had a fill value of 1.0, which is different from a fill_value of 0.0 in the first argument
XFAIL dask_glm/tests/test_estimators.py::test_lm[True-False-True] - TODO: ValueError: This operation requires consistent fill-values, but argument 1 had a fill value of 1.0, which is different from a fill_value of 0.0 in the first argument
XFAIL dask_glm/tests/test_estimators.py::test_big[True-False-True] - TODO: ValueError: This operation requires consistent fill-values, but argument 1 had a fill value of 1.0, which is different from a fill_value of 0.0 in the first argument
XFAIL dask_glm/tests/test_estimators.py::test_poisson_fit[True-False-True] - TODO: ValueError: This operation requires consistent fill-values, but argument 1 had a fill value of 1.0, which is different from a fill_value of 0.0 in the first argument
XFAIL dask_glm/tests/test_utils.py::test_add_intercept_sparse_dask - TODO: ValueError: This operation requires consistent fill-values, but argument 1 had a fill value of 1.0, which is different from a fill_value of 0.0 in the first argument.
= 1 failed, 388 passed, 169 skipped, 5 xfailed, 1 xpassed, 73 warnings in 892.99s (0:14:52) =</pre>
