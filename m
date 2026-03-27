From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.async-lru: 2.2.0 -> 2.3.0
Date: Fri, 27 Mar 2026 05:45:37 +0000
Message-ID: <503799.c4140351146@nixpkgs.nixlore.dev>
In-Reply-To: <503799@nixpkgs.nixlore.dev>
References: <503799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503799#issuecomment-4140351146
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 503799`
Commit: `588ece7a2578876b854c1d9c758bf79dc0f0c69e`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- rstudio
- rstudioWrapper

  :x: 79 packages failed to build:

- python313Packages.arviz
- python313Packages.arviz-plots
- python313Packages.arviz-plots.dist
- python313Packages.arviz.dist
- python313Packages.ax-platform
- python313Packages.ax-platform.dist
- python313Packages.bambi
- python313Packages.bambi.dist
- python313Packages.bayesian-optimization
- python313Packages.bayesian-optimization.dist
- python313Packages.corner
- python313Packages.corner.dist
- python313Packages.flowjax
- python313Packages.flowjax.dist
- python313Packages.hyper-connections
- python313Packages.hyper-connections.dist
- python313Packages.jupyterlab-execute-time
- python313Packages.jupyterlab-execute-time.dist
- python313Packages.jupyterlab-git
- python313Packages.jupyterlab-git.dist
- python313Packages.kserve
- python313Packages.kserve.dist
- python313Packages.lerobot
- python313Packages.lerobot.dist
- python313Packages.local-attention
- python313Packages.local-attention.dist
- python313Packages.nglview
- python313Packages.nglview.dist
- python313Packages.numpyro
- python313Packages.numpyro.dist
- python313Packages.nutpie
- python313Packages.nutpie.dist
- python313Packages.optuna-dashboard
- python313Packages.optuna-dashboard.dist
- python313Packages.pymc
- python313Packages.pymc.dist
- python313Packages.pytest-notebook
- python313Packages.pytest-notebook.dist
- python313Packages.qcengine
- python313Packages.qcengine.dist
- python313Packages.simple-dftd3
- python313Packages.simple-dftd3.dist
- python313Packages.skrl
- python313Packages.skrl.dist
- python313Packages.spsdk
- python313Packages.spsdk.dist
- python313Packages.torchrl
- python313Packages.torchrl.dist
- python313Packages.unsloth
- python313Packages.unsloth-zoo
- python313Packages.unsloth-zoo.dist
- python313Packages.unsloth.dist
- vllm (python313Packages.vllm)
- vllm.dist (python313Packages.vllm.dist)
- python314Packages.arviz-plots
- python314Packages.arviz-plots.dist
- python314Packages.ax-platform
- python314Packages.ax-platform.dist
- python314Packages.bayesian-optimization
- python314Packages.bayesian-optimization.dist
- python314Packages.hyper-connections
- python314Packages.hyper-connections.dist
- python314Packages.jupyterlab-execute-time
- python314Packages.jupyterlab-execute-time.dist
- python314Packages.jupyterlab-git
- python314Packages.jupyterlab-git.dist
- python314Packages.local-attention
- python314Packages.local-attention.dist
- python314Packages.nglview
- python314Packages.nglview.dist
- python314Packages.pytest-notebook
- python314Packages.pytest-notebook.dist
- python314Packages.spsdk
- python314Packages.spsdk.dist
- python314Packages.x-transformers
- python314Packages.x-transformers.dist
- sage
- sageWithDoc
- wolfram-notebook

  :white_check_mark: 356 packages built:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-browser
- aider-chat-with-browser.dist
- crewai (python313Packages.crewai)
- crewai.dist (python313Packages.crewai.dist)
- ihaskell
- jupyter
- jupyter-all
- minari (python313Packages.minari)
- minari.dist (python313Packages.minari.dist)
- nbqa
- nbqa.dist
- open-webui
- open-webui.dist
- pocket-tts (python313Packages.pocket-tts)
- pocket-tts.dist (python313Packages.pocket-tts.dist)
- python313Packages.aiotools
- python313Packages.aiotools.dist
- python313Packages.ale-py
- python313Packages.ale-py.dist
- python313Packages.ansible-kernel
- python313Packages.ansible-kernel.dist
- python313Packages.async-lru
- python313Packages.async-lru.dist
- python313Packages.augmax
- python313Packages.augmax.dist
- python313Packages.batchspawner
- python313Packages.batchspawner.dist
- python313Packages.bqplot
- python313Packages.bqplot.dist
- python313Packages.bqscales
- python313Packages.bqscales.dist
- python313Packages.brax
- python313Packages.brax.dist
- python313Packages.clu
- python313Packages.clu.dist
- python313Packages.compressai
- python313Packages.compressai.dist
- python313Packages.dm-sonnet
- python313Packages.dm-sonnet.dist
- python313Packages.dockerspawner
- python313Packages.dockerspawner.dist
- python313Packages.einops
- python313Packages.einops.dist
- python313Packages.encodec
- python313Packages.encodec.dist
- python313Packages.euporie
- python313Packages.euporie.dist
- python313Packages.evosax
- python313Packages.evosax.dist
- python313Packages.experiment-utilities
- python313Packages.experiment-utilities.dist
- python313Packages.extra-streamlit-components
- python313Packages.extra-streamlit-components.dist
- python313Packages.flax
- python313Packages.flax.dist
- python313Packages.guidance
- python313Packages.guidance-stitch
- python313Packages.guidance-stitch.dist
- python313Packages.guidance.dist
- python313Packages.gymnasium
- python313Packages.gymnasium.dist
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
- python313Packages.jupyter-collaboration
- python313Packages.jupyter-collaboration.dist
- python313Packages.jupyter-contrib-core
- python313Packages.jupyter-contrib-core.dist
- python313Packages.jupyter-nbextensions-configurator
- python313Packages.jupyter-nbextensions-configurator.dist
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
- python313Packages.jupyterlab-lsp
- python313Packages.jupyterlab-lsp.dist
- python313Packages.jupyterlab-vim
- python313Packages.jupyterlab-vim.dist
- python313Packages.jupyterlab.dist
- python313Packages.jupytext
- python313Packages.jupytext.dist
- python313Packages.k-diffusion
- python313Packages.k-diffusion.dist
- python313Packages.layoutparser
- python313Packages.layoutparser.dist
- python313Packages.llama-index-readers-twitter
- python313Packages.llama-index-readers-twitter.dist
- python313Packages.llm-sentence-transformers
- python313Packages.llm-sentence-transformers.dist
- python313Packages.mkdocs-jupyter
- python313Packages.mkdocs-jupyter.dist
- python313Packages.mpltoolbox
- python313Packages.mpltoolbox.dist
- python313Packages.nbdime
- python313Packages.nbdime.dist
- python313Packages.nikola
- python313Packages.nikola.dist
- python313Packages.nix-kernel
- python313Packages.nix-kernel.dist
- python313Packages.notebook
- python313Packages.notebook.dist
- python313Packages.notedown
- python313Packages.notedown.dist
- python313Packages.oauthenticator
- python313Packages.oauthenticator.dist
- python313Packages.pdfplumber
- python313Packages.pdfplumber.dist
- python313Packages.pettingzoo
- python313Packages.pettingzoo.dist
- python313Packages.plopp
- python313Packages.plopp.dist
- python313Packages.pyalgotrade
- python313Packages.pyalgotrade.dist
- python313Packages.pydeck
- python313Packages.pydeck.dist
- python313Packages.pymoo
- python313Packages.pymoo.dist
- python313Packages.pythreejs
- python313Packages.pythreejs.dist
- python313Packages.qgrid
- python313Packages.qgrid.dist
- python313Packages.rotary-embedding-torch
- python313Packages.rotary-embedding-torch.dist
- python313Packages.shimmy
- python313Packages.shimmy.dist
- python313Packages.skops
- python313Packages.skops.dist
- python313Packages.st-pages
- python313Packages.st-pages.dist
- python313Packages.stable-baselines3
- python313Packages.stable-baselines3.dist
- streamlit (python313Packages.streamlit)
- python313Packages.streamlit-avatar
- python313Packages.streamlit-avatar.dist
- python313Packages.streamlit-card
- python313Packages.streamlit-card.dist
- python313Packages.streamlit-echarts
- python313Packages.streamlit-echarts.dist
- python313Packages.streamlit-folium
- python313Packages.streamlit-folium.dist
- python313Packages.streamlit-kpi-card
- python313Packages.streamlit-kpi-card.dist
- python313Packages.streamlit-notify
- python313Packages.streamlit-notify.dist
- streamlit.dist (python313Packages.streamlit.dist)
- python313Packages.tensorflow-datasets
- python313Packages.tensorflow-datasets.dist
- python313Packages.tianshou
- python313Packages.tianshou.dist
- python313Packages.torchio
- python313Packages.torchio.dist
- python313Packages.torchtitan
- python313Packages.torchtitan.dist
- python313Packages.tweepy
- python313Packages.tweepy.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python313Packages.tyro
- python313Packages.tyro.dist
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- python313Packages.vega
- python313Packages.vega.dist
- python313Packages.vegafusion
- python313Packages.vegafusion.dist
- python313Packages.vmas
- python313Packages.vmas.dist
- python313Packages.vqgan-jax
- python313Packages.vqgan-jax.dist
- python313Packages.waymax
- python313Packages.waymax.dist
- python313Packages.x-transformers
- python313Packages.x-transformers.dist
- python313Packages.xarray-einstats
- python313Packages.xarray-einstats.dist
- python313Packages.xformers
- python313Packages.xformers.dist
- python314Packages.aiotools
- python314Packages.aiotools.dist
- python314Packages.ansible-kernel
- python314Packages.ansible-kernel.dist
- python314Packages.async-lru
- python314Packages.async-lru.dist
- python314Packages.augmax
- python314Packages.augmax.dist
- python314Packages.batchspawner
- python314Packages.batchspawner.dist
- python314Packages.bqplot
- python314Packages.bqplot.dist
- python314Packages.bqscales
- python314Packages.bqscales.dist
- python314Packages.compressai
- python314Packages.compressai.dist
- python314Packages.crewai
- python314Packages.crewai.dist
- python314Packages.dockerspawner
- python314Packages.dockerspawner.dist
- python314Packages.einops
- python314Packages.einops.dist
- python314Packages.encodec
- python314Packages.encodec.dist
- python314Packages.experiment-utilities
- python314Packages.experiment-utilities.dist
- python314Packages.extra-streamlit-components
- python314Packages.extra-streamlit-components.dist
- python314Packages.guidance
- python314Packages.guidance-stitch
- python314Packages.guidance-stitch.dist
- python314Packages.guidance.dist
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
- python314Packages.jupyter-collaboration
- python314Packages.jupyter-collaboration.dist
- python314Packages.jupyter-contrib-core
- python314Packages.jupyter-contrib-core.dist
- python314Packages.jupyter-nbextensions-configurator
- python314Packages.jupyter-nbextensions-configurator.dist
- python314Packages.jupyter.dist
- python314Packages.jupyterhub
- python314Packages.jupyterhub-ldapauthenticator
- python314Packages.jupyterhub-ldapauthenticator.dist
- python314Packages.jupyterhub-systemdspawner
- python314Packages.jupyterhub-systemdspawner.dist
- python314Packages.jupyterhub-tmpauthenticator
- python314Packages.jupyterhub-tmpauthenticator.dist
- python314Packages.jupyterhub.dist
- python314Packages.jupyterlab
- python314Packages.jupyterlab-lsp
- python314Packages.jupyterlab-lsp.dist
- python314Packages.jupyterlab-vim
- python314Packages.jupyterlab-vim.dist
- python314Packages.jupyterlab.dist
- python314Packages.jupytext
- python314Packages.jupytext.dist
- python314Packages.k-diffusion
- python314Packages.k-diffusion.dist
- python314Packages.layoutparser
- python314Packages.layoutparser.dist
- python314Packages.llm-sentence-transformers
- python314Packages.llm-sentence-transformers.dist
- python314Packages.mkdocs-jupyter
- python314Packages.mkdocs-jupyter.dist
- python314Packages.mpltoolbox
- python314Packages.mpltoolbox.dist
- python314Packages.nbdime
- python314Packages.nbdime.dist
- python314Packages.nikola
- python314Packages.nikola.dist
- python314Packages.nix-kernel
- python314Packages.nix-kernel.dist
- python314Packages.notebook
- python314Packages.notebook.dist
- python314Packages.notedown
- python314Packages.notedown.dist
- python314Packages.oauthenticator
- python314Packages.oauthenticator.dist
- python314Packages.optuna-dashboard
- python314Packages.optuna-dashboard.dist
- python314Packages.pdfplumber
- python314Packages.pdfplumber.dist
- python314Packages.plopp
- python314Packages.plopp.dist
- python314Packages.pocket-tts
- python314Packages.pocket-tts.dist
- python314Packages.pyalgotrade
- python314Packages.pyalgotrade.dist
- python314Packages.pydeck
- python314Packages.pydeck.dist
- python314Packages.pymoo
- python314Packages.pymoo.dist
- python314Packages.pythreejs
- python314Packages.pythreejs.dist
- python314Packages.qgrid
- python314Packages.qgrid.dist
- python314Packages.rotary-embedding-torch
- python314Packages.rotary-embedding-torch.dist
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
- python314Packages.streamlit-folium
- python314Packages.streamlit-folium.dist
- python314Packages.streamlit-kpi-card
- python314Packages.streamlit-kpi-card.dist
- python314Packages.streamlit-notify
- python314Packages.streamlit-notify.dist
- python314Packages.streamlit.dist
- python314Packages.torchio
- python314Packages.torchio.dist
- python314Packages.tweepy
- python314Packages.tweepy.dist
- python314Packages.txtai
- python314Packages.txtai.dist
- python314Packages.unstructured-inference
- python314Packages.unstructured-inference.dist
- python314Packages.vega
- python314Packages.vega.dist
- python314Packages.vegafusion
- python314Packages.vegafusion.dist
- python314Packages.xarray-einstats
- python314Packages.xarray-einstats.dist
- python314Packages.xformers
- python314Packages.xformers.dist
- quarto
- revup
- revup.dist
- rstudio-server
- rstudioServerWrapper
- streamcontroller
- tocpdf
- tocpdf.dist
- tts
- tts.dist
- unifi-protect-backup
- unifi-protect-backup.dist
- unstructured-api
- upsies
- upsies.dist

---

Error logs: `x86_64-linux`

python313Packages.arviz-plots
<pre>    │           tau        (ci_bound) float64 16B 0.4849 2.251
    └── Group: /twig
            Dimensions:    (ci_bound: 2, hierarchy: 7)
            Coordinates:
              * ci_bound   (ci_bound) &lt;U5 40B &#x27;lower&#x27; &#x27;upper&#x27;
              * hierarchy  (hierarchy) int64 56B 0 1 2 3 4 5 6
            Data variables:
                mu         (ci_bound) float64 16B -0.5305 2.531
                theta      (hierarchy, ci_bound) float64 112B -0.9648 2.121 ... -1.505 1.793
                tau        (ci_bound) float64 16B 0.1426 5.474,
    visuals={},
    kind=&#x27;kde&#x27;,
    compact=False,
    combined=False,
)

You can reproduce this example by temporarily adding @reproduce_failure(&#x27;6.150.2&#x27;, b&#x27;AABBAAAA&#x27;) as a decorator on your test case
FAILED tests/test_hypothesis_plots.py::test_plot_ridge - DeadlineExceeded(&#x27;Test took 4479.92ms, which exceeds the deadline of 3000.00ms. If you expect test cases to take this long, you can use @settings(deadline=...) to either set a higher deadline, or to disable it with deadline=None.&#x27;) [single exception in FlakyFailure]
FAILED tests/test_hypothesis_plots.py::test_plot_trace_dist - DeadlineExceeded(&#x27;Test took 6720.17ms, which exceeds the deadline of 3000.00ms. If you expect test cases to take this long, you can use @settings(deadline=...) to either set a higher deadline, or to disable it with deadline=None.&#x27;) [single exception in FlakyFailure]
============ 10 failed, 602 passed, 4 skipped in 2636.92s (0:43:56) ============</pre>

python313Packages.bayesian-optimization
<pre>tests/test_parameter.py::test_preconstructed_parameter
  /build/source/tests/test_parameter.py:182: UserWarning: Non-float parameters are experimental and may not work as expected. Exercise caution when using them and please report any issues you encounter.
    optimizer2 = BayesianOptimization(target_func, pbounds)

tests/test_parameter.py::test_integration_mixed_optimization
  /build/source/tests/test_parameter.py:202: UserWarning: Non-float parameters are experimental and may not work as expected. Exercise caution when using them and please report any issues you encounter.
    optimizer = BayesianOptimization(target_func, pbounds)

tests/test_parameter.py::test_integration_mixed_optimization_with_constraints
  /build/source/tests/test_parameter.py:224: UserWarning: Non-float parameters are experimental and may not work as expected. Exercise caution when using them and please report any issues you encounter.
    optimizer = BayesianOptimization(target_func, pbounds, constraint=constraint)

tests/test_parameter.py::test_combined_wrapped_kernel_fit
  /nix/store/26z984sinp7239455grhkhr3g3p7sgdf-python3.13-scikit-learn-1.8.0/lib/python3.13/site-packages/sklearn/gaussian_process/kernels.py:450: ConvergenceWarning: The optimal value found for dimension 0 of parameter k1__length_scale is close to the specified upper bound 100000.0. Increasing the bound and calling fit again may find a better value.
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_notebooks_run.py::test_all_notebooks_run[notebook6] - nbclient.exceptions.CellTimeoutError: A cell timed out while it was being e...
=========== 1 failed, 171 passed, 30 warnings in 2237.68s (0:37:17) ============</pre>

python313Packages.hyper-connections
<pre>&gt;       v = ViT(
            image_size = 256,
            patch_size = 32,
            num_classes = 1000,
            dim = 1024,
            depth = 6,
            heads = 16,
            mlp_dim = 2048,
            dropout = 0.1,
            emb_dropout = 0.1,
            num_residual_streams = 4,
            num_dynamic_alpha_proposals = num_dynamic_alpha_proposals
        )
E       TypeError: ViT.__init__() got an unexpected keyword argument &#x27;num_dynamic_alpha_proposals&#x27;

tests/test_hyper_connections.py:219: TypeError
=========================== short test summary info ============================
FAILED tests/test_hyper_connections.py::test_mhc_vit[1] - TypeError: ViT.__init__() got an unexpected keyword argument &#x27;num_dynamic_alpha_proposals&#x27;
FAILED tests/test_hyper_connections.py::test_mhc_vit[2] - TypeError: ViT.__init__() got an unexpected keyword argument &#x27;num_dynamic_alpha_proposals&#x27;
=================== 2 failed, 30 passed, 1 skipped in 38.82s ===================</pre>

python313Packages.jupyterlab-execute-time
<pre>Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Running phase: unpackPhase
unpacking source archive /nix/store/5lb956nkxbb9x0ivg5vcwxw0hbkgc1jz-jupyterlab_execute_time-3.3.0.tar.gz
source root is jupyterlab_execute_time-3.3.0
setting SOURCE_DATE_EPOCH to timestamp 1580601600 of file &quot;jupyterlab_execute_time-3.3.0/yarn.lock&quot;
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
ERROR Failed to parse /build/jupyterlab_execute_time-3.3.0/pyproject.toml: Invalid value (at line 4, column 5) </pre>

python313Packages.jupyterlab-git
<pre>8296,8297c8296,8297
&lt;     argparse: ^1.0.7
&lt;     esprima: ^4.0.0
---
&gt;     argparse: &quot;npm:^1.0.7&quot;
&gt;     esprima: &quot;npm:^4.0.0&quot;
8300c8300
&lt;   checksum: 626fc207734a3452d6ba84e1c8c226240e6d431426ed94d0ab043c50926d97c509629c08b1d636f5d27815833b7cfd225865631da9fb33cb957374490bf3e90b
---
&gt;   checksum: bef146085f472d44dee30ec34e5cf36bf89164f5d585435a3d3da89e52622dff0b188a580e4ad091c3341889e14cb88cac6e4deb16dc5b1e9623bb0601fc255c

ERROR: fetchYarnDeps hash is out of date

The yarn.lock in src is not the same as the in /nix/store/pb6x13ma2g1mh2fgj7sf364n5i75q2kw-offline.

To fix the issue:
1. Use `lib.fakeHash` as the fetchYarnBerryDeps hash value
2. Build the derivation and wait for it to fail with a hash mismatch
3. Copy the &#x27;got: sha256-&#x27; value back into the fetchYarnBerryDeps hash field
</pre>

python313Packages.lerobot
<pre>  /build/source/tests/datasets/test_image_writer.py:235: DeprecationWarning: Image.Image.getdata is deprecated and will be removed in Pillow 14 (2027-10-15). Use get_flattened_data instead.
    assert list(saved_image.getdata()) == list(image_pil.getdata())

tests/utils/test_replay_buffer.py: 14 warnings
  /nix/store/3gq74g2dz7324g3yq996vdslwb4hfkyh-python3.13-torch-2.10.0/lib/python3.13/site-packages/torch/jit/_script.py:362: DeprecationWarning: `torch.jit.script_method` is deprecated. Please switch to `torch.compile` or `torch.export`.
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/rl/test_actor_learner.py::test_end_to_end_parameters_flow[large] - Failed: Timeout (&gt;10.0s) from pytest-timeout.
FAILED tests/rl/test_learner_service.py::test_send_transitions - AssertionError: assert [b&#x27;transition...transition_3&#x27;] == [b&#x27;transition...tch_1batch_2&#x27;]

  Right contains one more item: b&#x27;batch_1batch_2&#x27;

  Full diff:
    [
        b&#x27;transition_1transition_2transition_3&#x27;,
  -     b&#x27;batch_1batch_2&#x27;,
    ]
= 2 failed, 1052 passed, 156 skipped, 150 deselected, 35 warnings in 2215.61s (0:36:55) =</pre>

python313Packages.nglview
<pre>    main()
    ~~~~^^
  File &quot;/nix/store/4h4cvrmjngv6qj597ng9i3x8nbkg56q7-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_in_process/_in_process.py&quot;, line 373, in main
    json_out[&quot;return_val&quot;] = hook(**hook_input[&quot;kwargs&quot;])
                             ~~~~^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/4h4cvrmjngv6qj597ng9i3x8nbkg56q7-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_in_process/_in_process.py&quot;, line 143, in get_requires_for_build_wheel
    return hook(config_settings)
  File &quot;/nix/store/jldwaqq2p69ms46wpf74aw5rllnhwz6j-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/build_meta.py&quot;, line 333, in get_requires_for_build_wheel
    return self._get_build_requires(config_settings, requirements=[])
           ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/jldwaqq2p69ms46wpf74aw5rllnhwz6j-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/build_meta.py&quot;, line 301, in _get_build_requires
    self.run_setup()
    ~~~~~~~~~~~~~~^^
  File &quot;/nix/store/jldwaqq2p69ms46wpf74aw5rllnhwz6j-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/build_meta.py&quot;, line 317, in run_setup
    exec(code, locals())
    ~~~~^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 31, in &lt;module&gt;
AssertionError: index.js not found in /build/source/nglview/nbextension. Make sure to build the frontend assets and install the JupyterLab extension.

ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel</pre>

python313Packages.numpyro
<pre>FAILED test/test_distributions.py::test_expand[sample_shape1-prepend_shape0-_LeftCensoredPoisson-None-params222] - worker &#x27;gw15&#x27; crashed while running &#x27;test/test_distributions.py::test_expan...
FAILED test/test_distributions.py::test_dist_pytree[_GeneralMixture-None-params181] - worker &#x27;gw14&#x27; crashed while running &#x27;test/test_distributions.py::test_dist_...
FAILED test/test_distributions.py::test_expand[sample_shape1-prepend_shape0-LKJ-None-params80] - worker &#x27;gw16&#x27; crashed while running &#x27;test/test_distributions.py::test_expan...
FAILED test/test_distributions.py::test_mask_grad[event_shape2] - worker &#x27;gw17&#x27; crashed while running &#x27;test/test_distributions.py::test_mask_...
FAILED test/test_distributions.py::test_vmap_dist[LKJCholesky-None-params83] - worker &#x27;gw18&#x27; crashed while running &#x27;test/test_distributions.py::test_vmap_...
FAILED test/test_distributions.py::test_log_prob[False-prepend_shape0-GaussianCopulaBeta-None-params56] - worker &#x27;gw22&#x27; crashed while running &#x27;test/test_distributions.py::test_log_p...
FAILED test/contrib/test_control_flow.py::test_cond - worker &#x27;gw20&#x27; crashed while running &#x27;test/contrib/test_control_flow.py::tes...
FAILED test/test_distributions.py::test_log_prob[False-prepend_shape1-GaussianCopulaBeta-None-params57] - worker &#x27;gw21&#x27; crashed while running &#x27;test/test_distributions.py::test_log_p...
FAILED test/test_gof.py::test_gof[_Gaussian2DMixture-None-params180] - worker &#x27;gw19&#x27; crashed while running &#x27;test/test_gof.py::test_gof[_Gaussian2D...
FAILED test/test_distributions.py::test_log_prob[True-prepend_shape2-Wishart-_wishart_to_scipy-params152] - worker &#x27;gw25&#x27; crashed while running &#x27;test/test_distributions.py::test_log_p...
FAILED test/infer/test_autoguide.py::test_autoguide_deterministic[AutoDiagonalNormal] - worker &#x27;gw26&#x27; crashed while running &#x27;test/infer/test_autoguide.py::test_aut...
FAILED test/test_distributions.py::test_expand[sample_shape0-prepend_shape1-GaussianCopulaBeta-None-params56] - worker &#x27;gw24&#x27; crashed while running &#x27;test/test_distributions.py::test_expan...
FAILED test/test_distributions.py::test_log_prob_gradient[Kumaraswamy-None-params74] - worker &#x27;gw23&#x27; crashed while running &#x27;test/test_distributions.py::test_log_p...
FAILED test/test_distributions.py::test_expand[sample_shape1-prepend_shape1-Gompertz-None-params59] - worker &#x27;gw28&#x27; crashed while running &#x27;test/test_distributions.py::test_expan...
FAILED test/test_flows.py::test_flows[batch_shape0-InverseAutoregressiveTransform-&lt;lambda&gt;-5] - worker &#x27;gw27&#x27; crashed while running &#x27;test/test_flows.py::test_flows[batch_s...
FAILED test/infer/test_mcmc.py::test_logistic_regression_x64[ESS] - worker &#x27;gw31&#x27; crashed while running &#x27;test/infer/test_mcmc.py::test_logistic...
FAILED test/contrib/test_infer_discrete.py::test_hmm_smoke[1-8] - worker &#x27;gw35&#x27; crashed while running &#x27;test/contrib/test_infer_discrete.py::t...
FAILED test/test_distributions.py::test_log_prob[True-prepend_shape0-LKJ-None-params80] - worker &#x27;gw29&#x27; crashed while running &#x27;test/test_distributions.py::test_log_p...
FAILED test/test_distributions.py::test_log_prob_gradient[Pareto-&lt;lambda&gt;-params122] - worker &#x27;gw32&#x27; crashed while running &#x27;test/test_distributions.py::test_log_p...
= 33 failed, 8481 passed, 2235 skipped, 64 xfailed, 59 xpassed, 609 warnings in 6247.75s (1:44:07) =</pre>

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
=========== 14 failed, 53 passed, 1 skipped, 5 deselected in 22.16s ============</pre>

python313Packages.skrl
<pre>Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: skrl
Running phase: pytestCheckPhase
Executing pytestCheckPhase
pytest flags: -m pytest -k not\ \(test_env\)\ and\ not\ \(test_multi_agent_env\)\ and\ not\ \(test_key\)
============================= test session starts ==============================
platform linux -- Python 3.13.12, pytest-9.0.2, pluggy-1.6.0
rootdir: /build/source
configfile: pyproject.toml
plugins: jaxtyping-0.3.9, hypothesis-6.150.2
collected 246 items / 39 deselected / 207 selected

tests/agents/jax/test_a2c.py ....                                        [  1%]
tests/agents/jax/test_cem.py ..                                          [  2%]
tests/agents/jax/test_ddpg.py ./nix/store/qr4qy0spvcbhlry2l0yh6d4b4492amrx-pytest-check-hook/nix-support/setup-hook: line 23:   809 Killed                     /nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/bin/python3.13 &quot;${flagsArray[@]}&quot;</pre>

python313Packages.unsloth-zoo
<pre>  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1023, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/48nqiclz584z0vwda8vnvfsdp0s92vw5-python3.13-unsloth-zoo-2026.3.4/lib/python3.13/site-packages/unsloth_zoo/__init__.py&quot;, line 284, in &lt;module&gt;
    from .temporary_patches import (
        encode_conversations_with_harmony,
    )
  File &quot;/nix/store/48nqiclz584z0vwda8vnvfsdp0s92vw5-python3.13-unsloth-zoo-2026.3.4/lib/python3.13/site-packages/unsloth_zoo/temporary_patches/__init__.py&quot;, line 22, in &lt;module&gt;
    from .gpt_oss import *
  File &quot;/nix/store/48nqiclz584z0vwda8vnvfsdp0s92vw5-python3.13-unsloth-zoo-2026.3.4/lib/python3.13/site-packages/unsloth_zoo/temporary_patches/gpt_oss.py&quot;, line 1125, in &lt;module&gt;
    device_memory = torch.cuda.memory.mem_get_info(0)[-1]
                    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^
  File &quot;/nix/store/3gq74g2dz7324g3yq996vdslwb4hfkyh-python3.13-torch-2.10.0/lib/python3.13/site-packages/torch/cuda/memory.py&quot;, line 897, in mem_get_info
    return torch.cuda.cudart().cudaMemGetInfo(device)
           ~~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/3gq74g2dz7324g3yq996vdslwb4hfkyh-python3.13-torch-2.10.0/lib/python3.13/site-packages/torch/cuda/__init__.py&quot;, line 501, in cudart
    _lazy_init()
    ~~~~~~~~~~^^
  File &quot;/nix/store/3gq74g2dz7324g3yq996vdslwb4hfkyh-python3.13-torch-2.10.0/lib/python3.13/site-packages/torch/cuda/__init__.py&quot;, line 417, in _lazy_init
    raise AssertionError(&quot;Torch not compiled with CUDA enabled&quot;)
AssertionError: Torch not compiled with CUDA enabled</pre>

vllm
<pre>    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/nix/store/jldwaqq2p69ms46wpf74aw5rllnhwz6j-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/dist.py&quot;, line 1107, in run_command
    super().run_command(command)
    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/nix/store/jldwaqq2p69ms46wpf74aw5rllnhwz6j-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/_distutils/dist.py&quot;, line 1021, in run_command
    cmd_obj.run()
    ~~~~~~~~~~~^^
  File &quot;&lt;string&gt;&quot;, line 370, in run
  File &quot;/nix/store/jldwaqq2p69ms46wpf74aw5rllnhwz6j-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/command/build_ext.py&quot;, line 97, in run
    _build_ext.run(self)
    ~~~~~~~~~~~~~~^^^^^^
  File &quot;/nix/store/jldwaqq2p69ms46wpf74aw5rllnhwz6j-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/_distutils/command/build_ext.py&quot;, line 368, in run
    self.build_extensions()
    ~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;&lt;string&gt;&quot;, line 339, in build_extensions
  File &quot;/nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/lib/python3.13/subprocess.py&quot;, line 419, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command &#x27;[&#x27;cmake&#x27;, &#x27;--build&#x27;, &#x27;.&#x27;, &#x27;-j=8&#x27;, &#x27;--target=_C&#x27;]&#x27; returned non-zero exit status 1.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python314Packages.arviz-plots
<pre>    │       Data variables:
    │           mu         (ci_bound) float64 16B 0.4389 1.671
    │           theta      (hierarchy, ci_bound) float64 112B -0.07926 1.204 ... 0.7839
    │           tau        (ci_bound) float64 16B 0.4849 2.251
    └── Group: /twig
            Dimensions:    (ci_bound: 2, hierarchy: 7)
            Coordinates:
              * ci_bound   (ci_bound) &lt;U5 40B &#x27;lower&#x27; &#x27;upper&#x27;
              * hierarchy  (hierarchy) int64 56B 0 1 2 3 4 5 6
            Data variables:
                mu         (ci_bound) float64 16B -0.5305 2.531
                theta      (hierarchy, ci_bound) float64 112B -0.9648 2.121 ... -1.505 1.793
                tau        (ci_bound) float64 16B 0.1426 5.474,
    visuals={},
    compact=False,
    combined=False,
)

You can reproduce this example by temporarily adding @reproduce_failure(&#x27;6.150.2&#x27;, b&#x27;AAAAAA==&#x27;) as a decorator on your test case
============ 9 failed, 603 passed, 4 skipped in 3543.45s (0:59:03) =============</pre>

python314Packages.ax-platform
<pre>ax/storage/sqa_store/tests/test_skip_runners_and_metrics.py::SkipRunnersAndMetricsTest::test_load_without_skip_raises_json_decode_error
  /build/source/ax/storage/sqa_store/load.py:406: SAWarning: TypeDecorator JSONEncodedText() will not produce a cache key because the ``cache_ok`` attribute is not set to True.  This can have significant performance implications including some performance degradations in comparison to prior SQLAlchemy versions.  Set this attribute to True if this type object&#x27;s state is safe to use in a cache key, or False to disable this warning. (Background on this warning at: https://sqlalche.me/e/20/cprf)
    .one_or_none()

ax/utils/stats/tests/test_math_utils.py::RelativizeTest::test_relativize_with_covariance
  /build/source/ax/utils/stats/math_utils.py:115: RuntimeWarning: invalid value encountered in sqrt
    return (r_hat, np.sqrt(var))

ax/utils/testing/tests/test_mock.py::TestMock::test_optimize_with_nsgaii_mocks
  /nix/store/znmn3gyjh473wan9g1lwaszcwpq87hvv-python3.14-botorch-0.17.0/lib/python3.14/site-packages/botorch/acquisition/analytic.py:343: NumericsWarning: ExpectedImprovement has known numerical issues that lead to suboptimal optimization performance. It is strongly recommended to simply replace

         ExpectedImprovement     --&gt;     LogExpectedImprovement

  instead, which fixes the issues and has the same API. See https://arxiv.org/abs/2310.20708 for details.
    legacy_ei_numerics_warning(legacy_name=type(self).__name__)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED ax/adapter/tests/test_cross_validation.py::CrossValidationTest::test_efficient_loo_cv_with_fully_bayesian_model - TimeoutError: Test took longer than 120 seconds. To see a profiler output, set `TestCase.PROFILE_TESTS` to `True`. To specify a reason for a long running test, utilize the @ax_long_test decorator. If your test is long because it&#x27;s doing modeling, please use the @mock_botorch_optimize decorator and see if that helps.
== 1 failed, 1891 passed, 146 deselected, 3022 warnings in 1240.16s (0:20:40) ==</pre>

python314Packages.bayesian-optimization
<pre>tests/test_parameter.py::test_preconstructed_parameter
  /build/source/tests/test_parameter.py:182: UserWarning: Non-float parameters are experimental and may not work as expected. Exercise caution when using them and please report any issues you encounter.
    optimizer2 = BayesianOptimization(target_func, pbounds)

tests/test_parameter.py::test_integration_mixed_optimization
  /build/source/tests/test_parameter.py:202: UserWarning: Non-float parameters are experimental and may not work as expected. Exercise caution when using them and please report any issues you encounter.
    optimizer = BayesianOptimization(target_func, pbounds)

tests/test_parameter.py::test_integration_mixed_optimization_with_constraints
  /build/source/tests/test_parameter.py:224: UserWarning: Non-float parameters are experimental and may not work as expected. Exercise caution when using them and please report any issues you encounter.
    optimizer = BayesianOptimization(target_func, pbounds, constraint=constraint)

tests/test_parameter.py::test_combined_wrapped_kernel_fit
  /nix/store/82sd8fhsvrvsdkianbk6c77vkpr6ra37-python3.14-scikit-learn-1.8.0/lib/python3.14/site-packages/sklearn/gaussian_process/kernels.py:450: ConvergenceWarning: The optimal value found for dimension 0 of parameter k1__length_scale is close to the specified upper bound 100000.0. Increasing the bound and calling fit again may find a better value.
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_notebooks_run.py::test_all_notebooks_run[notebook0] - nbclient.exceptions.CellTimeoutError: A cell timed out while it was being e...
=========== 1 failed, 171 passed, 30 warnings in 1887.49s (0:31:27) ============</pre>

python314Packages.hyper-connections
<pre>&gt;       v = ViT(
            image_size = 256,
            patch_size = 32,
            num_classes = 1000,
            dim = 1024,
            depth = 6,
            heads = 16,
            mlp_dim = 2048,
            dropout = 0.1,
            emb_dropout = 0.1,
            num_residual_streams = 4,
            num_dynamic_alpha_proposals = num_dynamic_alpha_proposals
        )
E       TypeError: ViT.__init__() got an unexpected keyword argument &#x27;num_dynamic_alpha_proposals&#x27;

tests/test_hyper_connections.py:219: TypeError
=========================== short test summary info ============================
FAILED tests/test_hyper_connections.py::test_mhc_vit[1] - TypeError: ViT.__init__() got an unexpected keyword argument &#x27;num_dynamic_alpha_proposals&#x27;
FAILED tests/test_hyper_connections.py::test_mhc_vit[2] - TypeError: ViT.__init__() got an unexpected keyword argument &#x27;num_dynamic_alpha_proposals&#x27;
=================== 2 failed, 30 passed, 1 skipped in 41.61s ===================</pre>

python314Packages.nglview
<pre>    main()
    ~~~~^^
  File &quot;/nix/store/s15x6j9yz53r95g43zcf94bbs4694d5m-python3.14-pyproject-hooks-1.2.0/lib/python3.14/site-packages/pyproject_hooks/_in_process/_in_process.py&quot;, line 373, in main
    json_out[&quot;return_val&quot;] = hook(**hook_input[&quot;kwargs&quot;])
                             ~~~~^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/s15x6j9yz53r95g43zcf94bbs4694d5m-python3.14-pyproject-hooks-1.2.0/lib/python3.14/site-packages/pyproject_hooks/_in_process/_in_process.py&quot;, line 143, in get_requires_for_build_wheel
    return hook(config_settings)
  File &quot;/nix/store/3zawkmdk3bs97lwkinfq5lsffikyh39d-python3.14-setuptools-80.10.1/lib/python3.14/site-packages/setuptools/build_meta.py&quot;, line 333, in get_requires_for_build_wheel
    return self._get_build_requires(config_settings, requirements=[])
           ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/3zawkmdk3bs97lwkinfq5lsffikyh39d-python3.14-setuptools-80.10.1/lib/python3.14/site-packages/setuptools/build_meta.py&quot;, line 301, in _get_build_requires
    self.run_setup()
    ~~~~~~~~~~~~~~^^
  File &quot;/nix/store/3zawkmdk3bs97lwkinfq5lsffikyh39d-python3.14-setuptools-80.10.1/lib/python3.14/site-packages/setuptools/build_meta.py&quot;, line 317, in run_setup
    exec(code, locals())
    ~~~~^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 31, in &lt;module&gt;
AssertionError: index.js not found in /build/source/nglview/nbextension. Make sure to build the frontend assets and install the JupyterLab extension.

ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel</pre>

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
====== 14 failed, 53 passed, 1 skipped, 5 deselected in 61.60s (0:01:01) =======</pre>

python314Packages.x-transformers
<pre>Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: x_transformers
Running phase: pytestCheckPhase
Executing pytestCheckPhase
pytest flags: -m pytest -k not\ \(test_up\)
============================= test session starts ==============================
platform linux -- Python 3.14.3, pytest-9.0.2, pluggy-1.6.0
rootdir: /build/source
configfile: pyproject.toml
plugins: hypothesis-6.150.2
collected 124 items / 2 deselected / 122 selected

tests/test_x_transformers.py ........................................... [ 35%]
................................................/nix/store/c07ils6pi5i7sq018adzwsz1jfl6ipky-pytest-check-hook/nix-support/setup-hook: line 23:   259 Killed                     /nix/store/qr0wqh2damb6asnyz4jkx61id5yg3qh2-python3-3.14.3/bin/python3.14 &quot;${flagsArray[@]}&quot;</pre>
