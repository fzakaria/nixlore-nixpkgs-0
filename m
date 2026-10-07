From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.einops: remove unused test dependencies
Date: Wed, 07 Oct 2026 19:01:14 +0000
Message-ID: <571407.c6044784759@nixpkgs.nixlore.dev>
In-Reply-To: <571407@nixpkgs.nixlore.dev>
References: <571407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571407#issuecomment-6044784759
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 571407`
Commit: `40529d79a5cce3a097451a9f3e3b441adc4df846`

---
### `x86_64-linux`

  ❌ 12 packages failed to build:

- python313Packages.arviz-plots
- python313Packages.arviz
- python313Packages.cleanlab
- python313Packages.deepspeed
- python313Packages.corner
- python313Packages.pymc
- python313Packages.bambi
- python313Packages.nutpie
- python314Packages.arviz-plots
- python314Packages.arviz
- python314Packages.corner
- python314Packages.pymc

  ✅ 130 packages built:

- pocket-tts
- python313Packages.amd-aiter
- python313Packages.augmax
- minari
- python313Packages.compressai
- python313Packages.dm-control
- python313Packages.array-record
- python313Packages.einops
- python313Packages.beat-this
- python313Packages.encodec
- python313Packages.ale-py
- python313Packages.edward
- python313Packages.etils
- python313Packages.flash-linear-attention
- python313Packages.flax
- python313Packages.gymnasium
- python313Packages.hyper-connections
- python313Packages.k-diffusion
- python313Packages.keras
- python313Packages.flash-attn-4
- python313Packages.lerobot
- python313Packages.minari
- python313Packages.distrax
- python313Packages.botorch
- python313Packages.mtcnn
- python313Packages.mujoco
- python313Packages.mujoco-mjx
- python313Packages.local-attention
- python313Packages.native-sparse-attention-pytorch
- python313Packages.deepface
- python313Packages.mujoco-warp
- python313Packages.flowjax
- python313Packages.orbax-checkpoint
- comfyui
- python313Packages.numpyro
- python313Packages.pocket-tts
- python313Packages.orbax-export
- python313Packages.optuna-dashboard
- python313Packages.brax
- python313Packages.retina-face
- python313Packages.evosax
- python313Packages.rotary-embedding-torch
- python313Packages.quack-kernels
- python313Packages.rlax
- python313Packages.spandrel
- python313Packages.shimmy
- python313Packages.tensorflow-probability
- python313Packages.skrl
- python313Packages.torch-einops-utils
- python313Packages.pettingzoo
- python313Packages.tianshou
- python313Packages.stable-baselines3
- python313Packages.torchrl
- python313Packages.vllm
- python313Packages.mlcroissant
- python313Packages.waymax
- python313Packages.x-transformers
- python313Packages.xarray-einstats
- python313Packages.torchtitan
- python313Packages.vmas
- python313Packages.kserve
- python313Packages.xformers
- python314Packages.amd-aiter
- python314Packages.ale-py
- python314Packages.augmax
- python313Packages.tensorflow-datasets
- python313Packages.dm-sonnet
- python313Packages.ax-platform
- python313Packages.clu
- python314Packages.array-record
- python314Packages.dm-control
- python314Packages.einops
- python314Packages.deepspeed
- python314Packages.compressai
- python313Packages.mjviser
- python314Packages.etils
- python313Packages.pyannote-audio
- python313Packages.whisperx
- python314Packages.flash-attn-4
- python314Packages.beat-this
- python314Packages.gymnasium
- python314Packages.hyper-connections
- python314Packages.encodec
- python314Packages.lerobot
- python314Packages.local-attention
- python314Packages.minari
- python314Packages.k-diffusion
- python314Packages.flash-linear-attention
- python314Packages.flax
- python314Packages.mujoco-warp
- python314Packages.mujoco
- python314Packages.pocket-tts
- python314Packages.orbax-checkpoint
- python314Packages.pettingzoo
- python314Packages.quack-kernels
- python314Packages.rotary-embedding-torch
- python314Packages.mujoco-mjx
- python313Packages.emmiai-noether
- python314Packages.spandrel
- python313Packages.torchio
- python314Packages.stable-baselines3
- python314Packages.torch-einops-utils
- python313Packages.syne-tune
- python314Packages.shimmy
- python314Packages.tianshou
- python314Packages.vmas
- python314Packages.x-transformers
- python314Packages.xarray-einstats
- python313Packages.unsloth
- python314Packages.xformers
- python314Packages.native-sparse-attention-pytorch
- python314Packages.torchio
- python314Packages.skrl
- python314Packages.unsloth
- python314Packages.brax
- python314Packages.evosax
- vllm
- python314Packages.torchtitan
- python314Packages.mlcroissant
- python314Packages.mjviser
- python314Packages.emmiai-noether
- python314Packages.pyannote-audio
- whisper-ctranslate2
- python314Packages.whisperx
- whisperx
- frigate
- python313Packages.llm-sentence-transformers
- python314Packages.llm-sentence-transformers
- music-assistant
- open-webui

---
### `aarch64-linux`

  ❌ 3 packages failed to build:

- python313Packages.compressai
- python314Packages.deepspeed
- python314Packages.compressai

  ✅ 124 packages built:

- pocket-tts
- python313Packages.augmax
- python313Packages.arviz-plots
- minari
- python313Packages.ale-py
- python313Packages.arviz
- python313Packages.corner
- python313Packages.einops
- python313Packages.edward
- python313Packages.deepspeed
- python313Packages.flash-attn-4
- python313Packages.deepface
- python313Packages.gymnasium
- python313Packages.hyper-connections
- comfyui
- python313Packages.flowjax
- python313Packages.lerobot
- python313Packages.flash-linear-attention
- python313Packages.local-attention
- python313Packages.botorch
- python313Packages.etils
- python313Packages.keras
- python313Packages.mtcnn
- python313Packages.mujoco
- python313Packages.cleanlab
- python313Packages.k-diffusion
- python313Packages.dm-control
- python313Packages.distrax
- python313Packages.flax
- python313Packages.numpyro
- python313Packages.orbax-checkpoint
- python313Packages.orbax-export
- python313Packages.native-sparse-attention-pytorch
- python313Packages.mujoco-warp
- python313Packages.pocket-tts
- python313Packages.beat-this
- python313Packages.quack-kernels
- python313Packages.minari
- python313Packages.rotary-embedding-torch
- python313Packages.retina-face
- python313Packages.encodec
- python313Packages.pettingzoo
- python313Packages.shimmy
- python313Packages.mujoco-mjx
- python313Packages.tensorflow-probability
- python313Packages.stable-baselines3
- python313Packages.torch-einops-utils
- python313Packages.brax
- python313Packages.evosax
- python313Packages.waymax
- python313Packages.rlax
- python313Packages.x-transformers
- python313Packages.xarray-einstats
- python313Packages.vmas
- python313Packages.tianshou
- python314Packages.ale-py
- python313Packages.pymc
- python313Packages.skrl
- python314Packages.augmax
- python313Packages.bambi
- python313Packages.xformers
- python314Packages.arviz-plots
- python314Packages.arviz
- python313Packages.spandrel
- python314Packages.einops
- python314Packages.dm-control
- python314Packages.encodec
- python314Packages.etils
- python314Packages.beat-this
- python313Packages.torchtitan
- python313Packages.optuna-dashboard
- python314Packages.flash-linear-attention
- python314Packages.corner
- python314Packages.flash-attn-4
- python314Packages.flax
- python314Packages.gymnasium
- python314Packages.lerobot
- python314Packages.minari
- python313Packages.nutpie
- python314Packages.hyper-connections
- python314Packages.local-attention
- python314Packages.mujoco
- python314Packages.mujoco-warp
- python314Packages.orbax-checkpoint
- python314Packages.native-sparse-attention-pytorch
- python314Packages.pocket-tts
- python314Packages.pettingzoo
- python314Packages.pymc
- python314Packages.quack-kernels
- python314Packages.rotary-embedding-torch
- python314Packages.shimmy
- python313Packages.pyannote-audio
- python314Packages.spandrel
- python314Packages.k-diffusion
- python314Packages.mujoco-mjx
- python314Packages.torch-einops-utils
- python314Packages.tianshou
- python314Packages.vmas
- python313Packages.ax-platform
- python314Packages.stable-baselines3
- python314Packages.brax
- python314Packages.evosax
- python314Packages.xarray-einstats
- python314Packages.skrl
- python314Packages.x-transformers
- python313Packages.syne-tune
- python313Packages.emmiai-noether
- python314Packages.torchtitan
- python314Packages.xformers
- python314Packages.mjviser
- python314Packages.emmiai-noether
- python314Packages.pyannote-audio
- python314Packages.whisperx
- whisper-ctranslate2
- whisperx
- python313Packages.whisperx
- frigate
- python313Packages.mjviser
- python313Packages.mlcroissant
- python314Packages.mlcroissant
- python313Packages.llm-sentence-transformers
- python314Packages.llm-sentence-transformers
- music-assistant
- open-webui

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- python314Packages.deepspeed

  ✅ 66 packages built:

- python313Packages.einops
- python313Packages.augmax
- pocket-tts
- python313Packages.lerobot
- python313Packages.pocket-tts
- python313Packages.hyper-connections
- python313Packages.rotary-embedding-torch
- python313Packages.local-attention
- python313Packages.torch-einops-utils
- python313Packages.native-sparse-attention-pytorch
- python313Packages.spandrel
- python313Packages.etils
- python313Packages.flash-linear-attention
- python313Packages.orbax-checkpoint
- python313Packages.orbax-export
- python313Packages.x-transformers
- python314Packages.augmax
- python313Packages.deepspeed
- python313Packages.xformers
- python314Packages.einops
- python314Packages.arviz-plots
- python314Packages.encodec
- python314Packages.arviz
- python314Packages.corner
- python314Packages.compressai
- python314Packages.hyper-connections
- python314Packages.flash-linear-attention
- python314Packages.beat-this
- python314Packages.etils
- python314Packages.local-attention
- python313Packages.xarray-einstats
- python314Packages.lerobot
- python314Packages.orbax-checkpoint
- python313Packages.arviz-plots
- python313Packages.arviz
- python313Packages.corner
- python314Packages.flax
- python314Packages.spandrel
- python314Packages.torch-einops-utils
- comfyui
- python314Packages.x-transformers
- python314Packages.native-sparse-attention-pytorch
- python313Packages.beat-this
- python314Packages.xarray-einstats
- python313Packages.encodec
- python314Packages.rotary-embedding-torch
- python313Packages.compressai
- python314Packages.pocket-tts
- python314Packages.xformers
- python313Packages.k-diffusion
- python314Packages.pymc
- python314Packages.mlcroissant
- python314Packages.k-diffusion
- python313Packages.pymc
- python313Packages.mlcroissant
- python314Packages.emmiai-noether
- python314Packages.pyannote-audio
- python314Packages.whisperx
- whisperx
- whisper-ctranslate2
- python313Packages.emmiai-noether
- python313Packages.pyannote-audio
- python313Packages.whisperx
- python314Packages.llm-sentence-transformers
- python313Packages.llm-sentence-transformers
- open-webui

---

Error logs: `x86_64-linux`

python313Packages.arviz-plots
<pre>    │           theta      (hierarchy, ci_bound) float64 112B -0.07926 1.204 ... 0.7839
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
    alphas=None,
    kind=&#x27;ecdf&#x27;,
    point_estimate=&#x27;mean&#x27;,
    ci_kind=&#x27;hdi&#x27;,
)

You can reproduce this example by temporarily adding @reproduce_failure(&#x27;6.156.1&#x27;, b&#x27;AABBAUEBQQBBAQ==&#x27;) as a decorator on your test case
===== 3 failed, 780 passed, 4 skipped, 25 deselected in 1373.30s (0:22:53) =====</pre>

python313Packages.cleanlab
<pre>tests/test_multilabel_classification.py::TestMultiLabel::test_find_label_issues
tests/test_multilabel_classification.py::TestMultiLabel::test_find_label_issues
tests/test_multilabel_classification.py::TestMultiLabel::test_find_label_issues
  /build/source/cleanlab/filter.py:890: UserWarning: May not flag all label issues in class: 1, it has too few examples (see `min_examples_per_class` argument)
    warnings.warn(

tests/test_object_detection.py::test_visualize
  /build/source/cleanlab/object_detection/summary.py:418: RuntimeWarning: More than 20 figures have been opened. Figures created through the pyplot interface (`matplotlib.pyplot.figure`) are retained until explicitly closed and may consume too much memory. (To control this warning, see the rcParam `figure.max_open_warning`). Consider using `matplotlib.pyplot.close()`.
    fig, ax = plt.subplots(frameon=False, figsize=figsize)

tests/test_token_classification.py::test_find_label_issues[list labels]
tests/test_token_classification.py::test_find_label_issues[np.array labels]
  /build/source/cleanlab/token_classification/filter.py:83: UserWarning: `n_jobs` is not used when `low_memory=True`.
    warnings.warn(f&quot;`{arg_name}` is not used when `low_memory=True`.&quot;)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/datalab/datalab/test_datalab.py::test_near_duplicates_reuses_knn_graph - AssertionError: Run 2 should be slower because it does an extra check for outliers, which requires a KNN graph.
assert 3.723458979744464 &lt; 2.548295722808689
= 1 failed, 1031 passed, 21 deselected, 2 xfailed, 30240 warnings in 823.28s (0:13:43) =</pre>

python313Packages.deepspeed
<pre>2.43s call     unit/ops/adam/test_cpu_adam.py::TestCPUAdamSubgroup::test_step_subgroup_multiple_calls[bf16]
2.35s call     unit/ops/adam/test_cpu_adam.py::TestCPUAdam::test_fused_adam_equal[22-fp32]
2.30s call     unit/ops/adam/test_hybrid_adam.py::TestHybridAdam::test_hybrid_adam_equal[8-fp16]
2.22s call     unit/ops/adam/test_cpu_adam.py::TestCPUAdamSubgroup::test_step_same_step_idempotent_across_param_keys
2.18s call     unit/ops/adam/test_cpu_adam.py::TestCPUAdamSubgroup::test_multiple_subgroups
2.16s call     unit/ops/adam/test_cpu_adam.py::TestCPUAdam::test_fused_adam_equal[128-bf16]
2.15s call     unit/ops/adam/test_cpu_adam.py::TestCPUAdamSubgroup::test_rollback_subgroup_zero_step_error
2.02s call     unit/ops/adam/test_cpu_adam.py::TestCPUAdam::test_torch_adamw_equal[22-fp32]
1.92s call     unit/v1/half_precision/test_bf16.py::TestZeroDtypeCocktail::test[default-bf16]
1.60s call     unit/runtime/test_ds_initialize.py::TestOptimizerImplementation::test[bf16-fp32-zero3]
1.59s call     unit/v1/pin_memory/test_pin_memory.py::test_allocation_survives_until_all_views_dropped
1.51s setup    unit/v1/zero/test_zero_autocast.py::TestZeroAutoCast::test_nested_autocast[dtype0-1-True]
1.39s call     unit/v1/moe/test_moe.py::test_top1gating_drop_capacity_exceeds_num_tokens
1.17s call     unit/runtime/test_ds_initialize.py::TestOptimizerImplementation::test[None-fp32-zero3]
1.05s call     unit/v1/moe/test_autoep_unit.py::TestModelDetectionAndReplacement::test_hf_mixtral_causal_lm_matches_autoep_with_router_logits

(8549 durations &lt; 1s hidden.)
=========================== short test summary info ============================
FAILED tests/unit/ops/adam/test_cpu_adam.py::test_zenflow_adam_cross_process - AssertionError: optimizer process did not start
= 1 failed, 1304 passed, 1792 skipped, 2 xfailed, 673 warnings in 1316.34s (0:21:56) =</pre>

python314Packages.arviz-plots
<pre>    |   File &quot;/nix/store/h2jgal1llqvnmh3fbhl4c49qba4ahr6j-python3.14-hypothesis-6.156.1/lib/python3.14/site-packages/hypothesis/core.py&quot;, line 1041, in test
    |     raise DeadlineExceeded(
    |         datetime.timedelta(seconds=runtime), self.settings.deadline
    |     )
    | hypothesis.errors.DeadlineExceeded: Test took 7716.11ms, which exceeds the deadline of 5000.00ms. If you expect test cases to take this long, you can use @settings(deadline=...) to either set a higher deadline, or to disable it with deadline=None.
    +------------------------------------
============================= slowest 10 durations =============================
39.92s call     tests/test_hypothesis_plots.py::test_plot_pair
38.06s call     tests/test_hypothesis_plots.py::test_plot_ppc_dist_pit
34.44s call     tests/test_hypothesis_plots.py::test_plot_psense
21.19s call     tests/test_hypothesis_plots.py::test_plot_psense_quantities
21.15s call     tests/test_plots.py::TestPlots::test_plot_ppc_dist_pit[kde-plotly]
20.75s call     tests/test_plots.py::TestPlots::test_plot_ppc_dist_pit[kde-matplotlib]
20.65s call     tests/test_plots.py::TestPlots::test_plot_mcse_models[bokeh]
20.03s call     tests/test_hypothesis_plots.py::test_plot_dgof_dist
18.75s call     tests/test_plots.py::TestPlots::test_plot_dgof_dist[dot-bokeh]
15.38s call     tests/test_plots.py::TestPlots::test_plot_ppc_dist_pit[kde-bokeh]
=========================== short test summary info ============================
FAILED tests/test_hypothesis_plots.py::test_plot_psense - DeadlineExceeded(&#x27;Test took 7716.11ms, which exceeds the deadline of 5000.00ms. If you expect test cases to take this long, you can use @settings(deadline=...) to either set a higher deadline, or to disable it with deadline=None.&#x27;) [single exception in FlakyFailure]
===== 1 failed, 782 passed, 4 skipped, 25 deselected in 1136.98s (0:18:56) =====</pre>

---

Error logs: `aarch64-linux`

python313Packages.compressai
<pre>building &#x27;compressai.ans&#x27; extension
creating build/temp.linux-aarch64-cpython-313/compressai/cpp_exts/rans
g++ -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -fPIC -I/build/source/third_party/ryg_rans -I/build/source/compressai/cpp_exts/rans -I/nix/store/ks4qnd2g57rk65afmd3gwvidxsgzxnq5-python3.13-pybind11-3.0.4/lib/python3.13/site-packages/pybind11/include -I/nix/store/v3n38bhgkjylj7wxk2shklk6yavasxnh-python3-3.13.15/include/python3.13 -c compressai/cpp_exts/rans/rans_interface.cpp -o build/temp.linux-aarch64-cpython-313/compressai/cpp_exts/rans/rans_interface.o -std=c++17 -std=c++17 -fvisibility=hidden -g0 -fvisibility=hidden -g0 -std=c++17 -O3
compressai/cpp_exts/rans/rans_interface.cpp: In lambda function:
compressai/cpp_exts/rans/rans_interface.cpp:290:63: warning: comparison of integer expressions of different signedness: ‘int’ and ‘const uint32_t’ {aka ‘const unsigned int’} [-Wsign-compare]
  290 |                                  [cum_freq](int v) { return v &gt; cum_freq; });
      |                                                             ~~^~~~~~~~~~
compressai/cpp_exts/rans/rans_interface.cpp: In lambda function:
compressai/cpp_exts/rans/rans_interface.cpp:376:63: warning: comparison of integer expressions of different signedness: ‘int’ and ‘const uint32_t’ {aka ‘const unsigned int’} [-Wsign-compare]
  376 |                                  [cum_freq](int v) { return v &gt; cum_freq; });
      |                                                             ~~^~~~~~~~~~
g++ -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -shared -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.8.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-util-linux-minimal-2.42.3-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.6/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.4/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.5.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.53.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.8.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bluez-headers-5.87/lib -L/nix/store/5g0149dc72bz1rdxjc10qnr4vdh9yp1x-tzdata-2026d/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.8.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-util-linux-minimal-2.42.3-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.6/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.4/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.5.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.53.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.8.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bluez-headers-5.87/lib -L/nix/store/5g0149dc72bz1rdxjc10qnr4vdh9yp1x-tzdata-2026d/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p3/lib build/temp.linux-aarch64-cpython-313/compressai/cpp_exts/rans/rans_interface.o -L/nix/store/v3n38bhgkjylj7wxk2shklk6yavasxnh-python3-3.13.15/lib -o build/lib.linux-aarch64-cpython-313/compressai/ans.cpython-313-aarch64-linux-gnu.so
building &#x27;compressai._CXX&#x27; extension
creating build/temp.linux-aarch64-cpython-313/compressai/cpp_exts/ops
g++ -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -fPIC -I/nix/store/ks4qnd2g57rk65afmd3gwvidxsgzxnq5-python3.13-pybind11-3.0.4/lib/python3.13/site-packages/pybind11/include -I/nix/store/v3n38bhgkjylj7wxk2shklk6yavasxnh-python3-3.13.15/include/python3.13 -c compressai/cpp_exts/ops/ops.cpp -o build/temp.linux-aarch64-cpython-313/compressai/cpp_exts/ops/ops.o -std=c++17 -std=c++17 -fvisibility=hidden -g0 -fvisibility=hidden -g0 -std=c++17 -O3
g++ -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -shared -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.8.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-util-linux-minimal-2.42.3-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.6/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.4/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.5.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.53.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.8.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bluez-headers-5.87/lib -L/nix/store/5g0149dc72bz1rdxjc10qnr4vdh9yp1x-tzdata-2026d/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.8.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-util-linux-minimal-2.42.3-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.6/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.4/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.5.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.53.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.8.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bluez-headers-5.87/lib -L/nix/store/5g0149dc72bz1rdxjc10qnr4vdh9yp1x-tzdata-2026d/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p3/lib build/temp.linux-aarch64-cpython-313/compressai/cpp_exts/ops/ops.o -L/nix/store/v3n38bhgkjylj7wxk2shklk6yavasxnh-python3-3.13.15/lib -o build/lib.linux-aarch64-cpython-313/compressai/_CXX.cpython-313-aarch64-linux-gnu.so
installing to build/bdist.linux-aarch64/wheel
running install
running install_lib
creating build/bdist.linux-aarch64/wheel</pre>

python314Packages.deepspeed
<pre>2.81s call     unit/runtime/activation_checkpointing/test_activation_checkpointing_non_reentrant.py::TestActivationCheckpointWithoutGrad::test_ckpt_inputs2_outputs1[mask1]
2.77s call     unit/runtime/half_precision/test_dynamic_loss_scale.py::TestFused::test_all_overflow
2.76s call     unit/runtime/activation_checkpointing/test_activation_checkpointing_non_reentrant.py::TestCheckpointNonTensorWithoutGrad::test_ckpt_non_tensor_output[non_tensor3]
2.76s call     unit/runtime/activation_checkpointing/test_activation_checkpointing.py::TestCheckpointNonTensor::test_ckpt_non_tensor_output[True]
2.74s call     unit/v1/moe/test_moe.py::test_topkgating_position_preserves_min_capacity
2.67s call     unit/runtime/half_precision/test_dynamic_loss_scale.py::TestFused::test_some_overflow
2.66s call     unit/runtime/activation_checkpointing/test_activation_checkpointing_non_reentrant.py::TestActivationCheckpointWithGrad::test_ckpt_inputs2_outputs1[mask0]
2.50s call     unit/runtime/activation_checkpointing/test_activation_checkpointing_non_reentrant.py::TestCheckpointNonTensorOutputOrderingWithoutGrad::test_ckpt_non_tensor_output_ordering[None]
2.48s call     unit/runtime/activation_checkpointing/test_activation_checkpointing_non_reentrant.py::TestCheckpointNonTensorWithoutGrad::test_ckpt_non_tensor_output[non_tensor4]
2.37s call     unit/runtime/zero/test_zero_grad_clip.py::TestZeroGradClip::test_grad_clip_and_norm_update[bf16-0.05-cpu]
1.89s call     unit/v1/pin_memory/test_pin_memory.py::test_device_registration_gc_unregisters
1.57s call     unit/v1/moe/test_moe.py::test_top1gating_preserves_tensor_parallel_capacity
1.43s call     unit/v1/pin_memory/test_pin_memory.py::test_allocation_survives_until_all_views_dropped
1.03s call     unit/runtime/test_ds_initialize.py::TestOptimizerImplementation::test[None-fp32-zero1]

(8361 durations &lt; 1s hidden.)
=========================== short test summary info ============================
FAILED tests/unit/runtime/zero/test_zero_context.py::TestSerialContext::test_throughput_calculation - torch.distributed.DistNetworkError: The server socket has failed to listen ...
= 1 failed, 1249 passed, 1757 skipped, 2 xfailed, 651 warnings in 256.74s (0:04:16) =
/build/pytorch/third_party/ideep/mkl-dnn/third_party/xbyak_aarch64/src/util_impl_linux.h, 444: Can&#x27;t open MIDR_EL1 sysfs entry</pre>

python314Packages.compressai
<pre>bad err=3 in Xbyak::Error
=============================== warnings summary ===============================
../../nix/store/4gw5802cwqlmvsy07y57gw09wkkl3rn5-python3.14-torch-2.13.0/lib/python3.14/site-packages/torch/jit/_script.py:1482
../../nix/store/4gw5802cwqlmvsy07y57gw09wkkl3rn5-python3.14-torch-2.13.0/lib/python3.14/site-packages/torch/jit/_script.py:1482
tests/test_scripting.py::TestScripting::test_masked_conv_A
  /nix/store/4gw5802cwqlmvsy07y57gw09wkkl3rn5-python3.14-torch-2.13.0/lib/python3.14/site-packages/torch/jit/_script.py:1482: DeprecationWarning: `torch.jit.script` is not supported in Python 3.14+ and may break. Please switch to `torch.compile` or `torch.export`.
    warnings.warn(

../../nix/store/0zm37a70sfgc2zwgbwv9kv75hlv5d4lc-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/python.py:124
  /nix/store/0zm37a70sfgc2zwgbwv9kv75hlv5d4lc-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/python.py:124: PytestRemovedIn10Warning: Passing a non-Collection iterable to parametrize is deprecated.
  Test: tests/test_codec.py::TestCompressDecompress::test_image_codec, argvalues type: product
  Please convert to a list or tuple.
  See https://docs.pytest.org/en/stable/deprecations.html#parametrize-iterators
    metafunc.parametrize(*marker.args, **marker.kwargs, _param_mark=marker)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_eval_model.py::test_eval_model_ckpt[factorized-prior] - RuntimeError: label is too far
FAILED tests/test_eval_model.py::test_eval_model_ckpt[bmshj2018-factorized] - RuntimeError: label is too far
= 2 failed, 135 passed, 4 skipped, 63 deselected, 4 warnings in 78.64s (0:01:18) =</pre>

---

python314Packages.deepspeed
<pre>2.66s call     unit/runtime/activation_checkpointing/test_activation_checkpointing_non_reentrant.py::TestCheckpointNonTensorWithGrad::test_ckpt_non_tensor_input[None]
2.66s call     unit/runtime/activation_checkpointing/test_activation_checkpointing.py::TestCheckpointNonTensor::test_ckpt_non_tensor_output[non_tensor4]
2.65s call     unit/runtime/activation_checkpointing/test_activation_checkpointing_non_reentrant.py::TestActivationCheckpointWithGrad::test_ckpt_inputs2_outputs3[mask0]
2.65s call     unit/runtime/activation_checkpointing/test_activation_checkpointing_non_reentrant.py::TestCheckpointNonTensorWithGrad::test_ckpt_non_tensor_input[non_tensor4]
2.64s call     unit/runtime/activation_checkpointing/test_activation_checkpointing_non_reentrant.py::TestActivationCheckpointWithGrad::test_ckpt_arg_none[mask1]
2.64s call     unit/runtime/activation_checkpointing/test_activation_checkpointing.py::TestCheckpointNonTensorOutputOrdering::test_ckpt_non_tensor_output_ordering[None]
2.64s call     unit/runtime/activation_checkpointing/test_activation_checkpointing_non_reentrant.py::TestActivationCheckpointWithoutGrad::test_ckpt_arg_none[mask1]
2.63s call     unit/runtime/activation_checkpointing/test_activation_checkpointing_non_reentrant.py::TestCheckpointNonTensorWithoutGrad::test_ckpt_non_tensor_input[non_tensor3]
2.62s call     unit/runtime/activation_checkpointing/test_activation_checkpointing_non_reentrant.py::TestCheckpointNonTensorWithoutGrad::test_ckpt_non_tensor_input[None]
2.62s call     unit/runtime/activation_checkpointing/test_activation_checkpointing_non_reentrant.py::TestCheckpointNonTensorWithoutGrad::test_ckpt_non_tensor_input[2]
2.62s call     unit/runtime/activation_checkpointing/test_activation_checkpointing.py::TestCheckpointNonTensorOutputOrdering::test_ckpt_non_tensor_output_ordering[non_tensor_output2]
2.62s call     unit/runtime/activation_checkpointing/test_activation_checkpointing_non_reentrant.py::TestCheckpointNonTensorWithGrad::test_ckpt_non_tensor_input[non_tensor3]
2.61s call     unit/runtime/activation_checkpointing/test_activation_checkpointing.py::TestCheckpointNonTensor::test_ckpt_non_tensor_output[2]
1.19s call     unit/runtime/test_ds_initialize.py::TestOptimizerImplementation::test[None-fp32-zero1]
1.16s call     unit/v1/moe/test_moe.py::test_topkgating_probs_capacity_exceeds_num_tokens

(8403 durations &lt; 1s hidden.)
=========================== short test summary info ============================
FAILED tests/unit/launcher/test_multinode_runner.py::test_mvapich_runner - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/deepspeed_mvapich_host...
= 1 failed, 1262 passed, 1759 skipped, 2 xfailed, 382 warnings in 1219.51s (0:20:19) =</pre>
