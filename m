From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.google-cloud-*: unpin protobuf
Date: Thu, 12 Mar 2026 06:31:51 +0000
Message-ID: <498976.c4044321450@nixpkgs.nixlore.dev>
In-Reply-To: <498976@nixpkgs.nixlore.dev>
References: <498976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498976#issuecomment-4044321450
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 498976`
Commit: `f50118f282fe996ce39415fc2da04d9efc902ffb`

---
### `x86_64-linux`

  :x: 80 packages failed to build:

- alpaca
- convertx
- lacus
- lacus.dist
- markitdown-mcp
- markitdown-mcp.dist
- minari (python313Packages.minari)
- minari.dist (python313Packages.minari.dist)
- newelle
- python313Packages.ale-py
- python313Packages.ale-py.dist
- python313Packages.arviz
- python313Packages.arviz.dist
- python313Packages.bambi
- python313Packages.bambi.dist
- python313Packages.brax
- python313Packages.brax.dist
- python313Packages.clu
- python313Packages.clu.dist
- python313Packages.corner
- python313Packages.corner.dist
- python313Packages.distrax
- python313Packages.distrax.dist
- python313Packages.dm-sonnet
- python313Packages.dm-sonnet.dist
- python313Packages.gymnasium
- python313Packages.gymnasium.dist
- python313Packages.lacuscore
- python313Packages.lacuscore.dist
- python313Packages.lerobot
- python313Packages.lerobot.dist
- python313Packages.markitdown
- python313Packages.markitdown.dist
- python313Packages.nutpie
- python313Packages.nutpie.dist
- python313Packages.pettingzoo
- python313Packages.pettingzoo.dist
- python313Packages.pymc
- python313Packages.pymc.dist
- python313Packages.pypasser
- python313Packages.pypasser.dist
- python313Packages.rlax
- python313Packages.rlax.dist
- python313Packages.shimmy
- python313Packages.shimmy.dist
- python313Packages.skrl
- python313Packages.skrl.dist
- python313Packages.speechrecognition
- python313Packages.speechrecognition.dist
- python313Packages.stable-baselines3
- python313Packages.stable-baselines3.dist
- python313Packages.tami4edgeapi
- python313Packages.tami4edgeapi.dist
- python313Packages.tianshou
- python313Packages.tianshou.dist
- python313Packages.torchrl
- python313Packages.torchrl.dist
- python313Packages.torchtitan
- python313Packages.torchtitan.dist
- python313Packages.unsloth
- python313Packages.unsloth-zoo
- python313Packages.unsloth-zoo.dist
- python313Packages.unsloth.dist
- python313Packages.vmas
- python313Packages.vmas.dist
- python313Packages.vqgan-jax
- python313Packages.vqgan-jax.dist
- python314Packages.lacuscore
- python314Packages.lacuscore.dist
- python314Packages.markitdown
- python314Packages.markitdown.dist
- python314Packages.orbax-checkpoint
- python314Packages.orbax-checkpoint.dist
- python314Packages.pypasser
- python314Packages.pypasser.dist
- python314Packages.speechrecognition
- python314Packages.speechrecognition.dist
- python314Packages.tami4edgeapi
- python314Packages.tami4edgeapi.dist
- tests.home-assistant-component-tests.tami4

  :white_check_mark: 82 packages built:

- glitchtip
- luminaut
- luminaut.dist
- python313Packages.deepface
- python313Packages.deepface.dist
- python313Packages.edward
- python313Packages.edward.dist
- python313Packages.evosax
- python313Packages.evosax.dist
- python313Packages.flax
- python313Packages.flax.dist
- python313Packages.flowjax
- python313Packages.flowjax.dist
- python313Packages.google-cloud-access-context-manager
- python313Packages.google-cloud-access-context-manager.dist
- python313Packages.google-cloud-appengine-logging
- python313Packages.google-cloud-appengine-logging.dist
- python313Packages.google-cloud-asset
- python313Packages.google-cloud-asset.dist
- python313Packages.google-cloud-audit-log
- python313Packages.google-cloud-audit-log.dist
- python313Packages.google-cloud-automl
- python313Packages.google-cloud-automl.dist
- python313Packages.google-cloud-error-reporting
- python313Packages.google-cloud-error-reporting.dist
- python313Packages.google-cloud-logging
- python313Packages.google-cloud-logging.dist
- python313Packages.google-cloud-org-policy
- python313Packages.google-cloud-org-policy.dist
- python313Packages.google-cloud-os-config
- python313Packages.google-cloud-os-config.dist
- python313Packages.google-cloud-run
- python313Packages.google-cloud-run.dist
- python313Packages.google-cloud-speech
- python313Packages.google-cloud-speech.dist
- python313Packages.google-cloud-texttospeech
- python313Packages.google-cloud-texttospeech.dist
- python313Packages.keras
- python313Packages.keras.dist
- python313Packages.mhcflurry
- python313Packages.mhcflurry.dist
- python313Packages.mtcnn
- python313Packages.mtcnn.dist
- python313Packages.numpyro
- python313Packages.numpyro.dist
- python313Packages.orbax-checkpoint
- python313Packages.orbax-checkpoint.dist
- python313Packages.pytensor
- python313Packages.pytensor.dist
- python313Packages.retinaface
- python313Packages.retinaface.dist
- python313Packages.tensorflow-probability
- python313Packages.tensorflow-probability.dist
- python313Packages.tyro
- python313Packages.tyro.dist
- python313Packages.waymax
- python313Packages.waymax.dist
- python314Packages.google-cloud-access-context-manager
- python314Packages.google-cloud-access-context-manager.dist
- python314Packages.google-cloud-appengine-logging
- python314Packages.google-cloud-appengine-logging.dist
- python314Packages.google-cloud-asset
- python314Packages.google-cloud-asset.dist
- python314Packages.google-cloud-audit-log
- python314Packages.google-cloud-audit-log.dist
- python314Packages.google-cloud-automl
- python314Packages.google-cloud-automl.dist
- python314Packages.google-cloud-error-reporting
- python314Packages.google-cloud-error-reporting.dist
- python314Packages.google-cloud-logging
- python314Packages.google-cloud-logging.dist
- python314Packages.google-cloud-org-policy
- python314Packages.google-cloud-org-policy.dist
- python314Packages.google-cloud-os-config
- python314Packages.google-cloud-os-config.dist
- python314Packages.google-cloud-run
- python314Packages.google-cloud-run.dist
- python314Packages.google-cloud-speech
- python314Packages.google-cloud-speech.dist
- python314Packages.google-cloud-texttospeech
- python314Packages.google-cloud-texttospeech.dist
- tests.home-assistant-component-tests.google_cloud

---

Error logs: `x86_64-linux`

python313Packages.distrax
<pre>distrax/_src/utils/conversion_test.py::AsFloatArrayTest::test_on_invalid_array5
  /build/source/distrax/_src/utils/conversion_test.py:175: UserWarning: Explicitly requested dtype complex128 requested in zeros is not available, and will be truncated to dtype complex64. To enable more dtypes, set the jax_enable_x64 configuration option or the JAX_ENABLE_X64 shell environment variable. See https://github.com/jax-ml/jax#current-gotchas for more.
    x = jnp.zeros([], dtype)

distrax/_src/distributions/von_mises_test.py::VonMisesTest::test_von_mises_log_survival
  /build/source/distrax/_src/distributions/von_mises_test.py:329: RuntimeWarning: divide by zero encountered in log
    np.testing.assert_allclose(np.log(surv), logsurv, atol=1e-4, rtol=1e-4)

distrax/_src/utils/math_test.py::MathTest::test_multiply_no_nan_grads
  /build/source/distrax/_src/utils/math.py:75: DeprecationWarning: jax.core.get_aval is deprecated; use jax.typeof instead.
    primal_aval = jax_core.get_aval(primal_out)

distrax/_src/distributions/von_mises_test.py::VonMisesTest::test_von_mises_log_cdf
  /build/source/distrax/_src/distributions/von_mises_test.py:320: RuntimeWarning: divide by zero encountered in log
    np.testing.assert_allclose(np.log(cdf), logcdf, atol=1e-4, rtol=1e-4)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED distrax/_src/bijectors/diag_plus_low_rank_linear_test.py::DiagPlusLowRankLinearTest::test_raises_on_invalid_input_shape - execnet.gateway_base.DumpError: can&#x27;t serialize &lt;class &#x27;method&#x27;&gt;
=== 1 failed, 5714 passed, 1025 skipped, 2743 warnings in 1015.75s (0:16:55) ===</pre>

python314Packages.orbax-checkpoint
<pre>FAILED orbax/checkpoint/experimental/v1/_src/layout/safetensors_layout_test.py::SafetensorsLayoutTest::test_invalid_safetensors_checkpoint_orbax - RuntimeError: Timeout should be used inside a task
FAILED orbax/checkpoint/experimental/v1/_src/layout/registry_test.py::PyTreeCheckpointableResolutionTest::test_v12 - RuntimeError: Timeout should be used inside a task
FAILED orbax/checkpoint/experimental/v1/_src/layout/registry_test.py::PyTreeCheckpointableResolutionTest::test_v0_checkpoint_path - RuntimeError: Timeout should be used inside a task
FAILED orbax/checkpoint/experimental/v1/_src/layout/registry_test.py::PyTreeCheckpointableResolutionTest::test_v11 - RuntimeError: Timeout should be used inside a task
FAILED orbax/checkpoint/experimental/v1/_src/layout/registry_test.py::PyTreeCheckpointableResolutionTest::test_v1_direct_path - RuntimeError: Timeout should be used inside a task
FAILED orbax/checkpoint/experimental/v1/_src/layout/registry_test.py::PyTreeCheckpointableResolutionTest::test_v1_checkpoint_path_missing_pytree_metadata - RuntimeError: Timeout should be used inside a task
FAILED orbax/checkpoint/experimental/v1/_src/layout/safetensors_layout_test.py::SafetensorsLayoutTest::test_load_safetensors_checkpoint0 - RuntimeError: Timeout should be used inside a task
FAILED orbax/checkpoint/experimental/v1/_src/layout/safetensors_layout_test.py::SafetensorsLayoutTest::test_load_safetensors_checkpoint2 - RuntimeError: Timeout should be used inside a task
FAILED orbax/checkpoint/experimental/v1/_src/layout/registry_test.py::PyTreeCheckpointableResolutionTest::test_v1_missing_indicator_file - RuntimeError: Timeout should be used inside a task
FAILED orbax/checkpoint/experimental/v1/_src/layout/safetensors_layout_test.py::SafetensorsLayoutTest::test_load_safetensors_checkpoint5 - RuntimeError: Timeout should be used inside a task
FAILED orbax/checkpoint/experimental/v1/_src/layout/safetensors_layout_test.py::SafetensorsLayoutTest::test_load_fails_with_incomplete_dtypes - RuntimeError: Timeout should be used inside a task
FAILED orbax/checkpoint/experimental/v1/_src/layout/safetensors_layout_test.py::SafetensorsLayoutTest::test_load_safetensors_checkpoint1 - RuntimeError: Timeout should be used inside a task
FAILED orbax/checkpoint/experimental/v1/_src/layout/safetensors_layout_test.py::SafetensorsLayoutTest::test_load_safetensors_checkpoint3 - RuntimeError: Timeout should be used inside a task
FAILED orbax/checkpoint/experimental/v1/_src/layout/safetensors_layout_test.py::SafetensorsLayoutTest::test_load_safetensors_checkpoint6 - RuntimeError: Timeout should be used inside a task
FAILED orbax/checkpoint/experimental/v1/_src/layout/safetensors_layout_test.py::SafetensorsLayoutTest::test_metadata - RuntimeError: Timeout should be used inside a task
FAILED orbax/checkpoint/experimental/v1/_src/layout/safetensors_layout_test.py::SafetensorsLayoutTest::test_load_safetensors_checkpoint4 - RuntimeError: Timeout should be used inside a task
FAILED orbax/checkpoint/experimental/v1/_src/layout/safetensors_layout_test.py::SafetensorsLayoutTest::test_valid_safetensors_checkpoint - RuntimeError: Timeout should be used inside a task
FAILED orbax/checkpoint/experimental/v1/_src/layout/safetensors_layout_test.py::SafetensorsLayoutTest::test_validate_fails_not_file - RuntimeError: Timeout should be used inside a task
FAILED orbax/checkpoint/experimental/v1/_src/layout/safetensors_layout_test.py::SafetensorsLayoutTest::test_validate_fails_wrong_suffix - RuntimeError: Timeout should be used inside a task
==== 56 failed, 758 passed, 45 skipped, 11310 warnings in 111.21s (0:01:51) ====</pre>
