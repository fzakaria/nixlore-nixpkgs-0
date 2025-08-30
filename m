From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.jax[lib]: 0.6.2 -> 0.7.1
Date: Sat, 30 Aug 2025 14:27:03 +0000
Message-ID: <427588.c3239303188@nixpkgs.nixlore.dev>
In-Reply-To: <427588@nixpkgs.nixlore.dev>
References: <427588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427588#issuecomment-3239303188
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 427588`
Commit: `37aa265ca7a7e2e55acc946b755858cdc08900c1`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python312Packages.cleanlab
- python312Packages.cleanlab.dist

  :white_check_mark: 162 packages built:

- exo
- exo.dist
- python312Packages.ale-py
- python312Packages.ale-py.dist
- python312Packages.anndata
- python312Packages.anndata.dist
- python312Packages.array-api-compat
- python312Packages.array-api-compat.dist
- python312Packages.augmax
- python312Packages.augmax.dist
- python312Packages.blackjax
- python312Packages.blackjax.dist
- python312Packages.brax
- python312Packages.brax.dist
- python312Packages.chex
- python312Packages.chex.dist
- python312Packages.dalle-mini
- python312Packages.dalle-mini.dist
- python312Packages.deepface
- python312Packages.deepface.dist
- python312Packages.dm-haiku
- python312Packages.dm-haiku.dist
- python312Packages.dm-sonnet
- python312Packages.dm-sonnet.dist
- python312Packages.edward
- python312Packages.edward.dist
- python312Packages.equinox
- python312Packages.equinox.dist
- python312Packages.evosax
- python312Packages.evosax.dist
- python312Packages.flax
- python312Packages.flax.dist
- python312Packages.flowmc
- python312Packages.flowmc.dist
- python312Packages.gymnasium
- python312Packages.gymnasium.dist
- python312Packages.jax
- python312Packages.jax-cuda12-pjrt
- python312Packages.jax-cuda12-plugin
- python312Packages.jax.dist
- python312Packages.jaxlib (python312Packages.jaxlib-bin)
- python312Packages.jaxlib.dist (python312Packages.jaxlib-bin.dist)
- python312Packages.jaxopt
- python312Packages.jaxopt.dist
- python312Packages.jmp
- python312Packages.jmp.dist
- python312Packages.keras
- python312Packages.keras.dist
- python312Packages.kserve
- python312Packages.kserve.dist
- python312Packages.lineax
- python312Packages.lineax.dist
- python312Packages.mhcflurry
- python312Packages.mhcflurry.dist
- python312Packages.minari
- python312Packages.minari.dist
- python312Packages.mtcnn
- python312Packages.mtcnn.dist
- python312Packages.mujoco-mjx
- python312Packages.mujoco-mjx.dist
- python312Packages.nifty8
- python312Packages.nifty8.dist
- python312Packages.optax
- python312Packages.optax.dist
- python312Packages.optax.testsout
- python312Packages.optimistix
- python312Packages.optimistix.dist
- python312Packages.orbax-checkpoint
- python312Packages.orbax-checkpoint.dist
- python312Packages.outlines
- python312Packages.outlines.dist
- python312Packages.paramax
- python312Packages.paramax.dist
- python312Packages.pettingzoo
- python312Packages.pettingzoo.dist
- python312Packages.pymanopt
- python312Packages.pymanopt.dist
- python312Packages.pyvers
- python312Packages.pyvers.dist
- python312Packages.retinaface
- python312Packages.retinaface.dist
- python312Packages.scanpy
- python312Packages.scanpy.dist
- python312Packages.shimmy
- python312Packages.shimmy.dist
- python312Packages.skrl
- python312Packages.skrl.dist
- python312Packages.stable-baselines3
- python312Packages.stable-baselines3.dist
- python312Packages.tensordict
- python312Packages.tensordict.dist
- python312Packages.tensorflow-datasets
- python312Packages.tensorflow-datasets.dist
- python312Packages.tianshou
- python312Packages.tianshou.dist
- python312Packages.tinygrad
- python312Packages.tinygrad.dist
- python312Packages.torchrl
- python312Packages.torchrl.dist
- python312Packages.treescope
- python312Packages.treescope.dist
- python312Packages.tyro
- python312Packages.tyro.dist
- python312Packages.unsloth
- python312Packages.unsloth-zoo
- python312Packages.unsloth-zoo.dist
- python312Packages.unsloth.dist
- vllm (python312Packages.vllm)
- vllm.dist (python312Packages.vllm.dist)
- python312Packages.vqgan-jax
- python312Packages.vqgan-jax.dist
- python312Packages.waymax
- python312Packages.waymax.dist
- python313Packages.anndata
- python313Packages.anndata.dist
- python313Packages.array-api-compat
- python313Packages.array-api-compat.dist
- python313Packages.augmax
- python313Packages.augmax.dist
- python313Packages.blackjax
- python313Packages.blackjax.dist
- python313Packages.chex
- python313Packages.chex.dist
- python313Packages.equinox
- python313Packages.equinox.dist
- python313Packages.flowmc
- python313Packages.flowmc.dist
- python313Packages.jax
- python313Packages.jax-cuda12-pjrt
- python313Packages.jax-cuda12-plugin
- python313Packages.jax.dist
- python313Packages.jaxlib (python313Packages.jaxlib-bin)
- python313Packages.jaxlib.dist (python313Packages.jaxlib-bin.dist)
- python313Packages.jaxopt
- python313Packages.jaxopt.dist
- python313Packages.jmp
- python313Packages.jmp.dist
- python313Packages.lineax
- python313Packages.lineax.dist
- python313Packages.mujoco-mjx
- python313Packages.mujoco-mjx.dist
- python313Packages.nifty8
- python313Packages.nifty8.dist
- python313Packages.optax
- python313Packages.optax.dist
- python313Packages.optax.testsout
- python313Packages.optimistix
- python313Packages.optimistix.dist
- python313Packages.orbax-checkpoint
- python313Packages.orbax-checkpoint.dist
- python313Packages.paramax
- python313Packages.paramax.dist
- python313Packages.pyvers
- python313Packages.pyvers.dist
- python313Packages.scanpy
- python313Packages.scanpy.dist
- python313Packages.tensordict
- python313Packages.tensordict.dist
- python313Packages.tinygrad
- python313Packages.tinygrad.dist
- python313Packages.treescope
- python313Packages.treescope.dist

---

Error logs: `x86_64-linux`

python312Packages.cleanlab
<pre>ERROR tests/datalab/test_issue_finder.py::TestIssueFinder::test_underperforming_group_availability_issue_1065[keys=['pred_probs', 'features', 'cluster_ids'] -> available] - AssertionError
ERROR tests/datalab/test_issue_finder.py::TestIssueFinder::test_underperforming_group_availability_issue_1065[keys=['pred_probs', 'knn_graph', 'cluster_ids'] -> available] - AssertionError
ERROR tests/datalab/test_issue_finder.py::TestIssueFinder::test_underperforming_group_availability_issue_1065[keys=['pred_probs', 'features', 'knn_graph', 'cluster_ids'] -> available] - AssertionError
ERROR tests/datalab/test_issue_finder.py::TestIssueFinder::test_underperforming_group_availability_issue_1065[keys=['pred_probs'] -> unavailable] - AssertionError
ERROR tests/datalab/test_issue_finder.py::TestIssueFinder::test_get_available_issue_types - AssertionError
ERROR tests/datalab/test_issue_finder.py::TestIssueFinder::test_find_issues - AssertionError
ERROR tests/datalab/test_issue_finder.py::TestIssueFinder::test_validate_issue_types_dict - AssertionError
ERROR tests/datalab/test_issue_finder.py::TestRegressionIssueFinder::test_get_available_issue_types - AssertionError
ERROR tests/datalab/test_report.py::TestReporter::test_init - AssertionError
ERROR tests/datalab/test_report.py::TestReporter::test_report - AssertionError
ERROR tests/datalab/test_report.py::TestReporter::test_get_report[True] - AssertionError
ERROR tests/datalab/test_report.py::TestReporter::test_get_report[False] - AssertionError
ERROR tests/datalab/test_report.py::TestReporter::test_show_all_issues[True-Here is a lab summary\n\nfoo report\n\n\nbar report] - AssertionError
ERROR tests/datalab/test_report.py::TestReporter::test_show_all_issues[False-Here is a lab summary\n\nfoo report] - AssertionError
ERROR tests/datalab/test_report.py::TestReporter::test_summary_with_score - AssertionError
ERROR tests/datalab/test_report.py::TestReporter::test_summary_without_score - AssertionError
ERROR tests/spurious_correlation/test_spurious_correlation.py::TestImagelabReporterAdapter::test_report[dark] - AssertionError
ERROR tests/spurious_correlation/test_spurious_correlation.py::TestImagelabReporterAdapter::test_report[odd_aspect_ratio] - AssertionError
ERROR tests/spurious_correlation/test_spurious_correlation.py::TestImagelabReporterAdapter::test_report[identity] - AssertionError
= 151 failed, 652 passed, 15 deselected, 2 xfailed, 26968 warnings, 233 errors in 578.79s (0:09:38) =</pre>
