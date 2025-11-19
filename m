From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jax: 0.8.0 -> 0.8.1
Date: Wed, 19 Nov 2025 13:28:44 +0000
Message-ID: <463012.c3552721289@nixpkgs.nixlore.dev>
In-Reply-To: <463012@nixpkgs.nixlore.dev>
References: <463012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463012#issuecomment-3552721289
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 463012`
Commit: `0800ac3939fd79a726b5c6bdd1e66e8b0ef0ca53`

---
### `x86_64-linux`

  :x: 12 packages failed to build:

- python312Packages.dm-sonnet
- python312Packages.dm-sonnet.dist
- python312Packages.lerobot
- python312Packages.lerobot.dist
- python312Packages.tensorflow-datasets
- python312Packages.tensorflow-datasets.dist
- python313Packages.dm-sonnet
- python313Packages.dm-sonnet.dist
- python313Packages.lerobot
- python313Packages.lerobot.dist
- python313Packages.tensorflow-datasets
- python313Packages.tensorflow-datasets.dist

  :white_check_mark: 224 packages built:

- exo
- exo.dist
- minari (python313Packages.minari)
- minari.dist (python313Packages.minari.dist)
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
- python312Packages.scikit-bio
- python312Packages.scikit-bio.dist
- python312Packages.shimmy
- python312Packages.shimmy.dist
- python312Packages.skrl
- python312Packages.skrl.dist
- python312Packages.stable-baselines3
- python312Packages.stable-baselines3.dist
- python312Packages.tensordict
- python312Packages.tensordict.dist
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
- python313Packages.augmax
- python313Packages.augmax.dist
- python313Packages.blackjax
- python313Packages.blackjax.dist
- python313Packages.brax
- python313Packages.brax.dist
- python313Packages.chex
- python313Packages.chex.dist
- python313Packages.dalle-mini
- python313Packages.dalle-mini.dist
- python313Packages.deepface
- python313Packages.deepface.dist
- python313Packages.dm-haiku
- python313Packages.dm-haiku.dist
- python313Packages.edward
- python313Packages.edward.dist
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
- python313Packages.keras
- python313Packages.keras.dist
- python313Packages.kserve
- python313Packages.kserve.dist
- python313Packages.lineax
- python313Packages.lineax.dist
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
- python313Packages.optimistix
- python313Packages.optimistix.dist
- python313Packages.orbax-checkpoint
- python313Packages.orbax-checkpoint.dist
- python313Packages.outlines
- python313Packages.outlines.dist
- python313Packages.paramax
- python313Packages.paramax.dist
- python313Packages.pettingzoo
- python313Packages.pettingzoo.dist
- python313Packages.pymanopt
- python313Packages.pymanopt.dist
- python313Packages.pyvers
- python313Packages.pyvers.dist
- python313Packages.retinaface
- python313Packages.retinaface.dist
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
- python313Packages.tensordict
- python313Packages.tensordict.dist
- python313Packages.tianshou
- python313Packages.tianshou.dist
- python313Packages.tinygrad
- python313Packages.tinygrad.dist
- python313Packages.torchrl
- python313Packages.torchrl.dist
- python313Packages.treescope
- python313Packages.treescope.dist
- python313Packages.tyro
- python313Packages.tyro.dist
- python313Packages.unsloth
- python313Packages.unsloth-zoo
- python313Packages.unsloth-zoo.dist
- python313Packages.unsloth.dist
- python313Packages.vllm
- python313Packages.vllm.dist
- python313Packages.vmas
- python313Packages.vmas.dist
- python313Packages.vqgan-jax
- python313Packages.vqgan-jax.dist
- python313Packages.waymax
- python313Packages.waymax.dist

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python312Packages.lerobot
- python312Packages.lerobot.dist
- python313Packages.lerobot
- python313Packages.lerobot.dist

  :white_check_mark: 202 packages built:

- minari (python313Packages.minari)
- minari.dist (python313Packages.minari.dist)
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
- python312Packages.scikit-bio
- python312Packages.scikit-bio.dist
- python312Packages.shimmy
- python312Packages.shimmy.dist
- python312Packages.skrl
- python312Packages.skrl.dist
- python312Packages.stable-baselines3
- python312Packages.stable-baselines3.dist
- python312Packages.tensordict
- python312Packages.tensordict.dist
- python312Packages.tianshou
- python312Packages.tianshou.dist
- python312Packages.treescope
- python312Packages.treescope.dist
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
- python313Packages.augmax
- python313Packages.augmax.dist
- python313Packages.blackjax
- python313Packages.blackjax.dist
- python313Packages.brax
- python313Packages.brax.dist
- python313Packages.chex
- python313Packages.chex.dist
- python313Packages.dalle-mini
- python313Packages.dalle-mini.dist
- python313Packages.deepface
- python313Packages.deepface.dist
- python313Packages.dm-haiku
- python313Packages.dm-haiku.dist
- python313Packages.edward
- python313Packages.edward.dist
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
- python313Packages.keras
- python313Packages.keras.dist
- python313Packages.lineax
- python313Packages.lineax.dist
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
- python313Packages.optimistix
- python313Packages.optimistix.dist
- python313Packages.orbax-checkpoint
- python313Packages.orbax-checkpoint.dist
- python313Packages.outlines
- python313Packages.outlines.dist
- python313Packages.paramax
- python313Packages.paramax.dist
- python313Packages.pettingzoo
- python313Packages.pettingzoo.dist
- python313Packages.pymanopt
- python313Packages.pymanopt.dist
- python313Packages.pyvers
- python313Packages.pyvers.dist
- python313Packages.retinaface
- python313Packages.retinaface.dist
- python313Packages.scikit-bio
- python313Packages.scikit-bio.dist
- python313Packages.shimmy
- python313Packages.shimmy.dist
- python313Packages.skrl
- python313Packages.skrl.dist
- python313Packages.stable-baselines3
- python313Packages.stable-baselines3.dist
- python313Packages.tensordict
- python313Packages.tensordict.dist
- python313Packages.tianshou
- python313Packages.tianshou.dist
- python313Packages.treescope
- python313Packages.treescope.dist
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

---

Error logs: `x86_64-linux`

python312Packages.tensorflow-datasets
<pre>
tensorflow_datasets/core/utils/error_utils_test.py::test_default_empty_context_stack
  /nix/store/iydanza9mlp4z28w27zsk71gixb0c2l6-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/raises.py:624: PytestWarning: matching against an empty string will *always* pass. If you want to check for an empty message you need to pass &#x27;^$&#x27;. If you don&#x27;t want to match you should pass `None` or leave out the parameter.
    super().__init__(match=match, check=check)

tensorflow_datasets/core/features/image_feature_test.py: 320 warnings
  /build/source/tensorflow_datasets/core/utils/image_utils.py:190: DeprecationWarning: &#x27;mode&#x27; parameter for changing data types is deprecated and will be removed in Pillow 13 (2026-10-15)
    img = PIL_Image.fromarray(ex, mode=mode)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tensorflow_datasets/core/features/image_feature_test.py::ImageFeatureTest::test_images34 - TypeError: Cannot handle this data type: (1, 1, 3), &lt;u2
FAILED tensorflow_datasets/core/features/image_feature_test.py::ImageFeatureTest::test_images35 - TypeError: Cannot handle this data type: (1, 1, 4), &lt;u2
FAILED tensorflow_datasets/core/features/image_feature_test.py::ImageFeatureTest::test_images4 - TypeError: Cannot handle this data type: (1, 1, 3), &lt;u2
FAILED tensorflow_datasets/core/features/image_feature_test.py::ImageFeatureTest::test_images5 - TypeError: Cannot handle this data type: (1, 1, 4), &lt;u2
FAILED tensorflow_datasets/core/features/image_feature_test.py::ImageFeatureTest::test_images10 - TypeError: Cannot handle this data type: (1, 1, 3), &lt;u2
FAILED tensorflow_datasets/core/features/image_feature_test.py::ImageFeatureTest::test_images11 - TypeError: Cannot handle this data type: (1, 1, 4), &lt;u2
FAILED tensorflow_datasets/core/features/image_feature_test.py::ImageFeatureTest::test_images28 - TypeError: Cannot handle this data type: (1, 1, 3), &lt;u2
FAILED tensorflow_datasets/core/features/image_feature_test.py::ImageFeatureTest::test_images29 - TypeError: Cannot handle this data type: (1, 1, 4), &lt;u2
==== 8 failed, 3332 passed, 588 skipped, 501 warnings in 152.25s (0:02:32) =====</pre>

python313Packages.tensorflow-datasets
<pre>
tensorflow_datasets/video/moving_sequence_test.py::MovingSequenceTest::test_images_as_moving_sequence
  /nix/store/ccr9rlxxifrjg7wq7rmlzh304gj517r3-python3.13-gast-0.6.0/lib/python3.13/site-packages/gast/astn.py:20: DeprecationWarning: UnaryOp.__init__ missing 1 required positional argument: &#x27;operand&#x27;. This will become an error in Python 3.15.
    new_node = getattr(to, cls)()

tensorflow_datasets/core/features/image_feature_test.py: 320 warnings
  /build/source/tensorflow_datasets/core/utils/image_utils.py:190: DeprecationWarning: &#x27;mode&#x27; parameter for changing data types is deprecated and will be removed in Pillow 13 (2026-10-15)
    img = PIL_Image.fromarray(ex, mode=mode)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tensorflow_datasets/core/features/image_feature_test.py::ImageFeatureTest::test_images34 - TypeError: Cannot handle this data type: (1, 1, 3), &lt;u2
FAILED tensorflow_datasets/core/features/image_feature_test.py::ImageFeatureTest::test_images35 - TypeError: Cannot handle this data type: (1, 1, 4), &lt;u2
FAILED tensorflow_datasets/core/features/image_feature_test.py::ImageFeatureTest::test_images4 - TypeError: Cannot handle this data type: (1, 1, 3), &lt;u2
FAILED tensorflow_datasets/core/features/image_feature_test.py::ImageFeatureTest::test_images5 - TypeError: Cannot handle this data type: (1, 1, 4), &lt;u2
FAILED tensorflow_datasets/core/features/image_feature_test.py::ImageFeatureTest::test_images10 - TypeError: Cannot handle this data type: (1, 1, 3), &lt;u2
FAILED tensorflow_datasets/core/features/image_feature_test.py::ImageFeatureTest::test_images11 - TypeError: Cannot handle this data type: (1, 1, 4), &lt;u2
FAILED tensorflow_datasets/core/features/image_feature_test.py::ImageFeatureTest::test_images28 - TypeError: Cannot handle this data type: (1, 1, 3), &lt;u2
FAILED tensorflow_datasets/core/features/image_feature_test.py::ImageFeatureTest::test_images29 - TypeError: Cannot handle this data type: (1, 1, 4), &lt;u2
==== 8 failed, 3332 passed, 588 skipped, 773 warnings in 153.00s (0:02:32) =====</pre>
