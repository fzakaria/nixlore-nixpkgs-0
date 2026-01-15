From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python314Packages.numba: unmark disabled
Date: Thu, 15 Jan 2026 17:42:25 +0000
Message-ID: <480276.c3756097410@nixpkgs.nixlore.dev>
In-Reply-To: <480276@nixpkgs.nixlore.dev>
References: <480276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480276#issuecomment-3756097410
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 480276`
Commit: `8e7ccadf318acda6cf989a94e68b0160f314a6a4`

---
### `x86_64-linux`

  :x: 22 packages failed to build:

- python314Packages.beetcamp
- python314Packages.beetcamp.dist
- python314Packages.beets (python314Packages.beets-minimal)
- python314Packages.beets-alternatives
- python314Packages.beets-alternatives.dist
- python314Packages.beets-audible
- python314Packages.beets-audible.dist
- python314Packages.beets.dist (python314Packages.beets-minimal.dist)
- python314Packages.beets.doc (python314Packages.beets-minimal.doc)
- python314Packages.beets.man (python314Packages.beets-minimal.man)
- python314Packages.cnvkit
- python314Packages.cnvkit.dist
- python314Packages.executorch
- python314Packages.executorch.dist
- python314Packages.plopp
- python314Packages.plopp.dist
- python314Packages.simple-dftd3
- python314Packages.simple-dftd3.dist
- python314Packages.torchtune
- python314Packages.torchtune.dist
- python314Packages.ydata-profiling
- python314Packages.ydata-profiling.dist

  :white_check_mark: 121 packages built:

- python314Packages.anndata
- python314Packages.anndata.dist
- python314Packages.apricot-select
- python314Packages.apricot-select.dist
- python314Packages.array-api-compat
- python314Packages.array-api-compat.dist
- python314Packages.awkward
- python314Packages.awkward-pandas
- python314Packages.awkward-pandas.dist
- python314Packages.awkward.dist
- python314Packages.correctionlib
- python314Packages.correctionlib.dist
- python314Packages.cppe
- python314Packages.cppe.dist
- python314Packages.dask-glm
- python314Packages.dask-glm.dist
- python314Packages.dask-ml
- python314Packages.dask-ml.dist
- python314Packages.datashader
- python314Packages.datashader.dist
- python314Packages.dscribe
- python314Packages.dscribe.dist
- python314Packages.fast-array-utils
- python314Packages.fast-array-utils.dist
- python314Packages.fenics-dolfinx
- python314Packages.fenics-dolfinx.dist
- python314Packages.fenics-ffcx
- python314Packages.fenics-ffcx.dist
- python314Packages.galois
- python314Packages.galois.dist
- python314Packages.gumath
- python314Packages.gumath.dist
- python314Packages.lacuscore
- python314Packages.lacuscore.dist
- python314Packages.librosa
- python314Packages.librosa.dist
- python314Packages.llvmlite
- python314Packages.llvmlite.dist
- python314Packages.loompy
- python314Packages.loompy.dist
- python314Packages.markitdown
- python314Packages.markitdown.dist
- python314Packages.mlflow
- python314Packages.mlflow.dist
- python314Packages.molbar
- python314Packages.molbar.dist
- python314Packages.mplhep
- python314Packages.mplhep.dist
- python314Packages.numba
- python314Packages.numba-scipy
- python314Packages.numba-scipy.dist
- python314Packages.numba.dist
- python314Packages.numbaWithCuda
- python314Packages.numbaWithCuda.dist
- python314Packages.numbagg
- python314Packages.numbagg.dist
- python314Packages.numpy-groupies
- python314Packages.numpy-groupies.dist
- python314Packages.openai-whisper
- python314Packages.openai-whisper.dist
- python314Packages.piano-transcription-inference
- python314Packages.piano-transcription-inference.dist
- python314Packages.pomegranate
- python314Packages.pomegranate.dist
- python314Packages.pygmo
- python314Packages.pymatting
- python314Packages.pymatting.dist
- python314Packages.pynndescent
- python314Packages.pynndescent.dist
- python314Packages.pypasser
- python314Packages.pypasser.dist
- python314Packages.pyscf
- python314Packages.pyscf.dist
- python314Packages.rembg
- python314Packages.rembg.dist
- python314Packages.resampy
- python314Packages.resampy.dist
- python314Packages.sagemaker-mlflow
- python314Packages.sagemaker-mlflow.dist
- python314Packages.scanpy
- python314Packages.scanpy.dist
- python314Packages.scikit-bio
- python314Packages.scikit-bio.dist
- python314Packages.scikit-tda
- python314Packages.scikit-tda.dist
- python314Packages.scipp
- python314Packages.scipp.dist
- python314Packages.shap
- python314Packages.shap.dist
- python314Packages.sparse
- python314Packages.sparse.dist
- python314Packages.speechrecognition
- python314Packages.speechrecognition.dist
- python314Packages.stumpy
- python314Packages.stumpy.dist
- python314Packages.stytra
- python314Packages.stytra.dist
- python314Packages.tami4edgeapi
- python314Packages.tami4edgeapi.dist
- python314Packages.timezonefinder
- python314Packages.timezonefinder.dist
- python314Packages.tinygrad
- python314Packages.tinygrad.dist
- python314Packages.torch-audiomentations
- python314Packages.torch-audiomentations.dist
- python314Packages.torchcrepe
- python314Packages.torchcrepe.dist
- python314Packages.torchlibrosa
- python314Packages.torchlibrosa.dist
- python314Packages.trackpy
- python314Packages.trackpy.dist
- python314Packages.tsfresh
- python314Packages.tsfresh.dist
- python314Packages.umap-learn
- python314Packages.umap-learn.dist
- python314Packages.uproot
- python314Packages.uproot.dist
- python314Packages.xarray-einstats
- python314Packages.xarray-einstats.dist
- python314Packages.xclim
- python314Packages.xclim.dist

---

Error logs: `x86_64-linux`

python314Packages.cnvkit
<pre>    warnings.warn(
E   PendingDeprecationWarning: FileType is deprecated. Simply open files after parsing arguments.
_______________________ ERROR collecting test/test_r.py ________________________
test/test_r.py:14: in &lt;module&gt;
    import cnvlib
cnvlib/__init__.py:6: in &lt;module&gt;
    from .commands import *
cnvlib/commands.py:479: in &lt;module&gt;
    type=argparse.FileType(&quot;w&quot;),
         ^^^^^^^^^^^^^^^^^^^^^^
/nix/store/pmb8clh66mryha2ijzz3dg969drrkgj7-python3-3.14.2/lib/python3.14/argparse.py:1356: in __init__
    warnings.warn(
E   PendingDeprecationWarning: FileType is deprecated. Simply open files after parsing arguments.
=========================== short test summary info ============================
ERROR test/test_cnvlib.py - PendingDeprecationWarning: FileType is deprecated. Simply open files after parsing arguments.
ERROR test/test_commands.py - PendingDeprecationWarning: FileType is deprecated. Simply open files after parsing arguments.
ERROR test/test_genome.py - PendingDeprecationWarning: FileType is deprecated. Simply open files after parsing arguments.
ERROR test/test_r.py - PendingDeprecationWarning: FileType is deprecated. Simply open files after parsing arguments.
!!!!!!!!!!!!!!!!!!! Interrupted: 4 errors during collection !!!!!!!!!!!!!!!!!!!!
============================== 4 errors in 4.51s ===============================</pre>

python314Packages.plopp
<pre>    self.__exit__(None, None, None)
    ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/pmb8clh66mryha2ijzz3dg969drrkgj7-python3-3.14.2/lib/python3.14/contextlib.py&quot;, line 619, in __exit__
    raise exc
  File &quot;/nix/store/pmb8clh66mryha2ijzz3dg969drrkgj7-python3-3.14.2/lib/python3.14/contextlib.py&quot;, line 604, in __exit__
    if cb(*exc_details):
       ~~^^^^^^^^^^^^^^
  File &quot;/nix/store/pmb8clh66mryha2ijzz3dg969drrkgj7-python3-3.14.2/lib/python3.14/contextlib.py&quot;, line 482, in _exit_wrapper
    callback(*args, **kwds)
    ~~~~~~~~^^^^^^^^^^^^^^^
  File &quot;/nix/store/87niicfndnfqsi1wvjkzzh05fg8y7jhb-python3.14-pytest-8.4.2/lib/python3.14/site-packages/_pytest/unraisableexception.py&quot;, line 95, in cleanup
    collect_unraisable(config)
    ~~~~~~~~~~~~~~~~~~^^^^^^^^
  File &quot;/nix/store/87niicfndnfqsi1wvjkzzh05fg8y7jhb-python3.14-pytest-8.4.2/lib/python3.14/site-packages/_pytest/unraisableexception.py&quot;, line 79, in collect_unraisable
    raise errors[0]
  File &quot;/nix/store/87niicfndnfqsi1wvjkzzh05fg8y7jhb-python3.14-pytest-8.4.2/lib/python3.14/site-packages/_pytest/unraisableexception.py&quot;, line 67, in collect_unraisable
    warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))
    ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
pytest.PytestUnraisableExceptionWarning: Exception ignored while finalizing coroutine &lt;coroutine object Timer._job at 0x7ffb1414fac0&gt;: None
</pre>

python314Packages.ydata-profiling
<pre>    inferred = ModelField.infer(
        name=var_name,
    ...&lt;3 lines&gt;...
        config=config,
    )
  File &quot;/nix/store/v0fq3sahvxzn25zg8clv3lcnxyq1d21s-python3.14-pydantic-2.12.4/lib/python3.14/site-packages/pydantic/v1/fields.py&quot;, line 504, in infer
    return cls(
        name=name,
    ...&lt;7 lines&gt;...
        field_info=field_info,
    )
  File &quot;/nix/store/v0fq3sahvxzn25zg8clv3lcnxyq1d21s-python3.14-pydantic-2.12.4/lib/python3.14/site-packages/pydantic/v1/fields.py&quot;, line 434, in __init__
    self.prepare()
    ~~~~~~~~~~~~^^
  File &quot;/nix/store/v0fq3sahvxzn25zg8clv3lcnxyq1d21s-python3.14-pydantic-2.12.4/lib/python3.14/site-packages/pydantic/v1/fields.py&quot;, line 544, in prepare
    self._set_default_and_type()
    ~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/v0fq3sahvxzn25zg8clv3lcnxyq1d21s-python3.14-pydantic-2.12.4/lib/python3.14/site-packages/pydantic/v1/fields.py&quot;, line 576, in _set_default_and_type
    raise errors_.ConfigError(f&#x27;unable to infer type for attribute &quot;{self.name}&quot;&#x27;)
pydantic.v1.errors.ConfigError: unable to infer type for attribute &quot;sortby&quot;</pre>
