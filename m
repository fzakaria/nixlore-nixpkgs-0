From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.jax: 0.10.0 -> 0.10.2
Date: Wed, 10 Jun 2026 00:47:06 +0000
Message-ID: <527987.c4665427885@nixpkgs.nixlore.dev>
In-Reply-To: <527987@nixpkgs.nixlore.dev>
References: <527987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527987#issuecomment-4665427885
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 527987`
Commit: `1db3ee25519c792875caf251825d074ab2dfa1f0`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- python313Packages.kserve
- python313Packages.torchrl
- python313Packages.vllm
- vllm

  :x: 38 packages failed to build:

- frigate
- minari (python313Packages.minari)
- python313Packages.ale-py
- python313Packages.bambi
- python313Packages.blackjax
- python313Packages.brax
- python313Packages.cleanlab
- python313Packages.clu
- python313Packages.deepface
- python313Packages.distrax
- python313Packages.dm-sonnet
- python313Packages.edward
- python313Packages.evosax
- python313Packages.flax
- python313Packages.flowjax
- python313Packages.gymnasium
- python313Packages.keras
- python313Packages.lerobot
- python313Packages.mtcnn
- python313Packages.numpyro
- python313Packages.nutpie
- python313Packages.orbax-checkpoint
- python313Packages.orbax-export
- python313Packages.pettingzoo
- python313Packages.pymc
- python313Packages.pytensor
- python313Packages.retinaface
- python313Packages.rlax
- python313Packages.shimmy
- python313Packages.skrl
- python313Packages.stable-baselines3
- python313Packages.tensorflow-probability
- python313Packages.tianshou
- python313Packages.vmas
- python313Packages.vqgan-jax
- python313Packages.waymax
- python314Packages.blackjax
- python314Packages.orbax-checkpoint

  :white_check_mark: 52 packages built:

- python313Packages.anndata
- python313Packages.array-api-compat
- python313Packages.augmax
- python313Packages.chex
- python313Packages.daft
- python313Packages.dm-haiku
- python313Packages.equinox
- python313Packages.flowmc
- python313Packages.jax
- python313Packages.jax-cuda12-pjrt
- python313Packages.jax-cuda12-plugin
- python313Packages.jaxlib (python313Packages.jaxlib-bin)
- python313Packages.jaxopt
- python313Packages.jmp
- python313Packages.lineax
- python313Packages.mujoco-mjx
- python313Packages.nifty8
- python313Packages.optax
- python313Packages.optimistix
- python313Packages.outlines
- python313Packages.paramax
- python313Packages.pymanopt
- python313Packages.pyvers
- python313Packages.scanpy
- python313Packages.scikit-bio
- python313Packages.tensordict
- python313Packages.tensorflow-datasets
- python313Packages.treescope
- python314Packages.anndata
- python314Packages.array-api-compat
- python314Packages.augmax
- python314Packages.chex
- python314Packages.dm-haiku
- python314Packages.equinox
- python314Packages.flowmc
- python314Packages.jax
- python314Packages.jax-cuda12-pjrt
- python314Packages.jax-cuda12-plugin
- python314Packages.jaxlib (python314Packages.jaxlib-bin)
- python314Packages.jaxopt
- python314Packages.jmp
- python314Packages.lineax
- python314Packages.mujoco-mjx
- python314Packages.nifty8
- python314Packages.optax
- python314Packages.optimistix
- python314Packages.paramax
- python314Packages.pyvers
- python314Packages.scanpy
- python314Packages.scikit-bio
- python314Packages.tensordict
- python314Packages.treescope

---
### `aarch64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- python313Packages.torchrl
- python313Packages.vllm
- vllm

  :x: 36 packages failed to build:

- frigate
- minari (python313Packages.minari)
- python313Packages.ale-py
- python313Packages.bambi
- python313Packages.blackjax
- python313Packages.brax
- python313Packages.cleanlab
- python313Packages.deepface
- python313Packages.distrax
- python313Packages.edward
- python313Packages.evosax
- python313Packages.flax
- python313Packages.flowjax
- python313Packages.gymnasium
- python313Packages.keras
- python313Packages.lerobot
- python313Packages.mtcnn
- python313Packages.numpyro
- python313Packages.nutpie
- python313Packages.orbax-checkpoint
- python313Packages.orbax-export
- python313Packages.pettingzoo
- python313Packages.pymc
- python313Packages.pytensor
- python313Packages.retinaface
- python313Packages.rlax
- python313Packages.shimmy
- python313Packages.skrl
- python313Packages.stable-baselines3
- python313Packages.tensorflow-probability
- python313Packages.tianshou
- python313Packages.vmas
- python313Packages.vqgan-jax
- python313Packages.waymax
- python314Packages.blackjax
- python314Packages.orbax-checkpoint

  :white_check_mark: 49 packages built:

- python313Packages.anndata
- python313Packages.array-api-compat
- python313Packages.augmax
- python313Packages.chex
- python313Packages.daft
- python313Packages.dm-haiku
- python313Packages.equinox
- python313Packages.flowmc
- python313Packages.jax
- python313Packages.jax-cuda12-pjrt
- python313Packages.jax-cuda12-plugin
- python313Packages.jaxlib (python313Packages.jaxlib-bin)
- python313Packages.jaxopt
- python313Packages.jmp
- python313Packages.lineax
- python313Packages.mujoco-mjx
- python313Packages.nifty8
- python313Packages.optax
- python313Packages.optimistix
- python313Packages.outlines
- python313Packages.paramax
- python313Packages.pymanopt
- python313Packages.pyvers
- python313Packages.scikit-bio
- python313Packages.tensordict
- python313Packages.treescope
- python314Packages.anndata
- python314Packages.array-api-compat
- python314Packages.augmax
- python314Packages.chex
- python314Packages.dm-haiku
- python314Packages.equinox
- python314Packages.flowmc
- python314Packages.jax
- python314Packages.jax-cuda12-pjrt
- python314Packages.jax-cuda12-plugin
- python314Packages.jaxlib (python314Packages.jaxlib-bin)
- python314Packages.jaxopt
- python314Packages.jmp
- python314Packages.lineax
- python314Packages.mujoco-mjx
- python314Packages.nifty8
- python314Packages.optax
- python314Packages.optimistix
- python314Packages.paramax
- python314Packages.pyvers
- python314Packages.scikit-bio
- python314Packages.tensordict
- python314Packages.treescope

---
### `aarch64-darwin`

  :x: 7 packages failed to build:

- python313Packages.nifty8
- python313Packages.orbax-checkpoint
- python313Packages.orbax-export
- python313Packages.stable-baselines3
- python314Packages.nifty8
- python314Packages.orbax-checkpoint
- python314Packages.stable-baselines3

  :white_check_mark: 46 packages built:

- minari (python313Packages.minari)
- python313Packages.ale-py
- python313Packages.anndata
- python313Packages.array-api-compat
- python313Packages.augmax
- python313Packages.blackjax
- python313Packages.chex
- python313Packages.dm-haiku
- python313Packages.equinox
- python313Packages.flowmc
- python313Packages.jax
- python313Packages.jaxlib (python313Packages.jaxlib-bin)
- python313Packages.jaxopt
- python313Packages.jmp
- python313Packages.lineax
- python313Packages.optax
- python313Packages.optimistix
- python313Packages.outlines
- python313Packages.paramax
- python313Packages.pymanopt
- python313Packages.pyvers
- python313Packages.scikit-bio
- python313Packages.tensordict
- python313Packages.treescope
- python314Packages.ale-py
- python314Packages.anndata
- python314Packages.array-api-compat
- python314Packages.augmax
- python314Packages.blackjax
- python314Packages.chex
- python314Packages.dm-haiku
- python314Packages.equinox
- python314Packages.flowmc
- python314Packages.jax
- python314Packages.jaxlib (python314Packages.jaxlib-bin)
- python314Packages.jaxopt
- python314Packages.jmp
- python314Packages.lineax
- python314Packages.minari
- python314Packages.optax
- python314Packages.optimistix
- python314Packages.paramax
- python314Packages.pyvers
- python314Packages.scikit-bio
- python314Packages.tensordict
- python314Packages.treescope

---

Error logs: `x86_64-linux`

python313Packages.blackjax
<pre>        print(np.mean(scale_samples))
        print(np.mean(coefs_samples))

&gt;       np.testing.assert_allclose(np.mean(scale_samples), 1.0, atol=1e-1)
E       AssertionError:
E       Not equal to tolerance rtol=1e-07, atol=0.1
E
E       Mismatched elements: 1 / 1 (100%)
E       Max absolute difference among violations: 0.56940663
E       Max relative difference among violations: 0.56940663
E        ACTUAL: array(1.569407, dtype=float32)
E        DESIRED: array(1.)

tests/mcmc/test_sampling.py:787: AssertionError
----------------------------- Captured stdout call -----------------------------
1.5694066
2.1976976
=========================== short test summary info ============================
FAILED tests/mcmc/test_sampling.py::LinearRegressionTest::test_laps - AssertionError:
============= 1 failed, 710 passed, 1 skipped in 287.33s (0:04:47) =============</pre>

python313Packages.orbax-checkpoint
<pre>    class TestJsonCheckpointHandler(JsonCheckpointHandler):

../../../nix/store/13bkvgcnplj8hblfn7n23gjqplssca46-python3.13-jax-0.10.1/lib/python3.13/site-packages/jax/_src/pjit.py:430
../../../nix/store/13bkvgcnplj8hblfn7n23gjqplssca46-python3.13-jax-0.10.1/lib/python3.13/site-packages/jax/_src/pjit.py:430
  /nix/store/13bkvgcnplj8hblfn7n23gjqplssca46-python3.13-jax-0.10.1/lib/python3.13/site-packages/jax/_src/pjit.py:430: DeprecationWarning: backend and device argument on jit is deprecated. You can use `jax.device_put(..., jax.local_devices(backend=&quot;cpu&quot;)[0])` on the inputs to the jitted function to get the same behavior.
    jit_info = _parse_jit_arguments(

orbax/checkpoint/test_utils.py:680
  /build/source/checkpoint/orbax/checkpoint/test_utils.py:680: PytestCollectionWarning: cannot collect test class &#x27;TestLimitInFlightBytes&#x27; because it has a __init__ constructor (from: orbax/checkpoint/test_utils.py)
    class TestLimitInFlightBytes(limits.LimitInFlightBytes):

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR orbax/checkpoint/experimental/tiering_service/assets_test.py
ERROR orbax/checkpoint/experimental/tiering_service/db_cli_test.py
ERROR orbax/checkpoint/experimental/tiering_service/db_lib_test.py
ERROR orbax/checkpoint/experimental/tiering_service/server_config_test.py
ERROR orbax/checkpoint/experimental/v1/_src/testing/save_load_test.py
!!!!!!!!!!!!!!!!!!! Interrupted: 5 errors during collection !!!!!!!!!!!!!!!!!!!!
================ 194 deselected, 4 warnings, 5 errors in 23.01s ================</pre>

python314Packages.blackjax
<pre>        print(np.mean(scale_samples))
        print(np.mean(coefs_samples))

&gt;       np.testing.assert_allclose(np.mean(scale_samples), 1.0, atol=1e-1)
E       AssertionError:
E       Not equal to tolerance rtol=1e-07, atol=0.1
E
E       Mismatched elements: 1 / 1 (100%)
E       Max absolute difference among violations: 0.56940663
E       Max relative difference among violations: 0.56940663
E        ACTUAL: array(1.569407, dtype=float32)
E        DESIRED: array(1.)

tests/mcmc/test_sampling.py:787: AssertionError
----------------------------- Captured stdout call -----------------------------
1.5694066
2.1976976
=========================== short test summary info ============================
FAILED tests/mcmc/test_sampling.py::LinearRegressionTest::test_laps - AssertionError:
============= 1 failed, 710 passed, 1 skipped in 281.22s (0:04:41) =============</pre>

python314Packages.orbax-checkpoint
<pre>    class TestJsonCheckpointHandler(JsonCheckpointHandler):

../../../nix/store/mr6n8nzby8jz59lz5cj8n3qgyl1q0dp0-python3.14-jax-0.10.1/lib/python3.14/site-packages/jax/_src/pjit.py:430
../../../nix/store/mr6n8nzby8jz59lz5cj8n3qgyl1q0dp0-python3.14-jax-0.10.1/lib/python3.14/site-packages/jax/_src/pjit.py:430
  /nix/store/mr6n8nzby8jz59lz5cj8n3qgyl1q0dp0-python3.14-jax-0.10.1/lib/python3.14/site-packages/jax/_src/pjit.py:430: DeprecationWarning: backend and device argument on jit is deprecated. You can use `jax.device_put(..., jax.local_devices(backend=&quot;cpu&quot;)[0])` on the inputs to the jitted function to get the same behavior.
    jit_info = _parse_jit_arguments(

orbax/checkpoint/test_utils.py:680
  /build/source/checkpoint/orbax/checkpoint/test_utils.py:680: PytestCollectionWarning: cannot collect test class &#x27;TestLimitInFlightBytes&#x27; because it has a __init__ constructor (from: orbax/checkpoint/test_utils.py)
    class TestLimitInFlightBytes(limits.LimitInFlightBytes):

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR orbax/checkpoint/experimental/tiering_service/assets_test.py
ERROR orbax/checkpoint/experimental/tiering_service/db_cli_test.py
ERROR orbax/checkpoint/experimental/tiering_service/db_lib_test.py
ERROR orbax/checkpoint/experimental/tiering_service/server_config_test.py
ERROR orbax/checkpoint/experimental/v1/_src/testing/save_load_test.py
!!!!!!!!!!!!!!!!!!! Interrupted: 5 errors during collection !!!!!!!!!!!!!!!!!!!!
================ 194 deselected, 4 warnings, 5 errors in 23.59s ================</pre>

---

Error logs: `aarch64-linux`

python313Packages.blackjax
<pre>        print(np.mean(scale_samples))
        print(np.mean(coefs_samples))

&gt;       np.testing.assert_allclose(np.mean(scale_samples), 1.0, atol=1e-1)
E       AssertionError:
E       Not equal to tolerance rtol=1e-07, atol=0.1
E
E       Mismatched elements: 1 / 1 (100%)
E       Max absolute difference among violations: 1.0412519
E       Max relative difference among violations: 1.0412519
E        ACTUAL: array(2.041252, dtype=float32)
E        DESIRED: array(1.)

tests/mcmc/test_sampling.py:787: AssertionError
----------------------------- Captured stdout call -----------------------------
2.041252
1.2806251
=========================== short test summary info ============================
FAILED tests/mcmc/test_sampling.py::LinearRegressionTest::test_laps - AssertionError:
============= 1 failed, 709 passed, 1 skipped in 123.00s (0:02:03) =============</pre>

python313Packages.orbax-checkpoint
<pre>    class TestJsonCheckpointHandler(JsonCheckpointHandler):

../../../nix/store/q7h64ivblyg7x6y6awxgy9nbppaqbsaj-python3.13-jax-0.10.1/lib/python3.13/site-packages/jax/_src/pjit.py:430
../../../nix/store/q7h64ivblyg7x6y6awxgy9nbppaqbsaj-python3.13-jax-0.10.1/lib/python3.13/site-packages/jax/_src/pjit.py:430
  /nix/store/q7h64ivblyg7x6y6awxgy9nbppaqbsaj-python3.13-jax-0.10.1/lib/python3.13/site-packages/jax/_src/pjit.py:430: DeprecationWarning: backend and device argument on jit is deprecated. You can use `jax.device_put(..., jax.local_devices(backend=&quot;cpu&quot;)[0])` on the inputs to the jitted function to get the same behavior.
    jit_info = _parse_jit_arguments(

orbax/checkpoint/test_utils.py:680
  /build/source/checkpoint/orbax/checkpoint/test_utils.py:680: PytestCollectionWarning: cannot collect test class &#x27;TestLimitInFlightBytes&#x27; because it has a __init__ constructor (from: orbax/checkpoint/test_utils.py)
    class TestLimitInFlightBytes(limits.LimitInFlightBytes):

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR orbax/checkpoint/experimental/tiering_service/assets_test.py
ERROR orbax/checkpoint/experimental/tiering_service/db_cli_test.py
ERROR orbax/checkpoint/experimental/tiering_service/db_lib_test.py
ERROR orbax/checkpoint/experimental/tiering_service/server_config_test.py
ERROR orbax/checkpoint/experimental/v1/_src/testing/save_load_test.py
!!!!!!!!!!!!!!!!!!! Interrupted: 5 errors during collection !!!!!!!!!!!!!!!!!!!!
================ 194 deselected, 4 warnings, 5 errors in 12.76s ================</pre>

python314Packages.blackjax
<pre>        print(np.mean(scale_samples))
        print(np.mean(coefs_samples))

&gt;       np.testing.assert_allclose(np.mean(scale_samples), 1.0, atol=1e-1)
E       AssertionError:
E       Not equal to tolerance rtol=1e-07, atol=0.1
E
E       Mismatched elements: 1 / 1 (100%)
E       Max absolute difference among violations: 1.0412519
E       Max relative difference among violations: 1.0412519
E        ACTUAL: array(2.041252, dtype=float32)
E        DESIRED: array(1.)

tests/mcmc/test_sampling.py:787: AssertionError
----------------------------- Captured stdout call -----------------------------
2.041252
1.2806251
=========================== short test summary info ============================
FAILED tests/mcmc/test_sampling.py::LinearRegressionTest::test_laps - AssertionError:
============= 1 failed, 709 passed, 1 skipped in 125.53s (0:02:05) =============</pre>

python314Packages.orbax-checkpoint
<pre>    class TestJsonCheckpointHandler(JsonCheckpointHandler):

../../../nix/store/7sf6jn6bk3ag9gbhjc55wyw5782cpj97-python3.14-jax-0.10.1/lib/python3.14/site-packages/jax/_src/pjit.py:430
../../../nix/store/7sf6jn6bk3ag9gbhjc55wyw5782cpj97-python3.14-jax-0.10.1/lib/python3.14/site-packages/jax/_src/pjit.py:430
  /nix/store/7sf6jn6bk3ag9gbhjc55wyw5782cpj97-python3.14-jax-0.10.1/lib/python3.14/site-packages/jax/_src/pjit.py:430: DeprecationWarning: backend and device argument on jit is deprecated. You can use `jax.device_put(..., jax.local_devices(backend=&quot;cpu&quot;)[0])` on the inputs to the jitted function to get the same behavior.
    jit_info = _parse_jit_arguments(

orbax/checkpoint/test_utils.py:680
  /build/source/checkpoint/orbax/checkpoint/test_utils.py:680: PytestCollectionWarning: cannot collect test class &#x27;TestLimitInFlightBytes&#x27; because it has a __init__ constructor (from: orbax/checkpoint/test_utils.py)
    class TestLimitInFlightBytes(limits.LimitInFlightBytes):

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR orbax/checkpoint/experimental/tiering_service/assets_test.py
ERROR orbax/checkpoint/experimental/tiering_service/db_cli_test.py
ERROR orbax/checkpoint/experimental/tiering_service/db_lib_test.py
ERROR orbax/checkpoint/experimental/tiering_service/server_config_test.py
ERROR orbax/checkpoint/experimental/v1/_src/testing/save_load_test.py
!!!!!!!!!!!!!!!!!!! Interrupted: 5 errors during collection !!!!!!!!!!!!!!!!!!!!
================ 194 deselected, 4 warnings, 5 errors in 12.78s ================</pre>

---

Error logs: `aarch64-darwin`

python313Packages.nifty8
<pre>test/test_operators/test_jax.py::test_jax_energy[dom0]
test/test_operators/test_jax.py::test_jax_energy[dom1]
  /nix/var/nix/builds/nix-37784-3358343279/source/nifty8/operators/jax_operator.py:202: UserWarning: JaxLikelihoodEnergyOperator does not support normalized residuals yet. This mean that the inference works but the data residuals do not show up in e.g. `ift.minisanity`.
    warn(&quot;JaxLikelihoodEnergyOperator does not support normalized residuals &quot;

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=============== 4879 passed, 336 skipped, 37 warnings in 34.83s ================
[darwin01:40957] *** Process received signal ***
[darwin01:40957] Signal: Segmentation fault: 11 (11)
[darwin01:40957] Signal code: Invalid permissions (2)
[darwin01:40957] Failing at address: 0x0
[darwin01:40957] [ 0] 0   libsystem_platform.dylib            0x0000000196df16a4 _sigtramp + 56
[darwin01:40957] [ 1] 0   libprrte.3.dylib                    0x000000010299d178 prte_hwloc_base_get_topo_signature + 1084
[darwin01:40957] [ 2] 0   libprrte.3.dylib                    0x000000010299d178 prte_hwloc_base_get_topo_signature + 1084
[darwin01:40957] [ 3] 0   libprrte.3.dylib                    0x00000001029c4d14 rte_init + 2028
[darwin01:40957] [ 4] 0   libprrte.3.dylib                    0x0000000102963d18 prte_init + 1064
[darwin01:40957] [ 5] 0   libprrte.3.dylib                    0x000000010297aea4 prte + 3920
[darwin01:40957] [ 6] 0   dyld                                0x0000000196a16b98 start + 6076
[darwin01:40957] *** End of error message ***
/nix/store/h7wdlg8glf70h0y97apnwblbvrc3cwhl-stdenv-darwin/setup: line 267: 40957 Segmentation fault: 11     /nix/store/jnasmmbi3vh2kxkkralbizxgx8rgzxr4-openmpi-5.0.10/bin/mpirun -n 2 --bind-to none python3 -m pytest test/test_mpi</pre>

python313Packages.orbax-checkpoint
<pre>    class TestJsonCheckpointHandler(JsonCheckpointHandler):

../../../../../../store/x6401zxljzqizg3iygl0rwr3kpswdik9-python3.13-jax-0.10.1/lib/python3.13/site-packages/jax/_src/pjit.py:430
../../../../../../store/x6401zxljzqizg3iygl0rwr3kpswdik9-python3.13-jax-0.10.1/lib/python3.13/site-packages/jax/_src/pjit.py:430
  /nix/store/x6401zxljzqizg3iygl0rwr3kpswdik9-python3.13-jax-0.10.1/lib/python3.13/site-packages/jax/_src/pjit.py:430: DeprecationWarning: backend and device argument on jit is deprecated. You can use `jax.device_put(..., jax.local_devices(backend=&quot;cpu&quot;)[0])` on the inputs to the jitted function to get the same behavior.
    jit_info = _parse_jit_arguments(

orbax/checkpoint/test_utils.py:680
  /nix/var/nix/builds/nix-37861-2627763002/source/checkpoint/orbax/checkpoint/test_utils.py:680: PytestCollectionWarning: cannot collect test class &#x27;TestLimitInFlightBytes&#x27; because it has a __init__ constructor (from: orbax/checkpoint/test_utils.py)
    class TestLimitInFlightBytes(limits.LimitInFlightBytes):

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR orbax/checkpoint/experimental/tiering_service/assets_test.py
ERROR orbax/checkpoint/experimental/tiering_service/db_cli_test.py
ERROR orbax/checkpoint/experimental/tiering_service/db_lib_test.py
ERROR orbax/checkpoint/experimental/tiering_service/server_config_test.py
ERROR orbax/checkpoint/experimental/v1/_src/testing/save_load_test.py
!!!!!!!!!!!!!!!!!!! Interrupted: 5 errors during collection !!!!!!!!!!!!!!!!!!!!
================ 194 deselected, 4 warnings, 5 errors in 5.24s =================</pre>

python313Packages.stable-baselines3
<pre>tests/test_vec_envs.py::test_subproc_start_method
tests/test_vec_envs.py::test_vec_seeding[SubprocVecEnv]
tests/test_vec_envs.py::test_vec_seeding[SubprocVecEnv]
tests/test_vec_envs.py::test_vec_seeding[SubprocVecEnv]
  /nix/store/ygxqin6ydzjfawywqpp5pal8wv6sf5bh-python3-3.13.13/lib/python3.13/multiprocessing/popen_fork.py:67: DeprecationWarning: This process (pid=40944) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

tests/test_vec_normalize.py::test_discrete_obs
tests/test_vec_normalize.py::test_discrete_obs
  /nix/store/g831fvyn9ph7zbn1igybbgmirzm8jjxc-python3.13-gymnasium-1.3.0/lib/python3.13/site-packages/gymnasium/envs/registration.py:513: DeprecationWarning: WARN: The environment CliffWalking-v0 is out of date. You should consider upgrading to version `v1`.
    logger.deprecation(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_logger.py::test_report_figure_to_tensorboard - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt to insert nil object from objects[1]
FAILED tests/test_logger.py::test_unsupported_figure_format[stdout] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt to insert nil object from objects[1]
FAILED tests/test_logger.py::test_unsupported_figure_format[log] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt to insert nil object from objects[1]
FAILED tests/test_logger.py::test_unsupported_figure_format[json] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt to insert nil object from objects[1]
FAILED tests/test_logger.py::test_unsupported_figure_format[csv] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt to insert nil object from objects[1]
= 5 failed, 637 passed, 19 skipped, 38 deselected, 9 warnings in 150.06s (0:02:30) =</pre>

python314Packages.nifty8
<pre>test/test_operators/test_jax.py::test_jax_energy[dom0]
test/test_operators/test_jax.py::test_jax_energy[dom1]
  /nix/var/nix/builds/nix-40974-2389062551/source/nifty8/operators/jax_operator.py:202: UserWarning: JaxLikelihoodEnergyOperator does not support normalized residuals yet. This mean that the inference works but the data residuals do not show up in e.g. `ift.minisanity`.
    warn(&quot;JaxLikelihoodEnergyOperator does not support normalized residuals &quot;

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=============== 4879 passed, 336 skipped, 37 warnings in 45.10s ================
[darwin01:41530] *** Process received signal ***
[darwin01:41530] Signal: Segmentation fault: 11 (11)
[darwin01:41530] Signal code: Invalid permissions (2)
[darwin01:41530] Failing at address: 0x0
[darwin01:41530] [ 0] 0   libsystem_platform.dylib            0x0000000196df16a4 _sigtramp + 56
[darwin01:41530] [ 1] 0   libprrte.3.dylib                    0x0000000100d45178 prte_hwloc_base_get_topo_signature + 1084
[darwin01:41530] [ 2] 0   libprrte.3.dylib                    0x0000000100d45178 prte_hwloc_base_get_topo_signature + 1084
[darwin01:41530] [ 3] 0   libprrte.3.dylib                    0x0000000100d6cd14 rte_init + 2028
[darwin01:41530] [ 4] 0   libprrte.3.dylib                    0x0000000100d0bd18 prte_init + 1064
[darwin01:41530] [ 5] 0   libprrte.3.dylib                    0x0000000100d22ea4 prte + 3920
[darwin01:41530] [ 6] 0   dyld                                0x0000000196a16b98 start + 6076
[darwin01:41530] *** End of error message ***
/nix/store/h7wdlg8glf70h0y97apnwblbvrc3cwhl-stdenv-darwin/setup: line 267: 41530 Segmentation fault: 11     /nix/store/jnasmmbi3vh2kxkkralbizxgx8rgzxr4-openmpi-5.0.10/bin/mpirun -n 2 --bind-to none python3 -m pytest test/test_mpi</pre>

python314Packages.orbax-checkpoint
<pre>    class TestJsonCheckpointHandler(JsonCheckpointHandler):

../../../../../../store/s2ar1702xp0hx93jsg0fnfzqhzp62pmj-python3.14-jax-0.10.1/lib/python3.14/site-packages/jax/_src/pjit.py:430
../../../../../../store/s2ar1702xp0hx93jsg0fnfzqhzp62pmj-python3.14-jax-0.10.1/lib/python3.14/site-packages/jax/_src/pjit.py:430
  /nix/store/s2ar1702xp0hx93jsg0fnfzqhzp62pmj-python3.14-jax-0.10.1/lib/python3.14/site-packages/jax/_src/pjit.py:430: DeprecationWarning: backend and device argument on jit is deprecated. You can use `jax.device_put(..., jax.local_devices(backend=&quot;cpu&quot;)[0])` on the inputs to the jitted function to get the same behavior.
    jit_info = _parse_jit_arguments(

orbax/checkpoint/test_utils.py:680
  /nix/var/nix/builds/nix-41549-1441964298/source/checkpoint/orbax/checkpoint/test_utils.py:680: PytestCollectionWarning: cannot collect test class &#x27;TestLimitInFlightBytes&#x27; because it has a __init__ constructor (from: orbax/checkpoint/test_utils.py)
    class TestLimitInFlightBytes(limits.LimitInFlightBytes):

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR orbax/checkpoint/experimental/tiering_service/assets_test.py
ERROR orbax/checkpoint/experimental/tiering_service/db_cli_test.py
ERROR orbax/checkpoint/experimental/tiering_service/db_lib_test.py
ERROR orbax/checkpoint/experimental/tiering_service/server_config_test.py
ERROR orbax/checkpoint/experimental/v1/_src/testing/save_load_test.py
!!!!!!!!!!!!!!!!!!! Interrupted: 5 errors during collection !!!!!!!!!!!!!!!!!!!!
================ 194 deselected, 4 warnings, 5 errors in 6.36s =================</pre>

python314Packages.stable-baselines3
<pre>tests/test_vec_envs.py::test_subproc_start_method
tests/test_vec_envs.py::test_vec_seeding[SubprocVecEnv]
tests/test_vec_envs.py::test_vec_seeding[SubprocVecEnv]
tests/test_vec_envs.py::test_vec_seeding[SubprocVecEnv]
  /nix/store/aqilljq85wr5srwy6a9qj0q6qzgb72kn-python3-3.14.4/lib/python3.14/multiprocessing/popen_fork.py:70: DeprecationWarning: This process (pid=44273) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

tests/test_vec_normalize.py::test_discrete_obs
tests/test_vec_normalize.py::test_discrete_obs
  /nix/store/q9dnhbzwfs0y2wmwc171ql1s7fqkgv9y-python3.14-gymnasium-1.3.0/lib/python3.14/site-packages/gymnasium/envs/registration.py:513: DeprecationWarning: WARN: The environment CliffWalking-v0 is out of date. You should consider upgrading to version `v1`.
    logger.deprecation(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_logger.py::test_report_figure_to_tensorboard - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt to insert nil object from objects[1]
FAILED tests/test_logger.py::test_unsupported_figure_format[stdout] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt to insert nil object from objects[1]
FAILED tests/test_logger.py::test_unsupported_figure_format[log] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt to insert nil object from objects[1]
FAILED tests/test_logger.py::test_unsupported_figure_format[json] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt to insert nil object from objects[1]
FAILED tests/test_logger.py::test_unsupported_figure_format[csv] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt to insert nil object from objects[1]
= 5 failed, 637 passed, 19 skipped, 38 deselected, 9 warnings in 147.15s (0:02:27) =</pre>
