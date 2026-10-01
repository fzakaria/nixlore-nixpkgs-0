From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] update jupyterlab, jupyterlite-core, notebook
Date: Thu, 01 Oct 2026 12:21:40 +0000
Message-ID: <568690.c5931327128@nixpkgs.nixlore.dev>
In-Reply-To: <568690@nixpkgs.nixlore.dev>
References: <568690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568690#issuecomment-5931327128
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 568690`
Commit: `9696cbf8931d6f6ff178d6da08d4eb37d4647e8d`

---
### `x86_64-linux`

  ❌ 15 packages failed to build:

- aider-chat-with-browser
- aider-chat-full
- python313Packages.vega
- python313Packages.torchio
- python313Packages.kserve
- python313Packages.vllm
- python313Packages.torchrl
- python314Packages.torchio
- python314Packages.vega
- wolfram-notebook
- vllm
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper
- rstudio

  ✅ 315 packages built:

- jupyterlite
- jupyter
- pocket-tts
- kaggle
- python313Packages.ansible-kernel
- python313Packages.batchspawner
- python313Packages.amd-aiter
- python313Packages.augmax
- nbqa
- ihaskell
- aclpubcheck
- comfyui
- python313Packages.bayesian-optimization
- mlflow-server
- frigate
- python313Packages.beat-this
- python313Packages.array-record
- python313Packages.arviz-plots
- markitdown-mcp
- jupyter-all
- python313Packages.bqscales
- minari
- python313Packages.corner
- python313Packages.dockerspawner
- convertx
- python313Packages.deepface
- python313Packages.botorch
- python313Packages.arviz
- python313Packages.encodec
- python313Packages.clu
- python313Packages.euporie
- python313Packages.extra-streamlit-components
- python313Packages.experiment-utilities
- python313Packages.brax
- python313Packages.ax-platform
- python313Packages.flax
- python313Packages.flowjax
- python313Packages.flash-linear-attention
- python313Packages.guidance-stitch
- python313Packages.emmiai-noether
- python313Packages.hyper-connections
- python313Packages.guidance
- python313Packages.gymnasium
- python313Packages.ipylab
- python313Packages.ipympl
- python313Packages.ipytablewidgets
- python313Packages.coffea
- python313Packages.ipycanvas
- python313Packages.fastjet
- python313Packages.jupyter
- python313Packages.jupyter-contrib-core
- python313Packages.ipydatagrid
- crewai
- python313Packages.jupyter-nbextensions-configurator
- python313Packages.flash-attn-4
- python313Packages.jupyterhub-tmpauthenticator
- python313Packages.jupyterlab
- python313Packages.jupyterlab-execute-time
- python313Packages.jupyterlab-git
- python313Packages.jupyterlab-git-core
- python313Packages.jupyterlab-lsp
- python313Packages.jupyterlab-vim
- python313Packages.jupyterhub
- python313Packages.jupyterhub-systemdspawner
- python313Packages.jupyterlite-core
- python313Packages.jupytext
- python313Packages.jupyterlite-sphinx
- python313Packages.keras
- python313Packages.kaggle
- python313Packages.jupyter-collaboration
- python313Packages.evosax
- python313Packages.dm-control
- python313Packages.local-attention
- python313Packages.jupysql-plugin
- markitdown
- python313Packages.jupysql
- python313Packages.mkdocs-jupyter
- python313Packages.cometx
- python313Packages.edward
- python313Packages.layoutparser
- python313Packages.k-diffusion
- python313Packages.mpltoolbox
- music-assistant
- python313Packages.mtcnn
- python313Packages.llm-sentence-transformers
- python313Packages.mlflow
- python313Packages.mlcroissant
- python313Packages.nbdime
- python313Packages.nglview
- python313Packages.mujoco-mjx
- python313Packages.nikola
- python313Packages.notebook
- python313Packages.notedown
- python313Packages.compressai
- python313Packages.native-sparse-attention-pytorch
- python313Packages.crewai
- python313Packages.nix-kernel
- python313Packages.orbax-checkpoint
- python313Packages.oauthenticator
- python313Packages.orbax-export
- python313Packages.pdfplumber
- adscan
- python313Packages.pettingzoo
- python313Packages.pocket-tts
- python313Packages.pyannote-audio
- python313Packages.pydeck
- python313Packages.pymc
- python313Packages.lerobot
- python313Packages.pytest-notebook
- python313Packages.pymoo
- python313Packages.qgrid
- python313Packages.quack-kernels
- python313Packages.pythreejs
- python313Packages.retina-face
- python313Packages.rotary-embedding-torch
- python313Packages.einops
- python313Packages.numpyro
- open-webui
- python313Packages.mmengine
- python313Packages.shimmy
- python313Packages.sagemaker-mlflow
- python313Packages.spandrel
- python313Packages.deepspeed
- python313Packages.rlax
- python313Packages.stable-baselines3
- python313Packages.streamlit
- python313Packages.streamlit-avatar
- python313Packages.streamlit-card
- python313Packages.streamlit-echarts
- python313Packages.mujoco-warp
- python313Packages.spsdk
- python313Packages.streamlit-kpi-card
- python313Packages.mmcv
- python313Packages.streamlit-notify
- python313Packages.tensorflow-probability
- python313Packages.tianshou
- python313Packages.torch-einops-utils
- python313Packages.bambi
- python313Packages.nutpie
- python313Packages.sphinx-gallery
- python313Packages.cleanlab
- python313Packages.syne-tune
- python313Packages.streamlit-folium
- python313Packages.vector
- python313Packages.vegafusion
- python313Packages.jupyterhub-ldapauthenticator
- python313Packages.unsloth
- python313Packages.optuna-dashboard
- python313Packages.x-transformers
- python313Packages.xarray-einstats
- python313Packages.etils
- python313Packages.xformers
- python313Packages.skrl
- python313Packages.st-pages
- python313Packages.tensorflow-datasets
- python313Packages.markitdown
- python314Packages.array-record
- python314Packages.augmax
- python313Packages.scippneutron
- python314Packages.bayesian-optimization
- python314Packages.batchspawner
- python314Packages.beat-this
- python314Packages.bqplot
- python313Packages.unstructured-inference
- python314Packages.ale-py
- python314Packages.compressai
- python313Packages.torchtitan
- python314Packages.coffea
- python314Packages.corner
- python314Packages.deepspeed
- python313Packages.vmas
- python314Packages.dockerspawner
- python314Packages.dm-control
- python314Packages.encodec
- python314Packages.etils
- python313Packages.whisperx
- python314Packages.brax
- python314Packages.extra-streamlit-components
- python314Packages.fastjet
- python313Packages.otter-grader
- python313Packages.txtai
- python314Packages.bqscales
- python314Packages.guidance-stitch
- python314Packages.flash-attn-4
- python314Packages.hyper-connections
- python314Packages.emmiai-noether
- python314Packages.evosax
- python314Packages.ipylab
- python314Packages.ipytablewidgets
- python314Packages.ipycanvas
- python314Packages.ipympl
- python314Packages.flash-linear-attention
- python314Packages.jupyter
- python314Packages.jupyter-contrib-core
- python314Packages.jupyter-nbextensions-configurator
- python314Packages.cometx
- python314Packages.ipydatagrid
- python314Packages.jupyter-themes
- python314Packages.jupyterhub-ldapauthenticator
- python314Packages.jupyterhub-tmpauthenticator
- python314Packages.jupyterlab
- python314Packages.jupyterlab-execute-time
- python314Packages.jupyterlab-git
- python314Packages.jupyterlab-git-core
- python314Packages.jupyterlab-lsp
- python314Packages.jupyterlab-vim
- python314Packages.jupyterhub-systemdspawner
- python314Packages.jupysql-plugin
- python313Packages.minari
- python314Packages.jupyterhub
- python314Packages.arviz-plots
- python314Packages.jupyterlite-core
- python314Packages.jupytext
- python314Packages.jupyterlite-sphinx
- python314Packages.lerobot
- python314Packages.kaggle
- python314Packages.jupyter-collaboration
- python314Packages.ansible-kernel
- python314Packages.mkdocs-jupyter
- python314Packages.local-attention
- python314Packages.k-diffusion
- python314Packages.jupysql
- python314Packages.gymnasium
- python314Packages.mpltoolbox
- python314Packages.mujoco
- python314Packages.flax
- python314Packages.mujoco-mjx
- python314Packages.native-sparse-attention-pytorch
- python314Packages.mujoco-warp
- python314Packages.nbdime
- python313Packages.bqplot
- python314Packages.nglview
- python314Packages.notebook
- python314Packages.notedown
- python314Packages.layoutparser
- python314Packages.einops
- python314Packages.amd-aiter
- python314Packages.oauthenticator
- python314Packages.nikola
- python314Packages.markitdown
- python314Packages.pocket-tts
- python314Packages.plopp
- python314Packages.pydeck
- python314Packages.pymc
- python314Packages.mjviser
- python314Packages.pytest-notebook
- python314Packages.pythreejs
- python314Packages.nix-kernel
- python314Packages.qgrid
- python314Packages.guidance
- python314Packages.rotary-embedding-torch
- python314Packages.minari
- python314Packages.orbax-checkpoint
- python314Packages.pyannote-audio
- python314Packages.skops
- python314Packages.scippneutron
- python314Packages.spandrel
- python314Packages.pymoo
- python314Packages.sphinx-gallery
- python314Packages.st-pages
- python314Packages.streamlit
- python314Packages.streamlit-avatar
- python314Packages.streamlit-card
- python314Packages.streamlit-echarts
- python314Packages.skrl
- alpaca
- python314Packages.streamlit-kpi-card
- python314Packages.stable-baselines3
- python314Packages.torch-einops-utils
- python314Packages.tianshou
- python314Packages.arviz
- python314Packages.pettingzoo
- python314Packages.shimmy
- python314Packages.spsdk
- python314Packages.torchtitan
- python314Packages.mmcv
- python314Packages.mmengine
- python314Packages.vegafusion
- python314Packages.vector
- python314Packages.x-transformers
- python313Packages.dm-sonnet
- python314Packages.llm-sentence-transformers
- python314Packages.unsloth
- python314Packages.xarray-einstats
- python313Packages.mjviser
- python314Packages.xformers
- python314Packages.quack-kernels
- python313Packages.ale-py
- python313Packages.waymax
- python314Packages.streamlit-folium
- tocpdf
- python313Packages.plopp
- python314Packages.mlflow
- python314Packages.whisperx
- python313Packages.mujoco
- python314Packages.sagemaker-mlflow
- python313Packages.distrax
- python314Packages.mlcroissant
- python314Packages.pdfplumber
- python313Packages.skops
- python314Packages.experiment-utilities
- whisper-ctranslate2
- python314Packages.txtai
- python314Packages.crewai
- sphinx-gallery
- python314Packages.streamlit-notify
- python314Packages.unstructured-inference
- whisperx
- streamlit
- python314Packages.vmas
- unstructured-api
- quarto
- python314Packages.otter-grader
- sageWithDoc
- sage

---

Error logs: `x86_64-linux`

aider-chat-with-browser
<pre>FAILED tests/basic/test_coder.py::TestCoder::test_only_commit_gpt_edited_file - ValueError: VectorStoreSearchError is in litellm but not in aider&#x27;s excepti...
FAILED tests/basic/test_coder.py::TestCoder::test_run_with_file_deletion - ValueError: VectorStoreSearchError is in litellm but not in aider&#x27;s excepti...
FAILED tests/basic/test_coder.py::TestCoder::test_run_with_file_unicode_error - ValueError: VectorStoreSearchError is in litellm but not in aider&#x27;s excepti...
FAILED tests/basic/test_coder.py::TestCoder::test_run_with_file_utf_unicode_error - ValueError: VectorStoreSearchError is in litellm but not in aider&#x27;s excepti...
FAILED tests/basic/test_coder.py::TestCoder::test_suggest_shell_commands - ValueError: VectorStoreSearchError is in litellm but not in aider&#x27;s excepti...
FAILED tests/basic/test_coder.py::TestCoder::test_token_limit_error_handling - ValueError: VectorStoreSearchError is in litellm but not in aider&#x27;s excepti...
FAILED tests/basic/test_editblock.py::TestUtils::test_create_new_file_with_other_file_in_chat - ValueError: VectorStoreSearchError is in litellm but not in aider&#x27;s excepti...
FAILED tests/basic/test_editblock.py::TestUtils::test_full_edit - ValueError: VectorStoreSearchError is in litellm but not in aider&#x27;s excepti...
FAILED tests/basic/test_editblock.py::TestUtils::test_full_edit_dry_run - ValueError: VectorStoreSearchError is in litellm but not in aider&#x27;s excepti...
FAILED tests/basic/test_exceptions.py::test_litellm_exceptions_load - ValueError: VectorStoreSearchError is in litellm but not in aider&#x27;s excepti...
FAILED tests/basic/test_exceptions.py::test_exceptions_tuple - ValueError: VectorStoreSearchError is in litellm but not in aider&#x27;s excepti...
FAILED tests/basic/test_exceptions.py::test_get_ex_info - ValueError: VectorStoreSearchError is in litellm but not in aider&#x27;s excepti...
FAILED tests/basic/test_exceptions.py::test_rate_limit_error - ValueError: VectorStoreSearchError is in litellm but not in aider&#x27;s excepti...
FAILED tests/basic/test_exceptions.py::test_context_window_error - ValueError: VectorStoreSearchError is in litellm but not in aider&#x27;s excepti...
FAILED tests/basic/test_exceptions.py::test_openrouter_error - ValueError: VectorStoreSearchError is in litellm but not in aider&#x27;s excepti...
FAILED tests/basic/test_scripting.py::TestScriptingAPI::test_basic_scripting - ValueError: VectorStoreSearchError is in litellm but not in aider&#x27;s excepti...
FAILED tests/basic/test_sendchat.py::TestSendChat::test_litellm_exceptions - ValueError: VectorStoreSearchError is in litellm but not in aider&#x27;s excepti...
FAILED tests/basic/test_sendchat.py::TestSendChat::test_simple_send_attribute_error - ValueError: VectorStoreSearchError is in litellm but not in aider&#x27;s excepti...
FAILED tests/basic/test_wholefile.py::TestWholeFileCoder::test_full_edit - ValueError: VectorStoreSearchError is in litellm but not in aider&#x27;s excepti...
========== 25 failed, 435 passed, 1 skipped, 14 deselected in 29.74s ===========</pre>

aider-chat-full
<pre>FAILED tests/basic/test_coder.py::TestCoder::test_only_commit_gpt_edited_file - ValueError: VectorStoreSearchError is in litellm but not in aider&#x27;s excepti...
FAILED tests/basic/test_coder.py::TestCoder::test_run_with_file_deletion - ValueError: VectorStoreSearchError is in litellm but not in aider&#x27;s excepti...
FAILED tests/basic/test_coder.py::TestCoder::test_run_with_file_unicode_error - ValueError: VectorStoreSearchError is in litellm but not in aider&#x27;s excepti...
FAILED tests/basic/test_coder.py::TestCoder::test_run_with_file_utf_unicode_error - ValueError: VectorStoreSearchError is in litellm but not in aider&#x27;s excepti...
FAILED tests/basic/test_coder.py::TestCoder::test_suggest_shell_commands - ValueError: VectorStoreSearchError is in litellm but not in aider&#x27;s excepti...
FAILED tests/basic/test_coder.py::TestCoder::test_token_limit_error_handling - ValueError: VectorStoreSearchError is in litellm but not in aider&#x27;s excepti...
FAILED tests/basic/test_editblock.py::TestUtils::test_create_new_file_with_other_file_in_chat - ValueError: VectorStoreSearchError is in litellm but not in aider&#x27;s excepti...
FAILED tests/basic/test_editblock.py::TestUtils::test_full_edit - ValueError: VectorStoreSearchError is in litellm but not in aider&#x27;s excepti...
FAILED tests/basic/test_editblock.py::TestUtils::test_full_edit_dry_run - ValueError: VectorStoreSearchError is in litellm but not in aider&#x27;s excepti...
FAILED tests/basic/test_exceptions.py::test_litellm_exceptions_load - ValueError: VectorStoreSearchError is in litellm but not in aider&#x27;s excepti...
FAILED tests/basic/test_exceptions.py::test_exceptions_tuple - ValueError: VectorStoreSearchError is in litellm but not in aider&#x27;s excepti...
FAILED tests/basic/test_exceptions.py::test_get_ex_info - ValueError: VectorStoreSearchError is in litellm but not in aider&#x27;s excepti...
FAILED tests/basic/test_exceptions.py::test_rate_limit_error - ValueError: VectorStoreSearchError is in litellm but not in aider&#x27;s excepti...
FAILED tests/basic/test_exceptions.py::test_context_window_error - ValueError: VectorStoreSearchError is in litellm but not in aider&#x27;s excepti...
FAILED tests/basic/test_exceptions.py::test_openrouter_error - ValueError: VectorStoreSearchError is in litellm but not in aider&#x27;s excepti...
FAILED tests/basic/test_scripting.py::TestScriptingAPI::test_basic_scripting - ValueError: VectorStoreSearchError is in litellm but not in aider&#x27;s excepti...
FAILED tests/basic/test_sendchat.py::TestSendChat::test_litellm_exceptions - ValueError: VectorStoreSearchError is in litellm but not in aider&#x27;s excepti...
FAILED tests/basic/test_sendchat.py::TestSendChat::test_simple_send_attribute_error - ValueError: VectorStoreSearchError is in litellm but not in aider&#x27;s excepti...
FAILED tests/basic/test_wholefile.py::TestWholeFileCoder::test_full_edit - ValueError: VectorStoreSearchError is in litellm but not in aider&#x27;s excepti...
========== 25 failed, 435 passed, 1 skipped, 14 deselected in 30.22s ===========</pre>

python313Packages.vega
<pre>                           &#x27;o&#x27;: pd.Series([np.array(i) for i in range(5)])})

vega/tests/test_utils.py:33:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
/nix/store/fhdw1dm48ciwjjk10ksgmhj89sp74w87-python3.13-pandas-3.0.4/lib/python3.13/site-packages/pandas/core/indexes/datetimes.py:1442: in date_range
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
========================= 1 failed, 4 passed in 0.41s ==========================</pre>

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
=================== 1 failed, 4 passed, 4 warnings in 0.44s ====================</pre>

rstudio-server
<pre>  340 |   ++static_cast&lt;thread_info*&gt;(this_thread)-&gt;private_outstanding_work;
      |   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/7zhwdn0xgam1xrn9r7ihd7xv4m2h6d45-boost-1.91.0-dev/include/boost/asio/detail/impl/scheduler.ipp:340:45: warning: potential null pointer dereference [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wno-null-dereference-Wnull-dereference8;;]
  340 |   ++static_cast&lt;thread_info*&gt;(this_thread)-&gt;private_outstanding_work;
      |     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/7zhwdn0xgam1xrn9r7ihd7xv4m2h6d45-boost-1.91.0-dev/include/boost/asio/detail/impl/scheduler.ipp:340:3: warning: potential null pointer dereference [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wno-null-dereference-Wnull-dereference8;;]
  340 |   ++static_cast&lt;thread_info*&gt;(this_thread)-&gt;private_outstanding_work;
      |   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/7zhwdn0xgam1xrn9r7ihd7xv4m2h6d45-boost-1.91.0-dev/include/boost/asio/detail/impl/scheduler.ipp:340:45: warning: potential null pointer dereference [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wno-null-dereference-Wnull-dereference8;;]
  340 |   ++static_cast&lt;thread_info*&gt;(this_thread)-&gt;private_outstanding_work;
      |     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~
[100%] Linking CXX executable rsession
/nix/store/y5sgl0vvrpbcwgjwpjs60r1hg0gi7i0n-binutils-2.46/bin/ld.bfd: CMakeFiles/rsession.dir/modules/SessionRUtil.cpp.o: in function `boost::urls::grammar::detail::error_cat_type::default_error_condition(int) const&#x27;:
SessionRUtil.cpp:(.text._ZNK5boost4urls7grammar6detail14error_cat_type23default_error_conditionEi[_ZNK5boost4urls7grammar6detail14error_cat_type23default_error_conditionEi]+0xd): undefined reference to `boost::urls::grammar::detail::condition_cat&#x27;
/nix/store/y5sgl0vvrpbcwgjwpjs60r1hg0gi7i0n-binutils-2.46/bin/ld.bfd: CMakeFiles/rsession.dir/modules/SessionRUtil.cpp.o: in function `boost::urls::detail::error_cat_type::default_error_condition(int) const&#x27;:
SessionRUtil.cpp:(.text._ZNK5boost4urls6detail14error_cat_type23default_error_conditionEi[_ZNK5boost4urls6detail14error_cat_type23default_error_conditionEi]+0xd): undefined reference to `boost::urls::grammar::detail::condition_cat&#x27;
collect2: error: ld returned 1 exit status
make[2]: *** [src/cpp/session/CMakeFiles/rsession.dir/build.make:5041: src/cpp/session/rsession] Error 1
make[1]: *** [CMakeFiles/Makefile2:1743: src/cpp/session/CMakeFiles/rsession.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

rstudio
<pre>  340 |   ++static_cast&lt;thread_info*&gt;(this_thread)-&gt;private_outstanding_work;
      |   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/7zhwdn0xgam1xrn9r7ihd7xv4m2h6d45-boost-1.91.0-dev/include/boost/asio/detail/impl/scheduler.ipp:340:45: warning: potential null pointer dereference [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wno-null-dereference-Wnull-dereference8;;]
  340 |   ++static_cast&lt;thread_info*&gt;(this_thread)-&gt;private_outstanding_work;
      |     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/7zhwdn0xgam1xrn9r7ihd7xv4m2h6d45-boost-1.91.0-dev/include/boost/asio/detail/impl/scheduler.ipp:340:3: warning: potential null pointer dereference [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wno-null-dereference-Wnull-dereference8;;]
  340 |   ++static_cast&lt;thread_info*&gt;(this_thread)-&gt;private_outstanding_work;
      |   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/7zhwdn0xgam1xrn9r7ihd7xv4m2h6d45-boost-1.91.0-dev/include/boost/asio/detail/impl/scheduler.ipp:340:45: warning: potential null pointer dereference [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wno-null-dereference-Wnull-dereference8;;]
  340 |   ++static_cast&lt;thread_info*&gt;(this_thread)-&gt;private_outstanding_work;
      |     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~
[100%] Linking CXX executable rsession
/nix/store/y5sgl0vvrpbcwgjwpjs60r1hg0gi7i0n-binutils-2.46/bin/ld.bfd: CMakeFiles/rsession.dir/modules/SessionRUtil.cpp.o: in function `boost::urls::grammar::detail::error_cat_type::default_error_condition(int) const&#x27;:
SessionRUtil.cpp:(.text._ZNK5boost4urls7grammar6detail14error_cat_type23default_error_conditionEi[_ZNK5boost4urls7grammar6detail14error_cat_type23default_error_conditionEi]+0xd): undefined reference to `boost::urls::grammar::detail::condition_cat&#x27;
/nix/store/y5sgl0vvrpbcwgjwpjs60r1hg0gi7i0n-binutils-2.46/bin/ld.bfd: CMakeFiles/rsession.dir/modules/SessionRUtil.cpp.o: in function `boost::urls::detail::error_cat_type::default_error_condition(int) const&#x27;:
SessionRUtil.cpp:(.text._ZNK5boost4urls6detail14error_cat_type23default_error_conditionEi[_ZNK5boost4urls6detail14error_cat_type23default_error_conditionEi]+0xd): undefined reference to `boost::urls::grammar::detail::condition_cat&#x27;
collect2: error: ld returned 1 exit status
make[2]: *** [src/cpp/session/CMakeFiles/rsession.dir/build.make:5016: src/cpp/session/rsession] Error 1
make[1]: *** [CMakeFiles/Makefile2:1647: src/cpp/session/CMakeFiles/rsession.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>
