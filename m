From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jupyter-server: disable failing test on aarch64-linux
Date: Sun, 30 Aug 2026 12:22:12 +0000
Message-ID: <557936.c5468655438@nixpkgs.nixlore.dev>
In-Reply-To: <557936@nixpkgs.nixlore.dev>
References: <557936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557936#issuecomment-5468655438
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 557936`
Commit: `2ccb1362f2abc7bad063df3b6ec27243c140d44e`

---
### `aarch64-linux`

  :x: 8 packages failed to build:

- music-assistant
- python313Packages.distrax
- python313Packages.otter-grader
- python313Packages.rlax
- python313Packages.vega
- python314Packages.jupyter-themes
- python314Packages.otter-grader
- python314Packages.vega

  :white_check_mark: 291 packages built:

- adscan
- aider-chat-full
- aider-chat-with-browser
- alpaca
- comfyui
- convertx
- crewai
- frigate
- ihaskell
- jupyter
- jupyter-all
- kaggle
- markitdown
- markitdown-mcp
- mlflow-server
- nbqa
- open-webui
- pocket-tts
- python313Packages.ale-py
- python313Packages.ansible-kernel
- python313Packages.arviz
- python313Packages.arviz-plots
- python313Packages.augmax
- python313Packages.ax-platform
- python313Packages.bambi
- python313Packages.batchspawner
- python313Packages.bayesian-optimization
- python313Packages.beat-this
- python313Packages.botorch
- python313Packages.bqplot
- python313Packages.bqscales
- python313Packages.brax
- python313Packages.cleanlab
- python313Packages.cometx
- python313Packages.compressai
- python313Packages.corner
- python313Packages.crewai
- python313Packages.deepface
- python313Packages.deepspeed
- python313Packages.dm-control
- python313Packages.dockerspawner
- python313Packages.edward
- python313Packages.einops
- python313Packages.emmiai-noether
- python313Packages.encodec
- python313Packages.etils
- python313Packages.euporie
- python313Packages.evosax
- python313Packages.experiment-utilities
- python313Packages.extra-streamlit-components
- python313Packages.flash-attn-4
- python313Packages.flash-linear-attention
- python313Packages.flax
- python313Packages.flowjax
- python313Packages.guidance
- python313Packages.guidance-stitch
- python313Packages.gymnasium
- python313Packages.hyper-connections
- python313Packages.ipycanvas
- python313Packages.ipydatagrid
- python313Packages.ipylab
- python313Packages.ipympl
- python313Packages.ipytablewidgets
- python313Packages.jupysql
- python313Packages.jupysql-plugin
- python313Packages.jupyter
- python313Packages.jupyter-book
- python313Packages.jupyter-collaboration
- python313Packages.jupyter-contrib-core
- python313Packages.jupyter-lsp
- python313Packages.jupyter-nbextensions-configurator
- python313Packages.jupyter-server
- python313Packages.jupyter-server-fileid
- python313Packages.jupyter-server-mathjax
- python313Packages.jupyter-server-ydoc
- python313Packages.jupyterhub
- python313Packages.jupyterhub-ldapauthenticator
- python313Packages.jupyterhub-systemdspawner
- python313Packages.jupyterhub-tmpauthenticator
- python313Packages.jupyterlab
- python313Packages.jupyterlab-execute-time
- python313Packages.jupyterlab-git
- python313Packages.jupyterlab-git-core
- python313Packages.jupyterlab-lsp
- python313Packages.jupyterlab-server
- python313Packages.jupyterlab-vim
- python313Packages.jupyterlite-sphinx
- python313Packages.jupytext
- python313Packages.k-diffusion
- python313Packages.kaggle
- python313Packages.keras
- python313Packages.layoutparser
- python313Packages.lerobot
- python313Packages.llm-sentence-transformers
- python313Packages.local-attention
- python313Packages.markitdown
- python313Packages.minari
- python313Packages.mkdocs-jupyter
- python313Packages.mlcroissant
- python313Packages.mlflow
- python313Packages.mmcv
- python313Packages.mmengine
- python313Packages.mpltoolbox
- python313Packages.mtcnn
- python313Packages.mujoco
- python313Packages.mujoco-mjx
- python313Packages.nbclassic
- python313Packages.nbdime
- python313Packages.nglview
- python313Packages.nikola
- python313Packages.nix-kernel
- python313Packages.notebook
- python313Packages.notebook-shim
- python313Packages.notedown
- python313Packages.numpyro
- python313Packages.nutpie
- python313Packages.oauthenticator
- python313Packages.optuna-dashboard
- python313Packages.orbax-checkpoint
- python313Packages.orbax-export
- python313Packages.pdfplumber
- python313Packages.pettingzoo
- python313Packages.plopp
- python313Packages.pocket-tts
- python313Packages.pyannote-audio
- python313Packages.pydeck
- python313Packages.pymc
- python313Packages.pymoo
- python313Packages.pytest-notebook
- python313Packages.pythreejs
- python313Packages.qgrid
- python313Packages.quack-kernels
- python313Packages.retina-face
- python313Packages.rotary-embedding-torch
- python313Packages.sagemaker-mlflow
- python313Packages.scippneutron
- python313Packages.shimmy
- python313Packages.skops
- python313Packages.skrl
- python313Packages.spandrel
- python313Packages.sphinx-gallery
- python313Packages.spsdk
- python313Packages.st-pages
- python313Packages.stable-baselines3
- python313Packages.streamlit
- python313Packages.streamlit-avatar
- python313Packages.streamlit-card
- python313Packages.streamlit-echarts
- python313Packages.streamlit-folium
- python313Packages.streamlit-kpi-card
- python313Packages.streamlit-notify
- python313Packages.syne-tune
- python313Packages.tensorflow-probability
- python313Packages.tianshou
- python313Packages.torch-einops-utils
- python313Packages.torchtitan
- python313Packages.txtai
- python313Packages.vegafusion
- python313Packages.vmas
- python313Packages.waymax
- python313Packages.whisperx
- python313Packages.x-transformers
- python313Packages.xarray-einstats
- python313Packages.xformers
- python314Packages.ansible-kernel
- python314Packages.arviz
- python314Packages.arviz-plots
- python314Packages.augmax
- python314Packages.batchspawner
- python314Packages.bayesian-optimization
- python314Packages.beat-this
- python314Packages.bqplot
- python314Packages.bqscales
- python314Packages.cometx
- python314Packages.compressai
- python314Packages.corner
- python314Packages.crewai
- python314Packages.deepspeed
- python314Packages.dm-control
- python314Packages.dockerspawner
- python314Packages.einops
- python314Packages.emmiai-noether
- python314Packages.encodec
- python314Packages.etils
- python314Packages.experiment-utilities
- python314Packages.extra-streamlit-components
- python314Packages.flash-attn-4
- python314Packages.flash-linear-attention
- python314Packages.guidance
- python314Packages.guidance-stitch
- python314Packages.hyper-connections
- python314Packages.ipycanvas
- python314Packages.ipydatagrid
- python314Packages.ipylab
- python314Packages.ipympl
- python314Packages.ipytablewidgets
- python314Packages.jupysql
- python314Packages.jupysql-plugin
- python314Packages.jupyter
- python314Packages.jupyter-book
- python314Packages.jupyter-collaboration
- python314Packages.jupyter-contrib-core
- python314Packages.jupyter-lsp
- python314Packages.jupyter-nbextensions-configurator
- python314Packages.jupyter-server
- python314Packages.jupyter-server-fileid
- python314Packages.jupyter-server-mathjax
- python314Packages.jupyter-server-ydoc
- python314Packages.jupyterhub
- python314Packages.jupyterhub-ldapauthenticator
- python314Packages.jupyterhub-systemdspawner
- python314Packages.jupyterhub-tmpauthenticator
- python314Packages.jupyterlab
- python314Packages.jupyterlab-execute-time
- python314Packages.jupyterlab-git
- python314Packages.jupyterlab-git-core
- python314Packages.jupyterlab-lsp
- python314Packages.jupyterlab-server
- python314Packages.jupyterlab-vim
- python314Packages.jupyterlite-sphinx
- python314Packages.jupytext
- python314Packages.k-diffusion
- python314Packages.kaggle
- python314Packages.layoutparser
- python314Packages.llm-sentence-transformers
- python314Packages.local-attention
- python314Packages.markitdown
- python314Packages.mkdocs-jupyter
- python314Packages.mlcroissant
- python314Packages.mlflow
- python314Packages.mmcv
- python314Packages.mmengine
- python314Packages.mpltoolbox
- python314Packages.mujoco
- python314Packages.mujoco-mjx
- python314Packages.nbclassic
- python314Packages.nbdime
- python314Packages.nglview
- python314Packages.nikola
- python314Packages.nix-kernel
- python314Packages.notebook
- python314Packages.notebook-shim
- python314Packages.notedown
- python314Packages.oauthenticator
- python314Packages.orbax-checkpoint
- python314Packages.pdfplumber
- python314Packages.plopp
- python314Packages.pocket-tts
- python314Packages.pyannote-audio
- python314Packages.pydeck
- python314Packages.pymc
- python314Packages.pymoo
- python314Packages.pytest-notebook
- python314Packages.pythreejs
- python314Packages.qgrid
- python314Packages.quack-kernels
- python314Packages.rotary-embedding-torch
- python314Packages.sagemaker-mlflow
- python314Packages.scippneutron
- python314Packages.skops
- python314Packages.spandrel
- python314Packages.sphinx-gallery
- python314Packages.spsdk
- python314Packages.st-pages
- python314Packages.streamlit
- python314Packages.streamlit-avatar
- python314Packages.streamlit-card
- python314Packages.streamlit-echarts
- python314Packages.streamlit-folium
- python314Packages.streamlit-kpi-card
- python314Packages.streamlit-notify
- python314Packages.torch-einops-utils
- python314Packages.torchtitan
- python314Packages.txtai
- python314Packages.vegafusion
- python314Packages.whisperx
- python314Packages.x-transformers
- python314Packages.xarray-einstats
- python314Packages.xformers
- quarto
- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper
- sage
- sageWithDoc
- sphinx-gallery
- streamlit
- tocpdf
- whisper-ctranslate2
- whisperx

---

Error logs: `aarch64-linux`

music-assistant
<pre>  2. FX graph mode quantization (torch.ao.quantization.quantize_fx.prepare_fx,torch.ao.quantization.quantize_fx.convert_fx, please migrate to use torchao pt2e quantization API instead (prepare_pt2e, convert_pt2e)
  3. pt2e quantization has been migrated to torchao (https://github.com/pytorch/ao/tree/main/torchao/quantization/pt2e)
  see https://github.com/pytorch/ao/issues/2259 for more details
    beat_this_model.model = torch.ao.quantization.quantize_dynamic(  # type: ignore[no-untyped-call]

tests/providers/smart_fades/test_provider.py::test_digital_silence_yields_finite_spectral_centroid
  /nix/store/jyxgiwzfgplpanq5v7cdamwgki9dilfc-python3.14-torch-2.12.0/lib/python3.14/site-packages/torch/ao/quantization/quantize.py:570: DeprecationWarning: torch.ao.quantization is deprecated and will be removed in 2.10.
  For migrations of users:
  1. Eager mode quantization (torch.ao.quantization.quantize, torch.ao.quantization.quantize_dynamic), please migrate to use torchao eager mode quantize_ API instead
  2. FX graph mode quantization (torch.ao.quantization.quantize_fx.prepare_fx,torch.ao.quantization.quantize_fx.convert_fx, please migrate to use torchao pt2e quantization API instead (prepare_pt2e, convert_pt2e)
  3. pt2e quantization has been migrated to torchao (https://github.com/pytorch/ao/tree/main/torchao/quantization/pt2e)
  see https://github.com/pytorch/ao/issues/2259 for more details
    convert(model, mapping, inplace=True)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
47 snapshots passed.
=========================== short test summary info ============================
ERROR tests/providers/smart_fades/test_provider.py::test_digital_silence_yields_finite_spectral_centroid - RuntimeError: failed to initialize QNNPACK
= 3271 passed, 7 skipped, 6 deselected, 3 warnings, 1 error in 238.62s (0:03:58) =</pre>

python313Packages.distrax
<pre>
distrax/_src/utils/conversion_test.py::AsFloatArrayTest::test_on_invalid_array5
  /build/source/distrax/_src/utils/conversion_test.py:175: UserWarning: Explicitly requested dtype complex128 requested in zeros is not available, and will be truncated to dtype complex64. To enable more dtypes, set the jax_enable_x64 configuration option or the JAX_ENABLE_X64 shell environment variable. See https://github.com/jax-ml/jax#current-gotchas for more.
    x = jnp.zeros([], dtype)

distrax/_src/distributions/von_mises_test.py::VonMisesTest::test_von_mises_log_survival
  /build/source/distrax/_src/distributions/von_mises_test.py:329: RuntimeWarning: divide by zero encountered in log
    np.testing.assert_allclose(np.log(surv), logsurv, atol=1e-4, rtol=1e-4)

distrax/_src/distributions/von_mises_test.py::VonMisesTest::test_von_mises_log_cdf
  /build/source/distrax/_src/distributions/von_mises_test.py:320: RuntimeWarning: divide by zero encountered in log
    np.testing.assert_allclose(np.log(cdf), logcdf, atol=1e-4, rtol=1e-4)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED distrax/_src/distributions/categorical_test.py::CategoricalTest::test_method_with_input_unnormalized_probs__with_device - AssertionError:
FAILED distrax/_src/distributions/categorical_test.py::CategoricalTest::test_method_with_input_unnormalized_probs__with_jit - AssertionError:
FAILED distrax/_src/distributions/categorical_test.py::CategoricalTest::test_method_with_input_unnormalized_probs__without_device - AssertionError:
FAILED distrax/_src/distributions/categorical_test.py::CategoricalTest::test_method_with_input_unnormalized_probs__without_jit - AssertionError:
=== 4 failed, 7957 passed, 1407 skipped, 3564 warnings in 568.91s (0:09:28) ====</pre>

python313Packages.otter-grader
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built otter_grader-6.1.6-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/otter_grader-6.1.6...OK
Repacking wheel as ./otter_grader-6.1.6-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for otter_grader-6.1.6-py3-none-any.whl
  - wrapt&lt;2.0.0,&gt;=1.16.0 not satisfied by version 2.2.2</pre>

python313Packages.vega
<pre>                           &#x27;o&#x27;: pd.Series([np.array(i) for i in range(5)])})

vega/tests/test_utils.py:33:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
/nix/store/c7ai9gs9lig5hv4mh64m24vxij9ydk4m-python3.13-pandas-3.0.4/lib/python3.13/site-packages/pandas/core/indexes/datetimes.py:1442: in date_range
    freq = to_offset(freq)
           ^^^^^^^^^^^^^^^
pandas/_libs/tslibs/offsets.pyx:6254: in pandas._libs.tslibs.offsets.to_offset
    ???
pandas/_libs/tslibs/offsets.pyx:6377: in pandas._libs.tslibs.offsets.to_offset
    ???
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

&gt;   ???
E   ValueError: Invalid frequency: H. Failed to parse with error message: ValueError(&quot;Invalid frequency: H. Failed to parse with error message: KeyError(&#x27;H&#x27;). Did you mean h?&quot;) Did you mean h?

pandas/_libs/tslibs/offsets.pyx:6162: ValueError
=========================== short test summary info ============================
FAILED vega/tests/test_utils.py::test_sanitize_dataframe - ValueError: Invalid frequency: H. Failed to parse with error message: Value...
========================= 1 failed, 4 passed in 0.89s ==========================</pre>

python314Packages.jupyter-themes
<pre>Traceback (most recent call last):
  File &quot;/nix/store/lfh101cfjj8p8npcari9hk0lbqi33yvh-python3-3.14.7/lib/python3.14/importlib/metadata/__init__.py&quot;, line 407, in from_name
    return next(iter(cls.discover(name=name)))
StopIteration

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    from importlib.metadata import version; import sys; print(version(sys.argv[1]))
                                                              ~~~~~~~^^^^^^^^^^^^^
  File &quot;/nix/store/lfh101cfjj8p8npcari9hk0lbqi33yvh-python3-3.14.7/lib/python3.14/importlib/metadata/__init__.py&quot;, line 987, in version
    return distribution(distribution_name).version
           ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/lfh101cfjj8p8npcari9hk0lbqi33yvh-python3-3.14.7/lib/python3.14/importlib/metadata/__init__.py&quot;, line 960, in distribution
    return Distribution.from_name(distribution_name)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/lfh101cfjj8p8npcari9hk0lbqi33yvh-python3-3.14.7/lib/python3.14/importlib/metadata/__init__.py&quot;, line 409, in from_name
    raise PackageNotFoundError(name)
importlib.metadata.PackageNotFoundError: No package metadata was found for jupyter-themes</pre>

python314Packages.vega
<pre>pandas/_libs/tslibs/offsets.pyx:6377: in pandas._libs.tslibs.offsets.to_offset
    ???
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

&gt;   ???
E   ValueError: Invalid frequency: H. Failed to parse with error message: ValueError(&quot;Invalid frequency: H. Failed to parse with error message: KeyError(&#x27;H&#x27;). Did you mean h?&quot;) Did you mean h?

pandas/_libs/tslibs/offsets.pyx:6162: ValueError
=============================== warnings summary ===============================
vega/tests/test_outputs.py::test_vegalite_output
vega/tests/test_outputs.py::test_vegalite_output
vega/tests/test_outputs.py::test_vegalite_output
vega/tests/test_outputs.py::test_vega_output
  /build/vega-4.1.0/vega/utils.py:15: DeprecationWarning: codecs.open() is deprecated. Use open() instead.
    with codecs.open(abs_path(path), encoding=&#x27;utf-8&#x27;) as f:

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED vega/tests/test_utils.py::test_sanitize_dataframe - ValueError: Invalid frequency: H. Failed to parse with error message: Value...
=================== 1 failed, 4 passed, 4 warnings in 1.10s ====================</pre>
