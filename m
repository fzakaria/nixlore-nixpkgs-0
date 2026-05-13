From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jupyter-server: disable flaky test_execution_state
Date: Wed, 13 May 2026 18:46:31 +0000
Message-ID: <519856.c4444235537@nixpkgs.nixlore.dev>
In-Reply-To: <519856@nixpkgs.nixlore.dev>
References: <519856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519856#issuecomment-4444235537
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 519856`
Commit: `9c743a78ac84b25555d3699590998631636e8587`

---
### `aarch64-darwin`

  :x: 82 packages failed to build:

- aider-chat-with-browser
- aider-chat-with-browser.dist
- python313Packages.arviz-plots
- python313Packages.arviz-plots.dist
- python313Packages.ax-platform
- python313Packages.ax-platform.dist
- python313Packages.compressai
- python313Packages.compressai.dist
- python313Packages.experiment-utilities
- python313Packages.experiment-utilities.dist
- python313Packages.jupyterlab-execute-time
- python313Packages.jupyterlab-execute-time.dist
- python313Packages.k-diffusion
- python313Packages.k-diffusion.dist
- python313Packages.plopp
- python313Packages.plopp.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- python313Packages.pymoo
- python313Packages.pymoo.dist
- python313Packages.pytest-notebook
- python313Packages.pytest-notebook.dist
- python313Packages.spsdk
- python313Packages.spsdk.dist
- python313Packages.streamlit-folium
- python313Packages.streamlit-folium.dist
- python313Packages.torchtitan
- python313Packages.torchtitan.dist
- python313Packages.vegafusion
- python313Packages.vegafusion.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- python314Packages.arviz-plots
- python314Packages.arviz-plots.dist
- python314Packages.ax-platform
- python314Packages.ax-platform.dist
- python314Packages.batchspawner
- python314Packages.batchspawner.dist
- python314Packages.compressai
- python314Packages.compressai.dist
- python314Packages.dockerspawner
- python314Packages.dockerspawner.dist
- python314Packages.experiment-utilities
- python314Packages.experiment-utilities.dist
- python314Packages.jupyterhub
- python314Packages.jupyterhub-ldapauthenticator
- python314Packages.jupyterhub-ldapauthenticator.dist
- python314Packages.jupyterhub-systemdspawner
- python314Packages.jupyterhub-systemdspawner.dist
- python314Packages.jupyterhub-tmpauthenticator
- python314Packages.jupyterhub-tmpauthenticator.dist
- python314Packages.jupyterhub.dist
- python314Packages.jupyterlab-execute-time
- python314Packages.jupyterlab-execute-time.dist
- python314Packages.k-diffusion
- python314Packages.k-diffusion.dist
- python314Packages.oauthenticator
- python314Packages.oauthenticator.dist
- python314Packages.plopp
- python314Packages.plopp.dist
- python314Packages.pyannote-audio
- python314Packages.pyannote-audio.dist
- python314Packages.pymoo
- python314Packages.pymoo.dist
- python314Packages.pytest-notebook
- python314Packages.pytest-notebook.dist
- python314Packages.spsdk
- python314Packages.spsdk.dist
- python314Packages.streamlit-folium
- python314Packages.streamlit-folium.dist
- python314Packages.torchtitan
- python314Packages.torchtitan.dist
- python314Packages.vegafusion
- python314Packages.vegafusion.dist
- python314Packages.whisperx
- python314Packages.whisperx.dist
- sage
- sageWithDoc
- tts
- tts.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist

  :white_check_mark: 317 packages built:

- ihaskell
- jupyter
- jupyter-all
- mlflow-server
- mlflow-server.dist
- nbqa
- nbqa.dist
- pocket-tts (python313Packages.pocket-tts)
- pocket-tts.dist (python313Packages.pocket-tts.dist)
- python313Packages.ansible-kernel
- python313Packages.ansible-kernel.dist
- python313Packages.arviz
- python313Packages.arviz.dist
- python313Packages.augmax
- python313Packages.augmax.dist
- python313Packages.batchspawner
- python313Packages.batchspawner.dist
- python313Packages.bayesian-optimization
- python313Packages.bayesian-optimization.dist
- python313Packages.bqplot
- python313Packages.bqplot.dist
- python313Packages.bqscales
- python313Packages.bqscales.dist
- python313Packages.corner
- python313Packages.corner.dist
- python313Packages.dockerspawner
- python313Packages.dockerspawner.dist
- python313Packages.einops
- python313Packages.einops.dist
- python313Packages.encodec
- python313Packages.encodec.dist
- python313Packages.euporie
- python313Packages.euporie.dist
- python313Packages.extra-streamlit-components
- python313Packages.extra-streamlit-components.dist
- python313Packages.guidance
- python313Packages.guidance-stitch
- python313Packages.guidance-stitch.dist
- python313Packages.guidance.dist
- python313Packages.hyper-connections
- python313Packages.hyper-connections.dist
- python313Packages.ipycanvas
- python313Packages.ipycanvas.dist
- python313Packages.ipydatagrid
- python313Packages.ipydatagrid.dist
- python313Packages.ipylab
- python313Packages.ipylab.dist
- python313Packages.ipympl
- python313Packages.ipympl.dist
- python313Packages.ipytablewidgets
- python313Packages.ipytablewidgets.dist
- python313Packages.jupysql
- python313Packages.jupysql-plugin
- python313Packages.jupysql-plugin.dist
- python313Packages.jupysql.dist
- python313Packages.jupyter
- python313Packages.jupyter-book
- python313Packages.jupyter-book.dist
- python313Packages.jupyter-collaboration
- python313Packages.jupyter-collaboration.dist
- python313Packages.jupyter-contrib-core
- python313Packages.jupyter-contrib-core.dist
- python313Packages.jupyter-lsp
- python313Packages.jupyter-lsp.dist
- python313Packages.jupyter-nbextensions-configurator
- python313Packages.jupyter-nbextensions-configurator.dist
- python313Packages.jupyter-server
- python313Packages.jupyter-server-fileid
- python313Packages.jupyter-server-fileid.dist
- python313Packages.jupyter-server-mathjax
- python313Packages.jupyter-server-mathjax.dist
- python313Packages.jupyter-server-ydoc
- python313Packages.jupyter-server-ydoc.dist
- python313Packages.jupyter-server.dist
- python313Packages.jupyter-themes
- python313Packages.jupyter-themes.dist
- python313Packages.jupyter.dist
- python313Packages.jupyterhub
- python313Packages.jupyterhub-ldapauthenticator
- python313Packages.jupyterhub-ldapauthenticator.dist
- python313Packages.jupyterhub-systemdspawner
- python313Packages.jupyterhub-systemdspawner.dist
- python313Packages.jupyterhub-tmpauthenticator
- python313Packages.jupyterhub-tmpauthenticator.dist
- python313Packages.jupyterhub.dist
- python313Packages.jupyterlab
- python313Packages.jupyterlab-git
- python313Packages.jupyterlab-git.dist
- python313Packages.jupyterlab-lsp
- python313Packages.jupyterlab-lsp.dist
- python313Packages.jupyterlab-server
- python313Packages.jupyterlab-server.dist
- python313Packages.jupyterlab-vim
- python313Packages.jupyterlab-vim.dist
- python313Packages.jupyterlab.dist
- python313Packages.jupytext
- python313Packages.jupytext.dist
- python313Packages.layoutparser
- python313Packages.layoutparser.dist
- python313Packages.local-attention
- python313Packages.local-attention.dist
- python313Packages.mkdocs-jupyter
- python313Packages.mkdocs-jupyter.dist
- python313Packages.mlflow
- python313Packages.mlflow.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.mpltoolbox
- python313Packages.mpltoolbox.dist
- python313Packages.nbclassic
- python313Packages.nbclassic.dist
- python313Packages.nbdime
- python313Packages.nbdime.dist
- python313Packages.nglview
- python313Packages.nglview.dist
- python313Packages.nikola
- python313Packages.nikola.dist
- python313Packages.nix-kernel
- python313Packages.nix-kernel.dist
- python313Packages.notebook
- python313Packages.notebook-shim
- python313Packages.notebook-shim.dist
- python313Packages.notebook.dist
- python313Packages.notedown
- python313Packages.notedown.dist
- python313Packages.oauthenticator
- python313Packages.oauthenticator.dist
- python313Packages.pdfplumber
- python313Packages.pdfplumber.dist
- python313Packages.pydeck
- python313Packages.pydeck.dist
- python313Packages.pythreejs
- python313Packages.pythreejs.dist
- python313Packages.qgrid
- python313Packages.qgrid.dist
- python313Packages.rotary-embedding-torch
- python313Packages.rotary-embedding-torch.dist
- python313Packages.sagemaker-mlflow
- python313Packages.sagemaker-mlflow.dist
- python313Packages.skops
- python313Packages.skops.dist
- python313Packages.st-pages
- python313Packages.st-pages.dist
- streamlit (python313Packages.streamlit)
- python313Packages.streamlit-avatar
- python313Packages.streamlit-avatar.dist
- python313Packages.streamlit-card
- python313Packages.streamlit-card.dist
- python313Packages.streamlit-echarts
- python313Packages.streamlit-echarts.dist
- python313Packages.streamlit-kpi-card
- python313Packages.streamlit-kpi-card.dist
- python313Packages.streamlit-notify
- python313Packages.streamlit-notify.dist
- streamlit.dist (python313Packages.streamlit.dist)
- python313Packages.torch-einops-utils
- python313Packages.torch-einops-utils.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- python313Packages.vega
- python313Packages.vega.dist
- python313Packages.x-transformers
- python313Packages.x-transformers.dist
- python313Packages.xarray-einstats
- python313Packages.xarray-einstats.dist
- python314Packages.ansible-kernel
- python314Packages.ansible-kernel.dist
- python314Packages.arviz
- python314Packages.arviz.dist
- python314Packages.augmax
- python314Packages.augmax.dist
- python314Packages.bayesian-optimization
- python314Packages.bayesian-optimization.dist
- python314Packages.bqplot
- python314Packages.bqplot.dist
- python314Packages.bqscales
- python314Packages.bqscales.dist
- python314Packages.corner
- python314Packages.corner.dist
- python314Packages.einops
- python314Packages.einops.dist
- python314Packages.encodec
- python314Packages.encodec.dist
- python314Packages.extra-streamlit-components
- python314Packages.extra-streamlit-components.dist
- python314Packages.guidance
- python314Packages.guidance-stitch
- python314Packages.guidance-stitch.dist
- python314Packages.guidance.dist
- python314Packages.hyper-connections
- python314Packages.hyper-connections.dist
- python314Packages.ipycanvas
- python314Packages.ipycanvas.dist
- python314Packages.ipydatagrid
- python314Packages.ipydatagrid.dist
- python314Packages.ipylab
- python314Packages.ipylab.dist
- python314Packages.ipympl
- python314Packages.ipympl.dist
- python314Packages.ipytablewidgets
- python314Packages.ipytablewidgets.dist
- python314Packages.jupysql
- python314Packages.jupysql-plugin
- python314Packages.jupysql-plugin.dist
- python314Packages.jupysql.dist
- python314Packages.jupyter
- python314Packages.jupyter-book
- python314Packages.jupyter-book.dist
- python314Packages.jupyter-collaboration
- python314Packages.jupyter-collaboration.dist
- python314Packages.jupyter-contrib-core
- python314Packages.jupyter-contrib-core.dist
- python314Packages.jupyter-lsp
- python314Packages.jupyter-lsp.dist
- python314Packages.jupyter-nbextensions-configurator
- python314Packages.jupyter-nbextensions-configurator.dist
- python314Packages.jupyter-server
- python314Packages.jupyter-server-fileid
- python314Packages.jupyter-server-fileid.dist
- python314Packages.jupyter-server-mathjax
- python314Packages.jupyter-server-mathjax.dist
- python314Packages.jupyter-server-ydoc
- python314Packages.jupyter-server-ydoc.dist
- python314Packages.jupyter-server.dist
- python314Packages.jupyter.dist
- python314Packages.jupyterlab
- python314Packages.jupyterlab-git
- python314Packages.jupyterlab-git.dist
- python314Packages.jupyterlab-lsp
- python314Packages.jupyterlab-lsp.dist
- python314Packages.jupyterlab-server
- python314Packages.jupyterlab-server.dist
- python314Packages.jupyterlab-vim
- python314Packages.jupyterlab-vim.dist
- python314Packages.jupyterlab.dist
- python314Packages.jupytext
- python314Packages.jupytext.dist
- python314Packages.layoutparser
- python314Packages.layoutparser.dist
- python314Packages.local-attention
- python314Packages.local-attention.dist
- python314Packages.mkdocs-jupyter
- python314Packages.mkdocs-jupyter.dist
- python314Packages.mlflow
- python314Packages.mlflow.dist
- python314Packages.mmcv
- python314Packages.mmcv.dist
- python314Packages.mmengine
- python314Packages.mmengine.dist
- python314Packages.mpltoolbox
- python314Packages.mpltoolbox.dist
- python314Packages.nbclassic
- python314Packages.nbclassic.dist
- python314Packages.nbdime
- python314Packages.nbdime.dist
- python314Packages.nglview
- python314Packages.nglview.dist
- python314Packages.nikola
- python314Packages.nikola.dist
- python314Packages.nix-kernel
- python314Packages.nix-kernel.dist
- python314Packages.notebook
- python314Packages.notebook-shim
- python314Packages.notebook-shim.dist
- python314Packages.notebook.dist
- python314Packages.notedown
- python314Packages.notedown.dist
- python314Packages.pdfplumber
- python314Packages.pdfplumber.dist
- python314Packages.pocket-tts
- python314Packages.pocket-tts.dist
- python314Packages.pydeck
- python314Packages.pydeck.dist
- python314Packages.pythreejs
- python314Packages.pythreejs.dist
- python314Packages.qgrid
- python314Packages.qgrid.dist
- python314Packages.rotary-embedding-torch
- python314Packages.rotary-embedding-torch.dist
- python314Packages.sagemaker-mlflow
- python314Packages.sagemaker-mlflow.dist
- python314Packages.skops
- python314Packages.skops.dist
- python314Packages.st-pages
- python314Packages.st-pages.dist
- python314Packages.streamlit
- python314Packages.streamlit-avatar
- python314Packages.streamlit-avatar.dist
- python314Packages.streamlit-card
- python314Packages.streamlit-card.dist
- python314Packages.streamlit-echarts
- python314Packages.streamlit-echarts.dist
- python314Packages.streamlit-kpi-card
- python314Packages.streamlit-kpi-card.dist
- python314Packages.streamlit-notify
- python314Packages.streamlit-notify.dist
- python314Packages.streamlit.dist
- python314Packages.torch-einops-utils
- python314Packages.torch-einops-utils.dist
- python314Packages.unstructured-inference
- python314Packages.unstructured-inference.dist
- python314Packages.vega
- python314Packages.vega.dist
- python314Packages.x-transformers
- python314Packages.x-transformers.dist
- python314Packages.xarray-einstats
- python314Packages.xarray-einstats.dist
- quarto
- rstudio
- rstudioWrapper
- tocpdf
- tocpdf.dist
- unstructured-api

---

Error logs: `aarch64-darwin`

python313Packages.jupyterlab-execute-time
<pre>Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/5lb956nkxbb9x0ivg5vcwxw0hbkgc1jz-jupyterlab_execute_time-3.3.0.tar.gz
source root is jupyterlab_execute_time-3.3.0
setting SOURCE_DATE_EPOCH to timestamp 1580601600 of file &quot;jupyterlab_execute_time-3.3.0/yarn.lock&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
ERROR Failed to parse /nix/var/nix/b/2zca26lsi8zlc60jmxz94a7d5z/jupyterlab_execute_time-3.3.0/pyproject.toml: Invalid value (at line 4, column 5) </pre>

python313Packages.pytest-notebook
<pre>    )
    ^
pytest.PytestRemovedIn9Warning: The (path: py.path.local) argument is deprecated, please use (file_path: pathlib.Path)
see https://docs.pytest.org/en/latest/deprecations.html#py-path-local-arguments-for-hooks-replaced-with-pathlib-path
=========================== short test summary info ============================
FAILED tests/test_plugin_collector.py::test_collection - Failed: remains unmatched: &#x27;*&lt;JupyterNbCollector*test_nb.ipynb&gt;*&#x27;
FAILED tests/test_plugin_collector.py::test_setup_with_skip_meta - Failed: remains unmatched: &#x27;*test_nb.ipynb*s*&#x27;
FAILED tests/test_plugin_collector.py::test_run_fail - Failed: remains unmatched: &#x27;*::nbregression(test_nb) FAILED*&#x27;
FAILED tests/test_plugin_collector.py::test_run_pass_with_meta - Failed: remains unmatched: &#x27;*::nbregression(test_nb) PASSED*&#x27;
FAILED tests/test_plugin_fixture.py::test_help_message - Failed: remains unmatched: &#x27;nb_regression:&#x27;
FAILED tests/test_plugin_fixture.py::test_nb_regression_fixture_init[] - Failed: remains unmatched: &#x27;*::test_nb PASSED*&#x27;
FAILED tests/test_plugin_fixture.py::test_nb_regression_fixture_init[--nb-exec-errors] - Failed: remains unmatched: &#x27;*::test_nb PASSED*&#x27;
FAILED tests/test_plugin_fixture.py::test_nb_regression_fixture_init[--nb-exec-timeout=100] - Failed: remains unmatched: &#x27;*::test_nb PASSED*&#x27;
FAILED tests/test_plugin_fixture.py::test_nb_regression_fixture_init[--nb-force-regen] - Failed: remains unmatched: &#x27;*::test_nb PASSED*&#x27;
FAILED tests/test_plugin_fixture.py::test_nb_regression_cmndline_setting_init - Failed: remains unmatched: &#x27;*::test_nb PASSED*&#x27;
FAILED tests/test_plugin_fixture.py::test_nb_regression_ini_setting_init - Failed: remains unmatched: &#x27;*::test_nb PASSED*&#x27;
FAILED tests/test_plugin_fixture.py::test_nb_regression_fixture_check_fail - Failed: remains unmatched: &#x27;*::test_nb FAILED*&#x27;
FAILED tests/test_plugin_fixture.py::test_nb_regression_fixture_check_pass - Failed: remains unmatched: &#x27;*::test_nb PASSED*&#x27;
FAILED tests/test_plugin_fixture.py::test_nb_regression_fixture_regen - Failed: remains unmatched: &#x27;*::test_nb FAILED*&#x27;
============ 14 failed, 53 passed, 1 skipped, 5 deselected in 8.00s ============</pre>

python313Packages.torchtitan
<pre>  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1023, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/8hlc3ajbxn5xc5m5nc6kz6hbbkj551yb-python3.13-torchtitan-0.2.2/lib/python3.13/site-packages/torchtitan/__init__.py&quot;, line 10, in &lt;module&gt;
    import torchtitan.components.quantization  # noqa: F401
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/8hlc3ajbxn5xc5m5nc6kz6hbbkj551yb-python3.13-torchtitan-0.2.2/lib/python3.13/site-packages/torchtitan/components/quantization/__init__.py&quot;, line 61, in &lt;module&gt;
    import torchtitan.components.quantization.float8  # noqa: F401
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/8hlc3ajbxn5xc5m5nc6kz6hbbkj551yb-python3.13-torchtitan-0.2.2/lib/python3.13/site-packages/torchtitan/components/quantization/float8.py&quot;, line 18, in &lt;module&gt;
    from torchtitan.models.moe.utils import set_token_group_alignment_size_m
  File &quot;/nix/store/8hlc3ajbxn5xc5m5nc6kz6hbbkj551yb-python3.13-torchtitan-0.2.2/lib/python3.13/site-packages/torchtitan/models/moe/__init__.py&quot;, line 7, in &lt;module&gt;
    from .moe import build_moe, FeedForward, MoE, MoEArgs
  File &quot;/nix/store/8hlc3ajbxn5xc5m5nc6kz6hbbkj551yb-python3.13-torchtitan-0.2.2/lib/python3.13/site-packages/torchtitan/models/moe/moe.py&quot;, line 18, in &lt;module&gt;
    from .utils import indices_padding_wrapper
  File &quot;/nix/store/8hlc3ajbxn5xc5m5nc6kz6hbbkj551yb-python3.13-torchtitan-0.2.2/lib/python3.13/site-packages/torchtitan/models/moe/utils.py&quot;, line 13, in &lt;module&gt;
    from .kernels import generate_permute_indices
  File &quot;/nix/store/8hlc3ajbxn5xc5m5nc6kz6hbbkj551yb-python3.13-torchtitan-0.2.2/lib/python3.13/site-packages/torchtitan/models/moe/kernels.py&quot;, line 8, in &lt;module&gt;
    import triton
ModuleNotFoundError: No module named &#x27;triton&#x27;</pre>

python314Packages.jupyterhub
<pre>153    jupyterhub/tests/test_shares.py::test_shared_api_list_user_group[users-in-a-b]
152    jupyterhub/tests/test_shares.py::test_shared_api_list_user_group[users-not-in]
149    jupyterhub/tests/test_shares.py::test_shared_api_list_user_group[groups-a]
149    jupyterhub/tests/test_shares.py::test_shared_api_list_user_group[groups-b]
146    jupyterhub/tests/test_shares.py::test_shared_api_list_user_group[groups-c]
============================= slowest 10 durations =============================
31.24s call     jupyterhub/tests/test_shares.py::test_share_flow_full
30.87s call     jupyterhub/tests/test_roles.py::test_server_token_role
3.82s call     jupyterhub/tests/test_app.py::test_token_app
3.55s call     jupyterhub/tests/test_app.py::test_show_config
3.25s call     jupyterhub/tests/test_app.py::test_generate_config
1.80s call     jupyterhub/tests/test_app.py::test_help_all
1.60s call     jupyterhub/tests/test_app.py::test_raise_error_on_missing_specified_config
1.53s setup    jupyterhub/tests/test_services.py::test_managed_service
1.17s call     jupyterhub/tests/test_services.py::test_managed_service
1.11s setup    jupyterhub/tests/test_shares.py::test_create_share_bad
=========================== short test summary info ============================
FAILED jupyterhub/tests/test_roles.py::test_server_token_role - TimeoutError: Server at http://127.0.0.1:50259/@/space%20word/user/test_use...
FAILED jupyterhub/tests/test_shares.py::test_share_flow_full - TimeoutError: Server at http://127.0.0.1:50937/@/space%20word/user/temp_use...
==== 2 failed, 350 passed, 14 deselected, 23 warnings in 112.44s (0:01:52) =====</pre>

python314Packages.jupyterlab-execute-time
<pre>Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/5lb956nkxbb9x0ivg5vcwxw0hbkgc1jz-jupyterlab_execute_time-3.3.0.tar.gz
source root is jupyterlab_execute_time-3.3.0
setting SOURCE_DATE_EPOCH to timestamp 1580601600 of file &quot;jupyterlab_execute_time-3.3.0/yarn.lock&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
ERROR Failed to parse /nix/var/nix/b/3k68079z55ab7vdbsxrff71slv/jupyterlab_execute_time-3.3.0/pyproject.toml: Invalid value (at line 4, column 5) </pre>

python314Packages.pytest-notebook
<pre>    )
    ^
pytest.PytestRemovedIn9Warning: The (path: py.path.local) argument is deprecated, please use (file_path: pathlib.Path)
see https://docs.pytest.org/en/latest/deprecations.html#py-path-local-arguments-for-hooks-replaced-with-pathlib-path
=========================== short test summary info ============================
FAILED tests/test_plugin_collector.py::test_collection - Failed: remains unmatched: &#x27;*&lt;JupyterNbCollector*test_nb.ipynb&gt;*&#x27;
FAILED tests/test_plugin_collector.py::test_setup_with_skip_meta - Failed: remains unmatched: &#x27;*test_nb.ipynb*s*&#x27;
FAILED tests/test_plugin_collector.py::test_run_fail - Failed: remains unmatched: &#x27;*::nbregression(test_nb) FAILED*&#x27;
FAILED tests/test_plugin_collector.py::test_run_pass_with_meta - Failed: remains unmatched: &#x27;*::nbregression(test_nb) PASSED*&#x27;
FAILED tests/test_plugin_fixture.py::test_help_message - Failed: remains unmatched: &#x27;nb_regression:&#x27;
FAILED tests/test_plugin_fixture.py::test_nb_regression_fixture_init[] - Failed: remains unmatched: &#x27;*::test_nb PASSED*&#x27;
FAILED tests/test_plugin_fixture.py::test_nb_regression_fixture_init[--nb-exec-errors] - Failed: remains unmatched: &#x27;*::test_nb PASSED*&#x27;
FAILED tests/test_plugin_fixture.py::test_nb_regression_fixture_init[--nb-exec-timeout=100] - Failed: remains unmatched: &#x27;*::test_nb PASSED*&#x27;
FAILED tests/test_plugin_fixture.py::test_nb_regression_fixture_init[--nb-force-regen] - Failed: remains unmatched: &#x27;*::test_nb PASSED*&#x27;
FAILED tests/test_plugin_fixture.py::test_nb_regression_cmndline_setting_init - Failed: remains unmatched: &#x27;*::test_nb PASSED*&#x27;
FAILED tests/test_plugin_fixture.py::test_nb_regression_ini_setting_init - Failed: remains unmatched: &#x27;*::test_nb PASSED*&#x27;
FAILED tests/test_plugin_fixture.py::test_nb_regression_fixture_check_fail - Failed: remains unmatched: &#x27;*::test_nb FAILED*&#x27;
FAILED tests/test_plugin_fixture.py::test_nb_regression_fixture_check_pass - Failed: remains unmatched: &#x27;*::test_nb PASSED*&#x27;
FAILED tests/test_plugin_fixture.py::test_nb_regression_fixture_regen - Failed: remains unmatched: &#x27;*::test_nb FAILED*&#x27;
============ 14 failed, 53 passed, 1 skipped, 5 deselected in 8.51s ============</pre>

python314Packages.torchtitan
<pre>  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 759, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/88l19d8nawn326x9sv12w8k20rf5ky8b-python3.14-torchtitan-0.2.2/lib/python3.14/site-packages/torchtitan/__init__.py&quot;, line 10, in &lt;module&gt;
    import torchtitan.components.quantization  # noqa: F401
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/88l19d8nawn326x9sv12w8k20rf5ky8b-python3.14-torchtitan-0.2.2/lib/python3.14/site-packages/torchtitan/components/quantization/__init__.py&quot;, line 61, in &lt;module&gt;
    import torchtitan.components.quantization.float8  # noqa: F401
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/88l19d8nawn326x9sv12w8k20rf5ky8b-python3.14-torchtitan-0.2.2/lib/python3.14/site-packages/torchtitan/components/quantization/float8.py&quot;, line 18, in &lt;module&gt;
    from torchtitan.models.moe.utils import set_token_group_alignment_size_m
  File &quot;/nix/store/88l19d8nawn326x9sv12w8k20rf5ky8b-python3.14-torchtitan-0.2.2/lib/python3.14/site-packages/torchtitan/models/moe/__init__.py&quot;, line 7, in &lt;module&gt;
    from .moe import build_moe, FeedForward, MoE, MoEArgs
  File &quot;/nix/store/88l19d8nawn326x9sv12w8k20rf5ky8b-python3.14-torchtitan-0.2.2/lib/python3.14/site-packages/torchtitan/models/moe/moe.py&quot;, line 18, in &lt;module&gt;
    from .utils import indices_padding_wrapper
  File &quot;/nix/store/88l19d8nawn326x9sv12w8k20rf5ky8b-python3.14-torchtitan-0.2.2/lib/python3.14/site-packages/torchtitan/models/moe/utils.py&quot;, line 13, in &lt;module&gt;
    from .kernels import generate_permute_indices
  File &quot;/nix/store/88l19d8nawn326x9sv12w8k20rf5ky8b-python3.14-torchtitan-0.2.2/lib/python3.14/site-packages/torchtitan/models/moe/kernels.py&quot;, line 8, in &lt;module&gt;
    import triton
ModuleNotFoundError: No module named &#x27;triton&#x27;</pre>
