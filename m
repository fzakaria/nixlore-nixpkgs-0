From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] python3Packages.jax: 0.8.2 -> 0.9.2
Date: Sun, 15 Feb 2026 00:42:47 +0000
Message-ID: <482118.c3902899441@nixpkgs.nixlore.dev>
In-Reply-To: <482118@nixpkgs.nixlore.dev>
References: <482118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482118#issuecomment-3902899441
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 482118`
Commit: `1e8dfa2533899cd48da6440282a3200a086f6bf1`

---
### `x86_64-linux`

  :x: 86 packages failed to build:

- minari (python313Packages.minari)
- minari.dist (python313Packages.minari.dist)
- python313Packages.ale-py
- python313Packages.ale-py.dist
- python313Packages.arviz
- python313Packages.arviz.dist
- python313Packages.bambi
- python313Packages.bambi.dist
- python313Packages.blackjax
- python313Packages.blackjax.dist
- python313Packages.brax
- python313Packages.brax.dist
- python313Packages.clu
- python313Packages.clu.dist
- python313Packages.corner
- python313Packages.corner.dist
- python313Packages.dalle-mini
- python313Packages.dalle-mini.dist
- python313Packages.equinox
- python313Packages.equinox.dist
- python313Packages.evosax
- python313Packages.evosax.dist
- python313Packages.flax
- python313Packages.flax.dist
- python313Packages.flowjax
- python313Packages.flowjax.dist
- python313Packages.flowmc
- python313Packages.flowmc.dist
- python313Packages.gymnasium
- python313Packages.gymnasium.dist
- python313Packages.jaxopt
- python313Packages.jaxopt.dist
- python313Packages.lerobot
- python313Packages.lerobot.dist
- python313Packages.lineax
- python313Packages.lineax.dist
- python313Packages.numpyro
- python313Packages.numpyro.dist
- python313Packages.nutpie
- python313Packages.nutpie.dist
- python313Packages.optimistix
- python313Packages.optimistix.dist
- python313Packages.paramax
- python313Packages.paramax.dist
- python313Packages.pettingzoo
- python313Packages.pettingzoo.dist
- python313Packages.pymc
- python313Packages.pymc.dist
- python313Packages.shimmy
- python313Packages.shimmy.dist
- python313Packages.skrl
- python313Packages.skrl.dist
- python313Packages.stable-baselines3
- python313Packages.stable-baselines3.dist
- python313Packages.tianshou
- python313Packages.tianshou.dist
- python313Packages.torchrl
- python313Packages.torchrl.dist
- python313Packages.tyro
- python313Packages.tyro.dist
- python313Packages.unsloth
- python313Packages.unsloth-zoo
- python313Packages.unsloth-zoo.dist
- python313Packages.unsloth.dist
- python313Packages.vmas
- python313Packages.vmas.dist
- python313Packages.vqgan-jax
- python313Packages.vqgan-jax.dist
- python313Packages.waymax
- python313Packages.waymax.dist
- python314Packages.blackjax
- python314Packages.blackjax.dist
- python314Packages.equinox
- python314Packages.equinox.dist
- python314Packages.flowmc
- python314Packages.flowmc.dist
- python314Packages.jaxopt
- python314Packages.jaxopt.dist
- python314Packages.lineax
- python314Packages.lineax.dist
- python314Packages.optimistix
- python314Packages.optimistix.dist
- python314Packages.orbax-checkpoint
- python314Packages.orbax-checkpoint.dist
- python314Packages.paramax
- python314Packages.paramax.dist

  :white_check_mark: 132 packages built:

- python313Packages.anndata
- python313Packages.anndata.dist
- python313Packages.array-api-compat
- python313Packages.array-api-compat.dist
- python313Packages.augmax
- python313Packages.augmax.dist
- python313Packages.ax-platform
- python313Packages.ax-platform.dist
- python313Packages.botorch
- python313Packages.botorch.dist
- python313Packages.chex
- python313Packages.chex.dist
- python313Packages.deepface
- python313Packages.deepface.dist
- python313Packages.distrax
- python313Packages.distrax.dist
- python313Packages.dm-haiku
- python313Packages.dm-haiku.dist
- python313Packages.dm-sonnet
- python313Packages.dm-sonnet.dist
- python313Packages.edward
- python313Packages.edward.dist
- python313Packages.flaxlib
- python313Packages.flaxlib.dist
- python313Packages.gpytorch
- python313Packages.gpytorch.dist
- python313Packages.jax
- python313Packages.jax-cuda12-pjrt
- python313Packages.jax-cuda12-plugin
- python313Packages.jax.dist
- python313Packages.jaxlib (python313Packages.jaxlib-bin)
- python313Packages.jaxlib.dist (python313Packages.jaxlib-bin.dist)
- python313Packages.jaxtyping
- python313Packages.jaxtyping.dist
- python313Packages.jmp
- python313Packages.jmp.dist
- python313Packages.keras
- python313Packages.keras.dist
- python313Packages.kserve
- python313Packages.kserve.dist
- python313Packages.linear-operator
- python313Packages.linear-operator.dist
- python313Packages.mhcflurry
- python313Packages.mhcflurry.dist
- python313Packages.mtcnn
- python313Packages.mtcnn.dist
- python313Packages.mujoco-mjx
- python313Packages.mujoco-mjx.dist
- python313Packages.nifty8
- python313Packages.nifty8.dist
- python313Packages.optax
- python313Packages.optax.dist
- python313Packages.optax.testsout
- python313Packages.optuna-dashboard
- python313Packages.optuna-dashboard.dist
- python313Packages.orbax-checkpoint
- python313Packages.orbax-checkpoint.dist
- python313Packages.orbax-export
- python313Packages.orbax-export.dist
- python313Packages.outlines
- python313Packages.outlines.dist
- python313Packages.pymanopt
- python313Packages.pymanopt.dist
- python313Packages.pytensor
- python313Packages.pytensor.dist
- python313Packages.pyvers
- python313Packages.pyvers.dist
- python313Packages.retinaface
- python313Packages.retinaface.dist
- python313Packages.rlax
- python313Packages.rlax.dist
- python313Packages.scanpy
- python313Packages.scanpy.dist
- python313Packages.scikit-bio
- python313Packages.scikit-bio.dist
- python313Packages.syne-tune
- python313Packages.syne-tune.dist
- python313Packages.tensordict
- python313Packages.tensordict.dist
- python313Packages.tensorflow-datasets
- python313Packages.tensorflow-datasets.dist
- python313Packages.tensorflow-probability
- python313Packages.tensorflow-probability.dist
- python313Packages.treescope
- python313Packages.treescope.dist
- vllm (python313Packages.vllm)
- vllm.dist (python313Packages.vllm.dist)
- python314Packages.anndata
- python314Packages.anndata.dist
- python314Packages.array-api-compat
- python314Packages.array-api-compat.dist
- python314Packages.augmax
- python314Packages.augmax.dist
- python314Packages.botorch
- python314Packages.botorch.dist
- python314Packages.chex
- python314Packages.chex.dist
- python314Packages.dm-haiku
- python314Packages.dm-haiku.dist
- python314Packages.flaxlib
- python314Packages.flaxlib.dist
- python314Packages.gpytorch
- python314Packages.gpytorch.dist
- python314Packages.jax
- python314Packages.jax-cuda12-pjrt
- python314Packages.jax-cuda12-plugin
- python314Packages.jax.dist
- python314Packages.jaxlib (python314Packages.jaxlib-bin)
- python314Packages.jaxlib.dist (python314Packages.jaxlib-bin.dist)
- python314Packages.jaxtyping
- python314Packages.jaxtyping.dist
- python314Packages.jmp
- python314Packages.jmp.dist
- python314Packages.linear-operator
- python314Packages.linear-operator.dist
- python314Packages.mujoco-mjx
- python314Packages.mujoco-mjx.dist
- python314Packages.nifty8
- python314Packages.nifty8.dist
- python314Packages.optax
- python314Packages.optax.dist
- python314Packages.optax.testsout
- python314Packages.pyvers
- python314Packages.pyvers.dist
- python314Packages.scanpy
- python314Packages.scanpy.dist
- python314Packages.scikit-bio
- python314Packages.scikit-bio.dist
- python314Packages.tensordict
- python314Packages.tensordict.dist
- python314Packages.treescope
- python314Packages.treescope.dist

---

Error logs: `x86_64-linux`

python313Packages.equinox
<pre>                # we can skip this particular size, because it&#x27;s just a one-off thing

&gt;           assert ratio &lt; 1.25, f&quot;Non-linear scaling detected: ratio={ratio:.2f}&quot;
E           AssertionError: Non-linear scaling detected: ratio=1.67
E           assert 1.6702239129310716 &lt; 1.25

tests/test_while_loop.py:542: AssertionError
----------------------------- Captured stdout call -----------------------------
stop_gradient_perturb_val (False, False, False, (False, True))
stop_gradient_perturb_val (False, False, False, (False, True))
stop_gradient_perturb_val (False, False, False, (False, True))
stop_gradient_perturb_val (False, False, False, (False, True))
stop_gradient_perturb_val (False, False, False, (False, True))
stop_gradient_perturb_val (False, False, False, (False, True))
stop_gradient_perturb_val (False, False, False, (False, True))
=========================== short test summary info ============================
FAILED tests/test_module.py::test_jax_transform_warn - Failed: DID NOT WARN. No warnings of type (&lt;class &#x27;Warning&#x27;&gt;,) were emitted.
FAILED tests/test_while_loop.py::test_speed_buffer_while[False] - AssertionError: Non-linear scaling detected: ratio=1.75
FAILED tests/test_while_loop.py::test_speed_buffer_while[True] - AssertionError: Non-linear scaling detected: ratio=1.67
============= 3 failed, 455 passed, 1 skipped in 60.78s (0:01:00) ==============</pre>

python313Packages.flax
<pre>/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/python3.13/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/jax_utils_test.py:23: in &lt;module&gt;
    import chex
E   ModuleNotFoundError: No module named &#x27;chex&#x27;
__________________ ERROR collecting tests/linen/linen_test.py __________________
ImportError while importing test module &#x27;/build/source/tests/linen/linen_test.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/python3.13/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/linen/linen_test.py:22: in &lt;module&gt;
    import chex
E   ModuleNotFoundError: No module named &#x27;chex&#x27;
=========================== short test summary info ============================
ERROR tests/jax_utils_test.py
ERROR tests/linen/linen_test.py
================= 2402 passed, 10 skipped, 2 errors in 43.22s ==================</pre>

python313Packages.jaxopt
<pre>    res = osp.optimize.minimize(scipy_fun, jnp_to_onp(init_params, self.dtype),

tests/scipy_wrappers_test.py::ScipyRootFindingTest::test_broyden
  /nix/store/j248yicp1xynishh0j5h58zmaldflvvq-python3.13-scipy-1.16.3/lib/python3.13/site-packages/scipy/optimize/_root.py:262: RuntimeWarning: Method broyden1 does not use the jacobian (jac).
    _warn_jac_unused(jac, method)

tests/loss_test.py::LossTest::test_multiclass_logistic_loss
tests/loss_test.py::LossTest::test_multiclass_sparsemax_loss
  /nix/store/qswdcnrry6m65bfx9fbg2jz36rd0lcfn-python3.13-jax-0.9.0.1/lib/python3.13/site-packages/jax/_src/ops/scatter.py:104: FutureWarning: scatter inputs have incompatible types: cannot safely cast value from dtype=float32 to dtype=int32 with jax_numpy_dtype_promotion=standard. In future JAX releases this will result in an error.
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/lbfgs_test.py::LbfgsTest::test_correct_dtypes0 - AttributeError: jax.experimental.enable_x64 was removed in JAX v0.9.0; use ...
FAILED tests/lbfgs_test.py::LbfgsTest::test_correct_dtypes1 - AttributeError: jax.experimental.enable_x64 was removed in JAX v0.9.0; use ...
FAILED tests/lbfgsb_test.py::LbfgsbTest::test_correct_dtypes0 - AttributeError: jax.experimental.enable_x64 was removed in JAX v0.9.0; use ...
FAILED tests/lbfgsb_test.py::LbfgsbTest::test_correct_dtypes1 - AttributeError: jax.experimental.enable_x64 was removed in JAX v0.9.0; use ...
FAILED tests/zoom_linesearch_test.py::ZoomLinesearchTest::test_correct_dtypes1 - AttributeError: jax.experimental.enable_x64 was removed in JAX v0.9.0; use ...
FAILED tests/zoom_linesearch_test.py::ZoomLinesearchTest::test_correct_dtypes0 - AttributeError: jax.experimental.enable_x64 was removed in JAX v0.9.0; use ...
=========== 6 failed, 538 passed, 6 skipped, 358 warnings in 50.36s ============</pre>

python314Packages.equinox
<pre>                jax.vmap,
                jax.value_and_grad,
                jax.jacfwd,
                jax.jacrev,
                jax.hessian,
                jax.custom_jvp,
                jax.custom_vjp,
                jax.checkpoint,  # pyright: ignore
                jax.pmap,
            ):
&gt;               with pytest.warns(
                    match=&quot;Possibly assigning a JAX-transformed callable as an attribute&quot;
                ):
E               Failed: DID NOT WARN. No warnings of type (&lt;class &#x27;Warning&#x27;&gt;,) were emitted.
E                Emitted warnings: [].

tests/test_module.py:885: Failed
=========================== short test summary info ============================
FAILED tests/test_module.py::test_jax_transform_warn - Failed: DID NOT WARN. No warnings of type (&lt;class &#x27;Warning&#x27;&gt;,) were emitted.
================== 1 failed, 457 passed, 1 skipped in 46.39s ===================</pre>

python314Packages.jaxopt
<pre>  /nix/store/5car6jmx57p3l6q69a6wf9r9z01c4q3v-python3.14-jax-0.9.0.1/lib/python3.14/site-packages/jax/_src/ops/scatter.py:104: FutureWarning: scatter inputs have incompatible types: cannot safely cast value from dtype=float32 to dtype=int32 with jax_numpy_dtype_promotion=standard. In future JAX releases this will result in an error.
    warnings.warn(

tests/scipy_wrappers_test.py::ScipyRootFindingTest::test_broyden
  /nix/store/h9zfvrz9shx85i086cvvm4laig2j9kvs-python3.14-scipy-1.16.3/lib/python3.14/site-packages/scipy/optimize/_root.py:262: RuntimeWarning: Method broyden1 does not use the jacobian (jac).
    _warn_jac_unused(jac, method)

tests/scipy_wrappers_test.py::ScipyMinimizeTest::test_no_njev2
  /build/source/jaxopt/_src/scipy_wrappers.py:341: OptimizeWarning: Unknown solver options: maxiter
    res = osp.optimize.minimize(scipy_fun, jnp_to_onp(init_params, self.dtype),

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/lbfgsb_test.py::LbfgsbTest::test_correct_dtypes1 - AttributeError: jax.experimental.enable_x64 was removed in JAX v0.9.0; use ...
FAILED tests/lbfgs_test.py::LbfgsTest::test_correct_dtypes0 - AttributeError: jax.experimental.enable_x64 was removed in JAX v0.9.0; use ...
FAILED tests/lbfgsb_test.py::LbfgsbTest::test_correct_dtypes0 - AttributeError: jax.experimental.enable_x64 was removed in JAX v0.9.0; use ...
FAILED tests/lbfgs_test.py::LbfgsTest::test_correct_dtypes1 - AttributeError: jax.experimental.enable_x64 was removed in JAX v0.9.0; use ...
FAILED tests/zoom_linesearch_test.py::ZoomLinesearchTest::test_correct_dtypes1 - AttributeError: jax.experimental.enable_x64 was removed in JAX v0.9.0; use ...
FAILED tests/zoom_linesearch_test.py::ZoomLinesearchTest::test_correct_dtypes0 - AttributeError: jax.experimental.enable_x64 was removed in JAX v0.9.0; use ...
=========== 6 failed, 538 passed, 6 skipped, 358 warnings in 42.45s ============</pre>

python314Packages.orbax-checkpoint
<pre>FAILED orbax/checkpoint/experimental/v1/_src/layout/registry_test.py::PyTreeCheckpointableResolutionTest::test_v0_direct_path - RuntimeError: Timeout should be used inside a task
FAILED orbax/checkpoint/experimental/v1/_src/layout/safetensors_layout_test.py::SafetensorsLayoutTest::test_load_safetensors_checkpoint4 - RuntimeError: Timeout should be used inside a task
FAILED orbax/checkpoint/experimental/v1/_src/layout/safetensors_layout_test.py::SafetensorsLayoutTest::test_load_safetensors_checkpoint5 - RuntimeError: Timeout should be used inside a task
FAILED orbax/checkpoint/experimental/v1/_src/layout/registry_test.py::PyTreeCheckpointableResolutionTest::test_v02 - RuntimeError: Timeout should be used inside a task
FAILED orbax/checkpoint/experimental/v1/_src/layout/registry_test.py::PyTreeCheckpointableResolutionTest::test_v10 - RuntimeError: Timeout should be used inside a task
FAILED orbax/checkpoint/experimental/v1/_src/layout/registry_test.py::PyTreeCheckpointableResolutionTest::test_v12 - RuntimeError: Timeout should be used inside a task
FAILED orbax/checkpoint/experimental/v1/_src/layout/registry_test.py::PyTreeCheckpointableResolutionTest::test_v1_missing_indicator_file - RuntimeError: Timeout should be used inside a task
FAILED orbax/checkpoint/experimental/v1/_src/layout/registry_test.py::PyTreeCheckpointableResolutionTest::test_v0_checkpoint_path - RuntimeError: Timeout should be used inside a task
FAILED orbax/checkpoint/experimental/v1/_src/layout/registry_test.py::PyTreeCheckpointableResolutionTest::test_v11 - RuntimeError: Timeout should be used inside a task
FAILED orbax/checkpoint/experimental/v1/_src/layout/registry_test.py::PyTreeCheckpointableResolutionTest::test_v1_checkpoint_path_missing_pytree_metadata - RuntimeError: Timeout should be used inside a task
FAILED orbax/checkpoint/experimental/v1/_src/layout/registry_test.py::PyTreeCheckpointableResolutionTest::test_v01 - RuntimeError: Timeout should be used inside a task
FAILED orbax/checkpoint/experimental/v1/_src/layout/registry_test.py::PyTreeCheckpointableResolutionTest::test_v0_checkpoint_path_missing_pytree_metadata - RuntimeError: Timeout should be used inside a task
FAILED orbax/checkpoint/experimental/v1/_src/layout/orbax_layout_test.py::OrbaxLayoutTest::test_invalid_orbax_checkpoint - RuntimeError: Timeout should be used inside a task
FAILED orbax/checkpoint/experimental/v1/_src/path/async_utils_test.py::AsyncUtilsTest::test_async_mkdir - RuntimeError: Timeout should be used inside a task
FAILED orbax/checkpoint/experimental/v1/_src/path/async_utils_test.py::AsyncUtilsTest::test_async_mkdir_with_subdirectories - RuntimeError: Timeout should be used inside a task
FAILED orbax/checkpoint/experimental/v1/_src/path/async_utils_test.py::AsyncUtilsTest::test_async_mkdir_with_delayed_wait - RuntimeError: Timeout should be used inside a task
FAILED orbax/checkpoint/experimental/v1/_src/path/async_utils_test.py::AsyncUtilsTest::test_signals - RuntimeError: Timeout should be used inside a task
FAILED orbax/checkpoint/experimental/v1/_src/path/async_utils_test.py::AsyncUtilsTest::test_await_creation_without_create - RuntimeError: Timeout should be used inside a task
FAILED orbax/checkpoint/experimental/v1/_src/path/async_utils_test.py::AsyncUtilsTest::test_async_mkdir_with_no_wait - RuntimeError: Timeout should be used inside a task
========= 54 failed, 851 passed, 45 skipped, 11371 warnings in 17.38s ==========</pre>
