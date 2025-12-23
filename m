From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.jax: 0.8.1 -> 0.8.2
Date: Tue, 23 Dec 2025 15:05:56 +0000
Message-ID: <472927.c3686957675@nixpkgs.nixlore.dev>
In-Reply-To: <472927@nixpkgs.nixlore.dev>
References: <472927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472927#issuecomment-3686957675
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 472927`
Commit: `abf8702578753f71e0fa8fb53ca3937c7ef0ecae`

---
### `x86_64-linux`

  :x: 142 packages failed to build:

- minari (python313Packages.minari)
- minari.dist (python313Packages.minari.dist)
- python312Packages.ale-py
- python312Packages.ale-py.dist
- python312Packages.anndata
- python312Packages.anndata.dist
- python312Packages.array-api-compat
- python312Packages.array-api-compat.dist
- python312Packages.blackjax
- python312Packages.blackjax.dist
- python312Packages.brax
- python312Packages.brax.dist
- python312Packages.chex
- python312Packages.chex.dist
- python312Packages.clu
- python312Packages.clu.dist
- python312Packages.dalle-mini
- python312Packages.dalle-mini.dist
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
- python312Packages.jaxopt
- python312Packages.jaxopt.dist
- python312Packages.lerobot
- python312Packages.lerobot.dist
- python312Packages.lineax
- python312Packages.lineax.dist
- python312Packages.minari
- python312Packages.minari.dist
- python312Packages.optax
- python312Packages.optax.dist
- python312Packages.optax.testsout
- python312Packages.optimistix
- python312Packages.optimistix.dist
- python312Packages.orbax-checkpoint
- python312Packages.orbax-checkpoint.dist
- python312Packages.paramax
- python312Packages.paramax.dist
- python312Packages.pettingzoo
- python312Packages.pettingzoo.dist
- python312Packages.scanpy
- python312Packages.scanpy.dist
- python312Packages.scikit-bio
- python312Packages.scikit-bio.dist
- python312Packages.shimmy
- python312Packages.shimmy.dist
- python312Packages.skrl
- python312Packages.skrl.dist
- python312Packages.stable-baselines3
- python312Packages.stable-baselines3.dist
- python312Packages.tianshou
- python312Packages.tianshou.dist
- python312Packages.torchrl
- python312Packages.torchrl.dist
- python312Packages.tyro
- python312Packages.tyro.dist
- python312Packages.unsloth
- python312Packages.unsloth-zoo
- python312Packages.unsloth-zoo.dist
- python312Packages.unsloth.dist
- python312Packages.vmas
- python312Packages.vmas.dist
- python312Packages.vqgan-jax
- python312Packages.vqgan-jax.dist
- python312Packages.waymax
- python312Packages.waymax.dist
- python313Packages.ale-py
- python313Packages.ale-py.dist
- python313Packages.anndata
- python313Packages.anndata.dist
- python313Packages.array-api-compat
- python313Packages.array-api-compat.dist
- python313Packages.blackjax
- python313Packages.blackjax.dist
- python313Packages.brax
- python313Packages.brax.dist
- python313Packages.chex
- python313Packages.chex.dist
- python313Packages.clu
- python313Packages.clu.dist
- python313Packages.dalle-mini
- python313Packages.dalle-mini.dist
- python313Packages.equinox
- python313Packages.equinox.dist
- python313Packages.evosax
- python313Packages.evosax.dist
- python313Packages.flax
- python313Packages.flax.dist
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
- python313Packages.optax
- python313Packages.optax.dist
- python313Packages.optax.testsout
- python313Packages.optimistix
- python313Packages.optimistix.dist
- python313Packages.orbax-checkpoint
- python313Packages.orbax-checkpoint.dist
- python313Packages.paramax
- python313Packages.paramax.dist
- python313Packages.pettingzoo
- python313Packages.pettingzoo.dist
- python313Packages.scanpy
- python313Packages.scanpy.dist
- python313Packages.scikit-bio
- python313Packages.scikit-bio.dist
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

  :white_check_mark: 98 packages built:

- exo
- exo.dist
- python312Packages.augmax
- python312Packages.augmax.dist
- python312Packages.deepface
- python312Packages.deepface.dist
- python312Packages.dm-haiku
- python312Packages.dm-haiku.dist
- python312Packages.dm-sonnet
- python312Packages.dm-sonnet.dist
- python312Packages.edward
- python312Packages.edward.dist
- python312Packages.jax
- python312Packages.jax-cuda12-pjrt
- python312Packages.jax-cuda12-plugin
- python312Packages.jax.dist
- python312Packages.jaxlib (python312Packages.jaxlib-bin)
- python312Packages.jaxlib.dist (python312Packages.jaxlib-bin.dist)
- python312Packages.jmp
- python312Packages.jmp.dist
- python312Packages.keras
- python312Packages.keras.dist
- python312Packages.kserve
- python312Packages.kserve.dist
- python312Packages.mhcflurry
- python312Packages.mhcflurry.dist
- python312Packages.mtcnn
- python312Packages.mtcnn.dist
- python312Packages.mujoco-mjx
- python312Packages.mujoco-mjx.dist
- python312Packages.nifty8
- python312Packages.nifty8.dist
- python312Packages.outlines
- python312Packages.outlines.dist
- python312Packages.pymanopt
- python312Packages.pymanopt.dist
- python312Packages.pyvers
- python312Packages.pyvers.dist
- python312Packages.retinaface
- python312Packages.retinaface.dist
- python312Packages.tensordict
- python312Packages.tensordict.dist
- python312Packages.tensorflow-datasets
- python312Packages.tensorflow-datasets.dist
- python312Packages.tinygrad
- python312Packages.tinygrad.dist
- python312Packages.treescope
- python312Packages.treescope.dist
- vllm (python312Packages.vllm)
- vllm.dist (python312Packages.vllm.dist)
- python313Packages.augmax
- python313Packages.augmax.dist
- python313Packages.deepface
- python313Packages.deepface.dist
- python313Packages.dm-haiku
- python313Packages.dm-haiku.dist
- python313Packages.dm-sonnet
- python313Packages.dm-sonnet.dist
- python313Packages.edward
- python313Packages.edward.dist
- python313Packages.jax
- python313Packages.jax-cuda12-pjrt
- python313Packages.jax-cuda12-plugin
- python313Packages.jax.dist
- python313Packages.jaxlib (python313Packages.jaxlib-bin)
- python313Packages.jaxlib.dist (python313Packages.jaxlib-bin.dist)
- python313Packages.jmp
- python313Packages.jmp.dist
- python313Packages.keras
- python313Packages.keras.dist
- python313Packages.kserve
- python313Packages.kserve.dist
- python313Packages.mhcflurry
- python313Packages.mhcflurry.dist
- python313Packages.mtcnn
- python313Packages.mtcnn.dist
- python313Packages.mujoco-mjx
- python313Packages.mujoco-mjx.dist
- python313Packages.nifty8
- python313Packages.nifty8.dist
- python313Packages.outlines
- python313Packages.outlines.dist
- python313Packages.pymanopt
- python313Packages.pymanopt.dist
- python313Packages.pyvers
- python313Packages.pyvers.dist
- python313Packages.retinaface
- python313Packages.retinaface.dist
- python313Packages.tensordict
- python313Packages.tensordict.dist
- python313Packages.tensorflow-datasets
- python313Packages.tensorflow-datasets.dist
- python313Packages.tinygrad
- python313Packages.tinygrad.dist
- python313Packages.treescope
- python313Packages.treescope.dist
- python313Packages.vllm
- python313Packages.vllm.dist

---
### `aarch64-linux`

  :x: 130 packages failed to build:

- minari (python313Packages.minari)
- minari.dist (python313Packages.minari.dist)
- python312Packages.ale-py
- python312Packages.ale-py.dist
- python312Packages.anndata
- python312Packages.anndata.dist
- python312Packages.array-api-compat
- python312Packages.array-api-compat.dist
- python312Packages.blackjax
- python312Packages.blackjax.dist
- python312Packages.brax
- python312Packages.brax.dist
- python312Packages.chex
- python312Packages.chex.dist
- python312Packages.dalle-mini
- python312Packages.dalle-mini.dist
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
- python312Packages.jaxopt
- python312Packages.jaxopt.dist
- python312Packages.lerobot
- python312Packages.lerobot.dist
- python312Packages.lineax
- python312Packages.lineax.dist
- python312Packages.minari
- python312Packages.minari.dist
- python312Packages.optax
- python312Packages.optax.dist
- python312Packages.optax.testsout
- python312Packages.optimistix
- python312Packages.optimistix.dist
- python312Packages.orbax-checkpoint
- python312Packages.orbax-checkpoint.dist
- python312Packages.paramax
- python312Packages.paramax.dist
- python312Packages.pettingzoo
- python312Packages.pettingzoo.dist
- python312Packages.scikit-bio
- python312Packages.scikit-bio.dist
- python312Packages.shimmy
- python312Packages.shimmy.dist
- python312Packages.skrl
- python312Packages.skrl.dist
- python312Packages.stable-baselines3
- python312Packages.stable-baselines3.dist
- python312Packages.tianshou
- python312Packages.tianshou.dist
- python312Packages.tyro
- python312Packages.tyro.dist
- python312Packages.unsloth
- python312Packages.unsloth-zoo
- python312Packages.unsloth-zoo.dist
- python312Packages.unsloth.dist
- python312Packages.vmas
- python312Packages.vmas.dist
- python312Packages.vqgan-jax
- python312Packages.vqgan-jax.dist
- python312Packages.waymax
- python312Packages.waymax.dist
- python313Packages.ale-py
- python313Packages.ale-py.dist
- python313Packages.anndata
- python313Packages.anndata.dist
- python313Packages.array-api-compat
- python313Packages.array-api-compat.dist
- python313Packages.blackjax
- python313Packages.blackjax.dist
- python313Packages.brax
- python313Packages.brax.dist
- python313Packages.chex
- python313Packages.chex.dist
- python313Packages.dalle-mini
- python313Packages.dalle-mini.dist
- python313Packages.equinox
- python313Packages.equinox.dist
- python313Packages.evosax
- python313Packages.evosax.dist
- python313Packages.flax
- python313Packages.flax.dist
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
- python313Packages.optax
- python313Packages.optax.dist
- python313Packages.optax.testsout
- python313Packages.optimistix
- python313Packages.optimistix.dist
- python313Packages.orbax-checkpoint
- python313Packages.orbax-checkpoint.dist
- python313Packages.paramax
- python313Packages.paramax.dist
- python313Packages.pettingzoo
- python313Packages.pettingzoo.dist
- python313Packages.scikit-bio
- python313Packages.scikit-bio.dist
- python313Packages.shimmy
- python313Packages.shimmy.dist
- python313Packages.skrl
- python313Packages.skrl.dist
- python313Packages.stable-baselines3
- python313Packages.stable-baselines3.dist
- python313Packages.tianshou
- python313Packages.tianshou.dist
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

  :white_check_mark: 76 packages built:

- python312Packages.augmax
- python312Packages.augmax.dist
- python312Packages.deepface
- python312Packages.deepface.dist
- python312Packages.dm-haiku
- python312Packages.dm-haiku.dist
- python312Packages.edward
- python312Packages.edward.dist
- python312Packages.jax
- python312Packages.jax-cuda12-pjrt
- python312Packages.jax-cuda12-plugin
- python312Packages.jax.dist
- python312Packages.jaxlib (python312Packages.jaxlib-bin)
- python312Packages.jaxlib.dist (python312Packages.jaxlib-bin.dist)
- python312Packages.jmp
- python312Packages.jmp.dist
- python312Packages.keras
- python312Packages.keras.dist
- python312Packages.mhcflurry
- python312Packages.mhcflurry.dist
- python312Packages.mtcnn
- python312Packages.mtcnn.dist
- python312Packages.mujoco-mjx
- python312Packages.mujoco-mjx.dist
- python312Packages.nifty8
- python312Packages.nifty8.dist
- python312Packages.outlines
- python312Packages.outlines.dist
- python312Packages.pymanopt
- python312Packages.pymanopt.dist
- python312Packages.pyvers
- python312Packages.pyvers.dist
- python312Packages.retinaface
- python312Packages.retinaface.dist
- python312Packages.tensordict
- python312Packages.tensordict.dist
- python312Packages.treescope
- python312Packages.treescope.dist
- python313Packages.augmax
- python313Packages.augmax.dist
- python313Packages.deepface
- python313Packages.deepface.dist
- python313Packages.dm-haiku
- python313Packages.dm-haiku.dist
- python313Packages.edward
- python313Packages.edward.dist
- python313Packages.jax
- python313Packages.jax-cuda12-pjrt
- python313Packages.jax-cuda12-plugin
- python313Packages.jax.dist
- python313Packages.jaxlib (python313Packages.jaxlib-bin)
- python313Packages.jaxlib.dist (python313Packages.jaxlib-bin.dist)
- python313Packages.jmp
- python313Packages.jmp.dist
- python313Packages.keras
- python313Packages.keras.dist
- python313Packages.mhcflurry
- python313Packages.mhcflurry.dist
- python313Packages.mtcnn
- python313Packages.mtcnn.dist
- python313Packages.mujoco-mjx
- python313Packages.mujoco-mjx.dist
- python313Packages.nifty8
- python313Packages.nifty8.dist
- python313Packages.outlines
- python313Packages.outlines.dist
- python313Packages.pymanopt
- python313Packages.pymanopt.dist
- python313Packages.pyvers
- python313Packages.pyvers.dist
- python313Packages.retinaface
- python313Packages.retinaface.dist
- python313Packages.tensordict
- python313Packages.tensordict.dist
- python313Packages.treescope
- python313Packages.treescope.dist

---
### `aarch64-darwin`

  :x: 54 packages failed to build:

- python312Packages.anndata
- python312Packages.anndata.dist
- python312Packages.array-api-compat
- python312Packages.array-api-compat.dist
- python312Packages.blackjax
- python312Packages.blackjax.dist
- python312Packages.chex
- python312Packages.chex.dist
- python312Packages.equinox
- python312Packages.equinox.dist
- python312Packages.flowmc
- python312Packages.flowmc.dist
- python312Packages.jaxopt
- python312Packages.jaxopt.dist
- python312Packages.lineax
- python312Packages.lineax.dist
- python312Packages.optax
- python312Packages.optax.dist
- python312Packages.optax.testsout
- python312Packages.optimistix
- python312Packages.optimistix.dist
- python312Packages.orbax-checkpoint
- python312Packages.orbax-checkpoint.dist
- python312Packages.paramax
- python312Packages.paramax.dist
- python312Packages.scikit-bio
- python312Packages.scikit-bio.dist
- python313Packages.anndata
- python313Packages.anndata.dist
- python313Packages.array-api-compat
- python313Packages.array-api-compat.dist
- python313Packages.blackjax
- python313Packages.blackjax.dist
- python313Packages.chex
- python313Packages.chex.dist
- python313Packages.equinox
- python313Packages.equinox.dist
- python313Packages.flowmc
- python313Packages.flowmc.dist
- python313Packages.jaxopt
- python313Packages.jaxopt.dist
- python313Packages.lineax
- python313Packages.lineax.dist
- python313Packages.optax
- python313Packages.optax.dist
- python313Packages.optax.testsout
- python313Packages.optimistix
- python313Packages.optimistix.dist
- python313Packages.orbax-checkpoint
- python313Packages.orbax-checkpoint.dist
- python313Packages.paramax
- python313Packages.paramax.dist
- python313Packages.scikit-bio
- python313Packages.scikit-bio.dist

  :white_check_mark: 48 packages built:

- minari (python313Packages.minari)
- minari.dist (python313Packages.minari.dist)
- python312Packages.augmax
- python312Packages.augmax.dist
- python312Packages.dm-haiku
- python312Packages.dm-haiku.dist
- python312Packages.jax
- python312Packages.jax.dist
- python312Packages.jaxlib (python312Packages.jaxlib-bin)
- python312Packages.jaxlib.dist (python312Packages.jaxlib-bin.dist)
- python312Packages.jmp
- python312Packages.jmp.dist
- python312Packages.minari
- python312Packages.minari.dist
- python312Packages.nifty8
- python312Packages.nifty8.dist
- python312Packages.outlines
- python312Packages.outlines.dist
- python312Packages.pymanopt
- python312Packages.pymanopt.dist
- python312Packages.pyvers
- python312Packages.pyvers.dist
- python312Packages.tensordict
- python312Packages.tensordict.dist
- python312Packages.treescope
- python312Packages.treescope.dist
- python313Packages.augmax
- python313Packages.augmax.dist
- python313Packages.dm-haiku
- python313Packages.dm-haiku.dist
- python313Packages.jax
- python313Packages.jax.dist
- python313Packages.jaxlib (python313Packages.jaxlib-bin)
- python313Packages.jaxlib.dist (python313Packages.jaxlib-bin.dist)
- python313Packages.jmp
- python313Packages.jmp.dist
- python313Packages.nifty8
- python313Packages.nifty8.dist
- python313Packages.outlines
- python313Packages.outlines.dist
- python313Packages.pymanopt
- python313Packages.pymanopt.dist
- python313Packages.pyvers
- python313Packages.pyvers.dist
- python313Packages.tensordict
- python313Packages.tensordict.dist
- python313Packages.treescope
- python313Packages.treescope.dist

---

Error logs: `x86_64-linux`

python312Packages.array-api-compat
<pre>=========================== short test summary info ============================
FAILED tests/test_jax.py::test_device_jit[&lt;lambda&gt;0] - AttributeError: DynamicJaxprTracer has no attribute device. Did you mean: &#x27;devices&#x27;?
--------------------
For simplicity, JAX has removed its internal frames from the traceback of the following exception. Set JAX_TRACEBACK_FILTERING=off to include these.
FAILED tests/test_jax.py::test_device_jit[&lt;lambda&gt;1] - AttributeError: DynamicJaxprTracer has no attribute device. Did you mean: &#x27;devices&#x27;?
--------------------
For simplicity, JAX has removed its internal frames from the traceback of the following exception. Set JAX_TRACEBACK_FILTERING=off to include these.
FAILED tests/test_jax.py::test_device_jit[&lt;lambda&gt;2] - AttributeError: DynamicJaxprTracer has no attribute device. Did you mean: &#x27;devices&#x27;?
--------------------
For simplicity, JAX has removed its internal frames from the traceback of the following exception. Set JAX_TRACEBACK_FILTERING=off to include these.
FAILED tests/test_jax.py::test_device_jit[&lt;lambda&gt;3] - AttributeError: DynamicJaxprTracer has no attribute device. Did you mean: &#x27;devices&#x27;?
--------------------
For simplicity, JAX has removed its internal frames from the traceback of the following exception. Set JAX_TRACEBACK_FILTERING=off to include these.
FAILED tests/test_jax.py::test_device_jit[&lt;lambda&gt;4] - AttributeError: DynamicJaxprTracer has no attribute device. Did you mean: &#x27;devices&#x27;?
--------------------
For simplicity, JAX has removed its internal frames from the traceback of the following exception. Set JAX_TRACEBACK_FILTERING=off to include these.
FAILED tests/test_jax.py::test_device_jit[&lt;lambda&gt;5] - AttributeError: DynamicJaxprTracer has no attribute device. Did you mean: &#x27;devices&#x27;?
--------------------
For simplicity, JAX has removed its internal frames from the traceback of the following exception. Set JAX_TRACEBACK_FILTERING=off to include these.
= 6 failed, 354 passed, 48 skipped, 71 deselected, 2 xfailed, 1 xpassed, 21 warnings in 14.79s =</pre>

python312Packages.chex
<pre>&gt;         raise exception_type(error_msg)
E         AssertionError: [Chex] Assertion assert_tree_is_sharded failed: Tree leaf &#x27;a&#x27; is not sharded (devices={CpuDevice(id=0)}).
E         Tree leaf &#x27;b&#x27; is not sharded (devices={CpuDevice(id=0)}).

chex/_src/asserts_internal.py:197: AssertionError
=============================== warnings summary ===============================
chex/_src/asserts_chexify_test.py::AssertsChexifyTestSuite::test_log_abs_fn_jitted_main
  /build/source/chex/_src/asserts_chexify_test.py:404: DeprecationWarning: jax.device_put_replicated is deprecated; use jax.device_put instead.
    (x_pos, x_with_neg) = jax.device_put_replicated((x_pos, x_with_neg),

chex/_src/asserts_test.py::TreeAssertionsTest::test_assert_tree_is_on_device
  /build/source/chex/_src/asserts.py:1061: DeprecationWarning: jax.sharding.PmapSharding is deprecated; use jax.sharding.NamedSharding instead.
    if isinstance(x.sharding, jax.sharding.PmapSharding):

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED chex/_src/asserts_test.py::TreeAssertionsTest::test_assert_tree_is_on_device - AssertionError: AssertionError not raised
FAILED chex/_src/asserts_test.py::TreeAssertionsTest::test_assert_tree_is_on_host - AssertionError: &quot;\[Chex\]\ [\s\S]*sharded arrays are disallowed&quot; does not m...
FAILED chex/_src/asserts_test.py::TreeAssertionsTest::test_assert_tree_is_sharded - AssertionError: [Chex] Assertion assert_tree_is_sharded failed: Tree leaf &#x27;...
======= 3 failed, 582 passed, 85 skipped, 2 warnings in 75.76s (0:01:15) =======</pre>

python313Packages.array-api-compat
<pre>=========================== short test summary info ============================
FAILED tests/test_jax.py::test_device_jit[&lt;lambda&gt;0] - AttributeError: DynamicJaxprTracer has no attribute device. Did you mean: &#x27;devices&#x27;?
--------------------
For simplicity, JAX has removed its internal frames from the traceback of the following exception. Set JAX_TRACEBACK_FILTERING=off to include these.
FAILED tests/test_jax.py::test_device_jit[&lt;lambda&gt;1] - AttributeError: DynamicJaxprTracer has no attribute device. Did you mean: &#x27;devices&#x27;?
--------------------
For simplicity, JAX has removed its internal frames from the traceback of the following exception. Set JAX_TRACEBACK_FILTERING=off to include these.
FAILED tests/test_jax.py::test_device_jit[&lt;lambda&gt;2] - AttributeError: DynamicJaxprTracer has no attribute device. Did you mean: &#x27;devices&#x27;?
--------------------
For simplicity, JAX has removed its internal frames from the traceback of the following exception. Set JAX_TRACEBACK_FILTERING=off to include these.
FAILED tests/test_jax.py::test_device_jit[&lt;lambda&gt;3] - AttributeError: DynamicJaxprTracer has no attribute device. Did you mean: &#x27;devices&#x27;?
--------------------
For simplicity, JAX has removed its internal frames from the traceback of the following exception. Set JAX_TRACEBACK_FILTERING=off to include these.
FAILED tests/test_jax.py::test_device_jit[&lt;lambda&gt;4] - AttributeError: DynamicJaxprTracer has no attribute device. Did you mean: &#x27;devices&#x27;?
--------------------
For simplicity, JAX has removed its internal frames from the traceback of the following exception. Set JAX_TRACEBACK_FILTERING=off to include these.
FAILED tests/test_jax.py::test_device_jit[&lt;lambda&gt;5] - AttributeError: DynamicJaxprTracer has no attribute device. Did you mean: &#x27;devices&#x27;?
--------------------
For simplicity, JAX has removed its internal frames from the traceback of the following exception. Set JAX_TRACEBACK_FILTERING=off to include these.
= 6 failed, 354 passed, 48 skipped, 71 deselected, 2 xfailed, 1 xpassed, 21 warnings in 13.84s =</pre>

python313Packages.chex
<pre>&gt;         raise exception_type(error_msg)
E         AssertionError: [Chex] Assertion assert_tree_is_sharded failed: Tree leaf &#x27;a&#x27; is not sharded (devices={CpuDevice(id=0)}).
E         Tree leaf &#x27;b&#x27; is not sharded (devices={CpuDevice(id=0)}).

chex/_src/asserts_internal.py:197: AssertionError
=============================== warnings summary ===============================
chex/_src/asserts_chexify_test.py::AssertsChexifyTestSuite::test_log_abs_fn_jitted_main
  /build/source/chex/_src/asserts_chexify_test.py:404: DeprecationWarning: jax.device_put_replicated is deprecated; use jax.device_put instead.
    (x_pos, x_with_neg) = jax.device_put_replicated((x_pos, x_with_neg),

chex/_src/asserts_test.py::TreeAssertionsTest::test_assert_tree_is_on_device
  /build/source/chex/_src/asserts.py:1061: DeprecationWarning: jax.sharding.PmapSharding is deprecated; use jax.sharding.NamedSharding instead.
    if isinstance(x.sharding, jax.sharding.PmapSharding):

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED chex/_src/asserts_test.py::TreeAssertionsTest::test_assert_tree_is_on_device - AssertionError: AssertionError not raised
FAILED chex/_src/asserts_test.py::TreeAssertionsTest::test_assert_tree_is_on_host - AssertionError: &quot;\[Chex\]\ [\s\S]*sharded arrays are disallowed&quot; does not m...
FAILED chex/_src/asserts_test.py::TreeAssertionsTest::test_assert_tree_is_sharded - AssertionError: [Chex] Assertion assert_tree_is_sharded failed: Tree leaf &#x27;...
======= 3 failed, 582 passed, 85 skipped, 2 warnings in 74.50s (0:01:14) =======</pre>

---

Error logs: `aarch64-linux`

python312Packages.array-api-compat
<pre>=========================== short test summary info ============================
FAILED tests/test_jax.py::test_device_jit[&lt;lambda&gt;0] - AttributeError: DynamicJaxprTracer has no attribute device. Did you mean: &#x27;devices&#x27;?
--------------------
For simplicity, JAX has removed its internal frames from the traceback of the following exception. Set JAX_TRACEBACK_FILTERING=off to include these.
FAILED tests/test_jax.py::test_device_jit[&lt;lambda&gt;1] - AttributeError: DynamicJaxprTracer has no attribute device. Did you mean: &#x27;devices&#x27;?
--------------------
For simplicity, JAX has removed its internal frames from the traceback of the following exception. Set JAX_TRACEBACK_FILTERING=off to include these.
FAILED tests/test_jax.py::test_device_jit[&lt;lambda&gt;2] - AttributeError: DynamicJaxprTracer has no attribute device. Did you mean: &#x27;devices&#x27;?
--------------------
For simplicity, JAX has removed its internal frames from the traceback of the following exception. Set JAX_TRACEBACK_FILTERING=off to include these.
FAILED tests/test_jax.py::test_device_jit[&lt;lambda&gt;3] - AttributeError: DynamicJaxprTracer has no attribute device. Did you mean: &#x27;devices&#x27;?
--------------------
For simplicity, JAX has removed its internal frames from the traceback of the following exception. Set JAX_TRACEBACK_FILTERING=off to include these.
FAILED tests/test_jax.py::test_device_jit[&lt;lambda&gt;4] - AttributeError: DynamicJaxprTracer has no attribute device. Did you mean: &#x27;devices&#x27;?
--------------------
For simplicity, JAX has removed its internal frames from the traceback of the following exception. Set JAX_TRACEBACK_FILTERING=off to include these.
FAILED tests/test_jax.py::test_device_jit[&lt;lambda&gt;5] - AttributeError: DynamicJaxprTracer has no attribute device. Did you mean: &#x27;devices&#x27;?
--------------------
For simplicity, JAX has removed its internal frames from the traceback of the following exception. Set JAX_TRACEBACK_FILTERING=off to include these.
= 6 failed, 354 passed, 48 skipped, 71 deselected, 2 xfailed, 1 xpassed, 21 warnings in 19.40s =</pre>

python312Packages.chex
<pre>&gt;         raise exception_type(error_msg)
E         AssertionError: [Chex] Assertion assert_tree_is_sharded failed: Tree leaf &#x27;a&#x27; is not sharded (devices={CpuDevice(id=0)}).
E         Tree leaf &#x27;b&#x27; is not sharded (devices={CpuDevice(id=0)}).

chex/_src/asserts_internal.py:197: AssertionError
=============================== warnings summary ===============================
chex/_src/asserts_chexify_test.py::AssertsChexifyTestSuite::test_log_abs_fn_jitted_main
  /build/source/chex/_src/asserts_chexify_test.py:404: DeprecationWarning: jax.device_put_replicated is deprecated; use jax.device_put instead.
    (x_pos, x_with_neg) = jax.device_put_replicated((x_pos, x_with_neg),

chex/_src/asserts_test.py::TreeAssertionsTest::test_assert_tree_is_on_device
  /build/source/chex/_src/asserts.py:1061: DeprecationWarning: jax.sharding.PmapSharding is deprecated; use jax.sharding.NamedSharding instead.
    if isinstance(x.sharding, jax.sharding.PmapSharding):

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED chex/_src/asserts_test.py::TreeAssertionsTest::test_assert_tree_is_on_device - AssertionError: AssertionError not raised
FAILED chex/_src/asserts_test.py::TreeAssertionsTest::test_assert_tree_is_on_host - AssertionError: &quot;\[Chex\]\ [\s\S]*sharded arrays are disallowed&quot; does not m...
FAILED chex/_src/asserts_test.py::TreeAssertionsTest::test_assert_tree_is_sharded - AssertionError: [Chex] Assertion assert_tree_is_sharded failed: Tree leaf &#x27;...
====== 3 failed, 582 passed, 85 skipped, 2 warnings in 103.60s (0:01:43) =======</pre>

python313Packages.array-api-compat
<pre>=========================== short test summary info ============================
FAILED tests/test_jax.py::test_device_jit[&lt;lambda&gt;0] - AttributeError: DynamicJaxprTracer has no attribute device. Did you mean: &#x27;devices&#x27;?
--------------------
For simplicity, JAX has removed its internal frames from the traceback of the following exception. Set JAX_TRACEBACK_FILTERING=off to include these.
FAILED tests/test_jax.py::test_device_jit[&lt;lambda&gt;1] - AttributeError: DynamicJaxprTracer has no attribute device. Did you mean: &#x27;devices&#x27;?
--------------------
For simplicity, JAX has removed its internal frames from the traceback of the following exception. Set JAX_TRACEBACK_FILTERING=off to include these.
FAILED tests/test_jax.py::test_device_jit[&lt;lambda&gt;2] - AttributeError: DynamicJaxprTracer has no attribute device. Did you mean: &#x27;devices&#x27;?
--------------------
For simplicity, JAX has removed its internal frames from the traceback of the following exception. Set JAX_TRACEBACK_FILTERING=off to include these.
FAILED tests/test_jax.py::test_device_jit[&lt;lambda&gt;3] - AttributeError: DynamicJaxprTracer has no attribute device. Did you mean: &#x27;devices&#x27;?
--------------------
For simplicity, JAX has removed its internal frames from the traceback of the following exception. Set JAX_TRACEBACK_FILTERING=off to include these.
FAILED tests/test_jax.py::test_device_jit[&lt;lambda&gt;4] - AttributeError: DynamicJaxprTracer has no attribute device. Did you mean: &#x27;devices&#x27;?
--------------------
For simplicity, JAX has removed its internal frames from the traceback of the following exception. Set JAX_TRACEBACK_FILTERING=off to include these.
FAILED tests/test_jax.py::test_device_jit[&lt;lambda&gt;5] - AttributeError: DynamicJaxprTracer has no attribute device. Did you mean: &#x27;devices&#x27;?
--------------------
For simplicity, JAX has removed its internal frames from the traceback of the following exception. Set JAX_TRACEBACK_FILTERING=off to include these.
= 6 failed, 354 passed, 48 skipped, 71 deselected, 2 xfailed, 1 xpassed, 21 warnings in 18.10s =</pre>

python313Packages.chex
<pre>&gt;         raise exception_type(error_msg)
E         AssertionError: [Chex] Assertion assert_tree_is_sharded failed: Tree leaf &#x27;a&#x27; is not sharded (devices={CpuDevice(id=0)}).
E         Tree leaf &#x27;b&#x27; is not sharded (devices={CpuDevice(id=0)}).

chex/_src/asserts_internal.py:197: AssertionError
=============================== warnings summary ===============================
chex/_src/asserts_chexify_test.py::AssertsChexifyTestSuite::test_log_abs_fn_jitted_main
  /build/source/chex/_src/asserts_chexify_test.py:404: DeprecationWarning: jax.device_put_replicated is deprecated; use jax.device_put instead.
    (x_pos, x_with_neg) = jax.device_put_replicated((x_pos, x_with_neg),

chex/_src/asserts_test.py::TreeAssertionsTest::test_assert_tree_is_on_device
  /build/source/chex/_src/asserts.py:1061: DeprecationWarning: jax.sharding.PmapSharding is deprecated; use jax.sharding.NamedSharding instead.
    if isinstance(x.sharding, jax.sharding.PmapSharding):

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED chex/_src/asserts_test.py::TreeAssertionsTest::test_assert_tree_is_on_device - AssertionError: AssertionError not raised
FAILED chex/_src/asserts_test.py::TreeAssertionsTest::test_assert_tree_is_on_host - AssertionError: &quot;\[Chex\]\ [\s\S]*sharded arrays are disallowed&quot; does not m...
FAILED chex/_src/asserts_test.py::TreeAssertionsTest::test_assert_tree_is_sharded - AssertionError: [Chex] Assertion assert_tree_is_sharded failed: Tree leaf &#x27;...
====== 3 failed, 582 passed, 85 skipped, 2 warnings in 103.67s (0:01:43) =======</pre>

---

Error logs: `aarch64-darwin`

python312Packages.array-api-compat
<pre>=========================== short test summary info ============================
FAILED tests/test_jax.py::test_device_jit[&lt;lambda&gt;0] - AttributeError: DynamicJaxprTracer has no attribute device. Did you mean: &#x27;devices&#x27;?
--------------------
For simplicity, JAX has removed its internal frames from the traceback of the following exception. Set JAX_TRACEBACK_FILTERING=off to include these.
FAILED tests/test_jax.py::test_device_jit[&lt;lambda&gt;1] - AttributeError: DynamicJaxprTracer has no attribute device. Did you mean: &#x27;devices&#x27;?
--------------------
For simplicity, JAX has removed its internal frames from the traceback of the following exception. Set JAX_TRACEBACK_FILTERING=off to include these.
FAILED tests/test_jax.py::test_device_jit[&lt;lambda&gt;2] - AttributeError: DynamicJaxprTracer has no attribute device. Did you mean: &#x27;devices&#x27;?
--------------------
For simplicity, JAX has removed its internal frames from the traceback of the following exception. Set JAX_TRACEBACK_FILTERING=off to include these.
FAILED tests/test_jax.py::test_device_jit[&lt;lambda&gt;3] - AttributeError: DynamicJaxprTracer has no attribute device. Did you mean: &#x27;devices&#x27;?
--------------------
For simplicity, JAX has removed its internal frames from the traceback of the following exception. Set JAX_TRACEBACK_FILTERING=off to include these.
FAILED tests/test_jax.py::test_device_jit[&lt;lambda&gt;4] - AttributeError: DynamicJaxprTracer has no attribute device. Did you mean: &#x27;devices&#x27;?
--------------------
For simplicity, JAX has removed its internal frames from the traceback of the following exception. Set JAX_TRACEBACK_FILTERING=off to include these.
FAILED tests/test_jax.py::test_device_jit[&lt;lambda&gt;5] - AttributeError: DynamicJaxprTracer has no attribute device. Did you mean: &#x27;devices&#x27;?
--------------------
For simplicity, JAX has removed its internal frames from the traceback of the following exception. Set JAX_TRACEBACK_FILTERING=off to include these.
= 6 failed, 354 passed, 48 skipped, 71 deselected, 2 xfailed, 1 xpassed, 21 warnings in 30.25s =</pre>

python312Packages.chex
<pre>&gt;         raise exception_type(error_msg)
E         AssertionError: [Chex] Assertion assert_tree_is_sharded failed: Tree leaf &#x27;a&#x27; is not sharded (devices={CpuDevice(id=0)}).
E         Tree leaf &#x27;b&#x27; is not sharded (devices={CpuDevice(id=0)}).

chex/_src/asserts_internal.py:197: AssertionError
=============================== warnings summary ===============================
chex/_src/asserts_chexify_test.py::AssertsChexifyTestSuite::test_log_abs_fn_jitted_main
  /nix/var/nix/builds/nix-98672-3487225521/source/chex/_src/asserts_chexify_test.py:404: DeprecationWarning: jax.device_put_replicated is deprecated; use jax.device_put instead.
    (x_pos, x_with_neg) = jax.device_put_replicated((x_pos, x_with_neg),

chex/_src/asserts_test.py::TreeAssertionsTest::test_assert_tree_is_on_device
  /nix/var/nix/builds/nix-98672-3487225521/source/chex/_src/asserts.py:1061: DeprecationWarning: jax.sharding.PmapSharding is deprecated; use jax.sharding.NamedSharding instead.
    if isinstance(x.sharding, jax.sharding.PmapSharding):

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED chex/_src/asserts_test.py::TreeAssertionsTest::test_assert_tree_is_on_device - AssertionError: AssertionError not raised
FAILED chex/_src/asserts_test.py::TreeAssertionsTest::test_assert_tree_is_on_host - AssertionError: &quot;\[Chex\]\ [\s\S]*sharded arrays are disallowed&quot; does not m...
FAILED chex/_src/asserts_test.py::TreeAssertionsTest::test_assert_tree_is_sharded - AssertionError: [Chex] Assertion assert_tree_is_sharded failed: Tree leaf &#x27;...
======= 3 failed, 582 passed, 85 skipped, 2 warnings in 77.69s (0:01:17) =======</pre>

python313Packages.array-api-compat
<pre>=========================== short test summary info ============================
FAILED tests/test_jax.py::test_device_jit[&lt;lambda&gt;0] - AttributeError: DynamicJaxprTracer has no attribute device. Did you mean: &#x27;devices&#x27;?
--------------------
For simplicity, JAX has removed its internal frames from the traceback of the following exception. Set JAX_TRACEBACK_FILTERING=off to include these.
FAILED tests/test_jax.py::test_device_jit[&lt;lambda&gt;1] - AttributeError: DynamicJaxprTracer has no attribute device. Did you mean: &#x27;devices&#x27;?
--------------------
For simplicity, JAX has removed its internal frames from the traceback of the following exception. Set JAX_TRACEBACK_FILTERING=off to include these.
FAILED tests/test_jax.py::test_device_jit[&lt;lambda&gt;2] - AttributeError: DynamicJaxprTracer has no attribute device. Did you mean: &#x27;devices&#x27;?
--------------------
For simplicity, JAX has removed its internal frames from the traceback of the following exception. Set JAX_TRACEBACK_FILTERING=off to include these.
FAILED tests/test_jax.py::test_device_jit[&lt;lambda&gt;3] - AttributeError: DynamicJaxprTracer has no attribute device. Did you mean: &#x27;devices&#x27;?
--------------------
For simplicity, JAX has removed its internal frames from the traceback of the following exception. Set JAX_TRACEBACK_FILTERING=off to include these.
FAILED tests/test_jax.py::test_device_jit[&lt;lambda&gt;4] - AttributeError: DynamicJaxprTracer has no attribute device. Did you mean: &#x27;devices&#x27;?
--------------------
For simplicity, JAX has removed its internal frames from the traceback of the following exception. Set JAX_TRACEBACK_FILTERING=off to include these.
FAILED tests/test_jax.py::test_device_jit[&lt;lambda&gt;5] - AttributeError: DynamicJaxprTracer has no attribute device. Did you mean: &#x27;devices&#x27;?
--------------------
For simplicity, JAX has removed its internal frames from the traceback of the following exception. Set JAX_TRACEBACK_FILTERING=off to include these.
= 6 failed, 354 passed, 48 skipped, 71 deselected, 2 xfailed, 1 xpassed, 21 warnings in 27.18s =</pre>

python313Packages.chex
<pre>&gt;         raise exception_type(error_msg)
E         AssertionError: [Chex] Assertion assert_tree_is_sharded failed: Tree leaf &#x27;a&#x27; is not sharded (devices={CpuDevice(id=0)}).
E         Tree leaf &#x27;b&#x27; is not sharded (devices={CpuDevice(id=0)}).

chex/_src/asserts_internal.py:197: AssertionError
=============================== warnings summary ===============================
chex/_src/asserts_chexify_test.py::AssertsChexifyTestSuite::test_log_abs_fn_jitted_main
  /nix/var/nix/builds/nix-99873-867004376/source/chex/_src/asserts_chexify_test.py:404: DeprecationWarning: jax.device_put_replicated is deprecated; use jax.device_put instead.
    (x_pos, x_with_neg) = jax.device_put_replicated((x_pos, x_with_neg),

chex/_src/asserts_test.py::TreeAssertionsTest::test_assert_tree_is_on_device
  /nix/var/nix/builds/nix-99873-867004376/source/chex/_src/asserts.py:1061: DeprecationWarning: jax.sharding.PmapSharding is deprecated; use jax.sharding.NamedSharding instead.
    if isinstance(x.sharding, jax.sharding.PmapSharding):

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED chex/_src/asserts_test.py::TreeAssertionsTest::test_assert_tree_is_on_device - AssertionError: AssertionError not raised
FAILED chex/_src/asserts_test.py::TreeAssertionsTest::test_assert_tree_is_on_host - AssertionError: &quot;\[Chex\]\ [\s\S]*sharded arrays are disallowed&quot; does not m...
FAILED chex/_src/asserts_test.py::TreeAssertionsTest::test_assert_tree_is_sharded - AssertionError: [Chex] Assertion assert_tree_is_sharded failed: Tree leaf &#x27;...
======= 3 failed, 582 passed, 85 skipped, 2 warnings in 74.74s (0:01:14) =======</pre>
