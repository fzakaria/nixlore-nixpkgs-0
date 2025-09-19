From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.llvmlite: 0.45.0rc1 -> 0.45.0; python313Packages.numba: 0.62.0rc1 -> 0.62.0
Date: Fri, 19 Sep 2025 23:46:07 +0000
Message-ID: <444165.c3314213016@nixpkgs.nixlore.dev>
In-Reply-To: <444165@nixpkgs.nixlore.dev>
References: <444165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444165#issuecomment-3314213016
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 444165`
Commit: `3a12614ab8c21f1f52af92c8c3d0ae22359db7e7`

---
### `x86_64-linux`

  :x: 52 packages failed to build:

- beets-unstable (beetsPackages.beets-unstable)
- beets-unstable.dist (beetsPackages.beets-unstable.dist)
- beets-unstable.doc (beetsPackages.beets-unstable.doc)
- beets-unstable.man (beetsPackages.beets-unstable.man)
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
- python312Packages.plopp
- python312Packages.plopp.dist
- python312Packages.pymoo
- python312Packages.pymoo.dist
- python312Packages.scanpy
- python312Packages.scanpy.dist
- python312Packages.scipp
- python312Packages.scipp.dist
- python312Packages.timezonefinder
- python312Packages.timezonefinder.dist
- python312Packages.vector
- python312Packages.vector.dist
- python312Packages.ydata-profiling
- python312Packages.ydata-profiling.dist
- python313Packages.cnvkit
- python313Packages.cnvkit.dist
- python313Packages.coffea
- python313Packages.coffea.dist
- python313Packages.dask-awkward
- python313Packages.dask-awkward.dist
- python313Packages.dask-histogram
- python313Packages.dask-histogram.dist
- python313Packages.fastjet
- python313Packages.fastjet.dist
- python313Packages.plopp
- python313Packages.plopp.dist
- python313Packages.pymoo
- python313Packages.pymoo.dist
- python313Packages.scanpy
- python313Packages.scanpy.dist
- python313Packages.scipp
- python313Packages.scipp.dist
- python313Packages.timezonefinder
- python313Packages.timezonefinder.dist
- python313Packages.vector
- python313Packages.vector.dist
- python313Packages.ydata-profiling
- python313Packages.ydata-profiling.dist

  :white_check_mark: 318 packages built:

- alpaca
- backgroundremover
- backgroundremover.dist
- beets (beetsPackages.beets, beetsPackages.beets-stable, python313Packages.beets)
- beets.dist (beetsPackages.beets-stable.dist, beetsPackages.beets.dist, python313Packages.beets.dist)
- beets.doc (beetsPackages.beets-stable.doc, beetsPackages.beets.doc, python313Packages.beets.doc)
- beets.man (beetsPackages.beets-stable.man, beetsPackages.beets.man, python313Packages.beets.man)
- calibre
- dbx
- dbx.dist
- dolfinx
- exo
- exo.dist
- home-assistant-component-tests.tami4
- lacus
- lacus.dist
- mlflow-server
- mlflow-server.dist
- molbar (python313Packages.molbar)
- molbar.dist (python313Packages.molbar.dist)
- newelle
- openai-whisper (python313Packages.openai-whisper)
- openai-whisper.dist (python313Packages.openai-whisper.dist)
- pianotrans
- pianotrans.dist
- piper-tts
- piper-tts.dist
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
- python312Packages.dm-sonnet
- python312Packages.dm-sonnet.dist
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
- python312Packages.kserve
- python312Packages.kserve.dist
- python312Packages.lacuscore
- python312Packages.lacuscore.dist
- python312Packages.librosa
- python312Packages.librosa.dist
- python312Packages.llvmlite
- python312Packages.llvmlite.dist
- python312Packages.loompy
- python312Packages.loompy.dist
- python312Packages.markitdown
- python312Packages.markitdown.dist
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
- python312Packages.pyannote-audio
- python312Packages.pyannote-audio.dist
- python312Packages.pygmo
- python312Packages.pymatgen
- python312Packages.pymatgen.dist
- python312Packages.pymatting
- python312Packages.pymatting.dist
- python312Packages.pynndescent
- python312Packages.pynndescent.dist
- python312Packages.pypasser
- python312Packages.pypasser.dist
- python312Packages.pyscf
- python312Packages.pyscf.dist
- python312Packages.rembg
- python312Packages.rembg.dist
- python312Packages.resampy
- python312Packages.resampy.dist
- python312Packages.sagemaker-mlflow
- python312Packages.sagemaker-mlflow.dist
- python312Packages.scikit-tda
- python312Packages.scikit-tda.dist
- python312Packages.shap
- python312Packages.shap.dist
- python312Packages.shimmy
- python312Packages.shimmy.dist
- python312Packages.simple-dftd3
- python312Packages.simple-dftd3.dist
- python312Packages.skrl
- python312Packages.skrl.dist
- python312Packages.sparse
- python312Packages.sparse.dist
- python312Packages.speechrecognition
- python312Packages.speechrecognition.dist
- python312Packages.stable-baselines3
- python312Packages.stable-baselines3.dist
- python312Packages.stumpy
- python312Packages.stumpy.dist
- python312Packages.stytra
- python312Packages.stytra.dist
- python312Packages.sumo
- python312Packages.sumo.dist
- python312Packages.tami4edgeapi
- python312Packages.tami4edgeapi.dist
- python312Packages.tensorflow-datasets
- python312Packages.tensorflow-datasets.dist
- python312Packages.tianshou
- python312Packages.tianshou.dist
- python312Packages.tinygrad
- python312Packages.tinygrad.dist
- python312Packages.torch-audiomentations
- python312Packages.torch-audiomentations.dist
- python312Packages.torchcrepe
- python312Packages.torchcrepe.dist
- python312Packages.torchlibrosa
- python312Packages.torchlibrosa.dist
- python312Packages.torchrl
- python312Packages.torchrl.dist
- python312Packages.trackpy
- python312Packages.trackpy.dist
- python312Packages.tsfresh
- python312Packages.tsfresh.dist
- python312Packages.umap-learn
- python312Packages.umap-learn.dist
- python312Packages.uproot
- python312Packages.uproot.dist
- vllm (python312Packages.vllm)
- vllm.dist (python312Packages.vllm.dist)
- python312Packages.whisperx
- python312Packages.whisperx.dist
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
- python313Packages.dask-glm
- python313Packages.dask-glm.dist
- python313Packages.dask-ml
- python313Packages.dask-ml.dist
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
- python313Packages.lacuscore
- python313Packages.lacuscore.dist
- python313Packages.librosa
- python313Packages.librosa.dist
- python313Packages.llvmlite
- python313Packages.llvmlite.dist
- python313Packages.loompy
- python313Packages.loompy.dist
- python313Packages.markitdown
- python313Packages.markitdown.dist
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
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- python313Packages.pygmo
- python313Packages.pymatting
- python313Packages.pymatting.dist
- python313Packages.pynndescent
- python313Packages.pynndescent.dist
- python313Packages.pypasser
- python313Packages.pypasser.dist
- python313Packages.pyscf
- python313Packages.pyscf.dist
- python313Packages.rembg
- python313Packages.rembg.dist
- python313Packages.resampy
- python313Packages.resampy.dist
- python313Packages.sagemaker-mlflow
- python313Packages.sagemaker-mlflow.dist
- python313Packages.scikit-tda
- python313Packages.scikit-tda.dist
- python313Packages.shap
- python313Packages.shap.dist
- python313Packages.simple-dftd3
- python313Packages.simple-dftd3.dist
- python313Packages.sparse
- python313Packages.sparse.dist
- python313Packages.speechrecognition
- python313Packages.speechrecognition.dist
- python313Packages.stumpy
- python313Packages.stumpy.dist
- python313Packages.stytra
- python313Packages.stytra.dist
- python313Packages.tami4edgeapi
- python313Packages.tami4edgeapi.dist
- python313Packages.tinygrad
- python313Packages.tinygrad.dist
- python313Packages.torch-audiomentations
- python313Packages.torch-audiomentations.dist
- python313Packages.torchcrepe
- python313Packages.torchcrepe.dist
- python313Packages.torchlibrosa
- python313Packages.torchlibrosa.dist
- python313Packages.trackpy
- python313Packages.trackpy.dist
- python313Packages.tsfresh
- python313Packages.tsfresh.dist
- python313Packages.umap-learn
- python313Packages.umap-learn.dist
- python313Packages.uproot
- python313Packages.uproot.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- python313Packages.xarray-einstats
- python313Packages.xarray-einstats.dist
- rembg
- rembg.dist
- supergee
- unbook
- whisper-ctranslate2
- whisper-ctranslate2.dist

---

Error logs: `x86_64-linux`

beets-unstable
<pre>play                                                            play
playlist                                                        playlist
plexupdate                                                      plexupdate
random                                                          random
replace                                                       &lt;
replaygain                                                      replaygain
rewrite                                                         rewrite
scrub                                                           scrub
smartplaylist                                                   smartplaylist
sonosupdate                                                     sonosupdate
spotify                                                         spotify
subsonicplaylist                                                subsonicplaylist
subsonicupdate                                                  subsonicupdate
substitute                                                      substitute
the                                                             the
thumbnails                                                      thumbnails
types                                                           types
unimported                                                      unimported
web                                                             web
zero                                                            zero</pre>

python312Packages.dask-awkward
<pre>setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/tests/test_utils.py&quot;
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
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
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for dask_awkward-2025.5.0-py3-none-any.whl
  - dask&lt;2025.4.0,&gt;=2023.04.0 not satisfied by version 2025.7.0</pre>

python312Packages.scanpy
<pre>
tests/test_neighbors_key_added.py::test_neighbors_key_added
  /nix/store/8j2d6hyvlc0iivjfhxagrl0w32mhsinf-python3.12-scanpy-1.11.4/lib/python3.12/site-packages/scanpy/neighbors/__init__.py:586: UserWarning: You’re trying to run this on 765 dimensions of `.X`, if you really want this, set `use_rep=&#x27;X&#x27;`.
           Falling back to preprocessing with `sc.pp.pca` and default params.
    X = _choose_representation(self._adata, use_rep=use_rep, n_pcs=n_pcs)

tests/test_deprecations.py::test_deprecate_multicore_tsne
  /nix/store/l8b8w8iwca1bva7achm2mfcxxkf48hgz-python3.12-legacy-api-wrap-1.4.1/lib/python3.12/site-packages/legacy_api_wrap/__init__.py:82: UserWarning: Could not import &#x27;MulticoreTSNE&#x27;. Falling back to scikit-learn.
    return fn(*args_all, **kw)

tests/test_deprecations.py::test_deprecate_multicore_tsne
  /nix/store/l8b8w8iwca1bva7achm2mfcxxkf48hgz-python3.12-legacy-api-wrap-1.4.1/lib/python3.12/site-packages/legacy_api_wrap/__init__.py:82: FutureWarning: Argument `use_fast_tsne` is deprecated, and support for MulticoreTSNE will be dropped in a future version of scanpy.
    return fn(*args_all, **kw)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_neighbors.py::test_connectivities_euclidean[umap] - AssertionError:
= 1 failed, 863 passed, 344 skipped, 19 xfailed, 218 warnings in 170.49s (0:02:50) =
mkdir -p failed for path /homeless-shelter/.config/matplotlib: [Errno 13] Permission denied: &#x27;/homeless-shelter&#x27;
Matplotlib created a temporary cache directory at /build/matplotlib-xfu0hk7u because there was an issue with the default path (/homeless-shelter/.config/matplotlib); it is highly recommended to set the MPLCONFIGDIR environment variable to a writable directory, in particular to speed up the import of Matplotlib and to better support multiprocessing.</pre>

python313Packages.scanpy
<pre>  A typical example is when you are setting values in a column of a DataFrame, like:

  df[&quot;col&quot;][row_indexer] = value

  Use `df.loc[row_indexer, &quot;col&quot;] = values` instead, to perform the assignment in a single step and ensure this keeps updating the original `df`.

  See the caveats in the documentation: https://pandas.pydata.org/pandas-docs/stable/user_guide/indexing.html#returning-a-view-versus-a-copy

    pbmc.obs[&quot;louvain&quot;][0] = &quot;11&quot;

tests/test_rank_genes_groups.py::test_singlets
  /build/source/tests/test_rank_genes_groups.py:202: FutureWarning: Series.__setitem__ treating keys as positions is deprecated. In a future version, integer keys will always be treated as labels (consistent with DataFrame behavior). To set a value by position, use `ser.iloc[pos] = value`
    pbmc.obs[&quot;louvain&quot;][0] = &quot;11&quot;

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_neighbors.py::test_connectivities_euclidean[umap] - AssertionError:
= 1 failed, 863 passed, 344 skipped, 19 xfailed, 226 warnings in 273.93s (0:04:33) =
mkdir -p failed for path /homeless-shelter/.config/matplotlib: [Errno 13] Permission denied: &#x27;/homeless-shelter&#x27;
Matplotlib created a temporary cache directory at /build/matplotlib-b8dbuqwd because there was an issue with the default path (/homeless-shelter/.config/matplotlib); it is highly recommended to set the MPLCONFIGDIR environment variable to a writable directory, in particular to speed up the import of Matplotlib and to better support multiprocessing.</pre>
