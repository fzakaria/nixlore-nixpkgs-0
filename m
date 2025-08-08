From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.jax[lib]: 0.6.2 -> 0.7.1
Date: Fri, 08 Aug 2025 19:24:44 +0000
Message-ID: <427588.c3169075489@nixpkgs.nixlore.dev>
In-Reply-To: <427588@nixpkgs.nixlore.dev>
References: <427588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427588#issuecomment-3169075489
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 427588`
Commit: `e03950bc0713f05a84564cb86068c60fbd46af2d`

---
### `x86_64-linux`

  :x: 32 packages failed to build:

- python312Packages.arviz
- python312Packages.arviz.dist
- python312Packages.bambi
- python312Packages.bambi.dist
- python312Packages.blackjax
- python312Packages.blackjax.dist
- python312Packages.corner
- python312Packages.corner.dist
- python312Packages.distrax
- python312Packages.distrax.dist
- python312Packages.equinox
- python312Packages.equinox.dist
- python312Packages.flowjax
- python312Packages.flowjax.dist
- python312Packages.flowmc
- python312Packages.flowmc.dist
- python312Packages.lineax
- python312Packages.lineax.dist
- python312Packages.numpyro
- python312Packages.numpyro.dist
- python312Packages.nutpie
- python312Packages.nutpie.dist
- python312Packages.optimistix
- python312Packages.optimistix.dist
- python312Packages.paramax
- python312Packages.paramax.dist
- python312Packages.pymc
- python312Packages.pymc.dist
- python312Packages.rlax
- python312Packages.rlax.dist
- python313Packages.blackjax
- python313Packages.blackjax.dist

  :white_check_mark: 144 packages built:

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
- python312Packages.brax
- python312Packages.brax.dist
- python312Packages.chex
- python312Packages.chex.dist
- python312Packages.cleanlab
- python312Packages.cleanlab.dist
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
- python312Packages.evosax
- python312Packages.evosax.dist
- python312Packages.flax
- python312Packages.flax.dist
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
- python312Packages.orbax-checkpoint
- python312Packages.orbax-checkpoint.dist
- python312Packages.pettingzoo
- python312Packages.pettingzoo.dist
- python312Packages.pymanopt
- python312Packages.pymanopt.dist
- python312Packages.pytensor
- python312Packages.pytensor.dist
- python312Packages.pyvers
- python312Packages.pyvers.dist
- python312Packages.retinaface
- python312Packages.retinaface.dist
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
- python312Packages.tensorflow-probability
- python312Packages.tensorflow-probability.dist
- python312Packages.tianshou
- python312Packages.tianshou.dist
- python312Packages.tinygrad
- python312Packages.tinygrad.dist
- python312Packages.treescope
- python312Packages.treescope.dist
- python312Packages.tyro
- python312Packages.tyro.dist
- python312Packages.unsloth
- python312Packages.unsloth-zoo
- python312Packages.unsloth-zoo.dist
- python312Packages.unsloth.dist
- python312Packages.viser
- python312Packages.viser.dist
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
- python313Packages.tensordict
- python313Packages.tensordict.dist
- python313Packages.tinygrad
- python313Packages.tinygrad.dist
- python313Packages.treescope
- python313Packages.treescope.dist

---

Error logs: `x86_64-linux`

python312Packages.blackjax
<pre>  772  773  774  775  776  777  778  779  780  781  782  783  784  785
  786  787  788  789  790  791  792  793  794  795  796  797  798  799
  800  801  802  803  804  805  806  807  808  809  810  811  812  813
  814  815  816  817  818  819  820  821  822  823  824  825  826  827
  828  829  830  831  832  833  834  835  836  837  838  839  840  841
  842  843  844  845  846  847  848  849  850  851  852  853  854  855
  856  857  858  859  860  861  862  863  864  865  866  867  868  869
  870  871  872  873  874  875  876  877  878  879  880  881  882  883
  884  885  886  887  888  889  890  891  892  893  894  895  896  897
  898  899  900  901  902  903  904  905  906  907  908  909  910  911
  912  913  914  915  916  917  918  919  920  921  922  923  924  925
  926  927  928  929  930  931  932  933  934  935  936  937  938  939
  940  941  942  943  944  945  946  947  948  949  950  951  952  953
  954  955  956  957  958  959  960  961  962  963  964  965  966  967
  968  969  970  971  972  973  974  975  976  977  978  979  980  981
  982  983  984  985  986  987  988  989  990  991  992  993  994  995
  996  997  998  999 1000 1001]
=========================== short test summary info ============================
FAILED tests/adaptation/test_adaptation.py::test_chees_adaptation[adaptation_filters0] - AssertionError:
============= 1 failed, 461 passed, 1 skipped in 68.17s (0:01:08) ==============</pre>

python312Packages.distrax
<pre>FAILED distrax/_src/distributions/quantized_test.py::QuantizedSurvivalFunctionConsistencyTest::test_log_survival_function_log_cdf_consistency_noop cutoffs__with_device - AttributeError: jax.interpreters.xla.abstractify was deprecated in JAX v0.5...
FAILED distrax/_src/distributions/von_mises_test.py::VonMisesTest::test_with_two_distributions_cross-ent distrax_to_distrax__without_device - AttributeError: jax.interpreters.xla.abstractify was deprecated in JAX v0.5...
FAILED distrax/_src/utils/importance_sampling_test.py::ImportanceSamplingTest::test_importance_sampling_ratios_off_policy__without_device - AttributeError: jax.interpreters.xla.abstractify was deprecated in JAX v0.5...
FAILED distrax/_src/utils/importance_sampling_test.py::ImportanceSamplingTest::test_importance_sampling_ratios_off_policy__with_jit - AttributeError: jax.interpreters.xla.abstractify was deprecated in JAX v0.5...
FAILED distrax/_src/distributions/von_mises_test.py::VonMisesTest::test_with_two_distributions_kl distrax_to_distrax__with_jit - AttributeError: jax.interpreters.xla.abstractify was deprecated in JAX v0.5...
FAILED distrax/_src/utils/jittable_test.py::JittableTest::test_traceable - AttributeError: jax.interpreters.xla.abstractify was deprecated in JAX v0.5...
FAILED distrax/_src/distributions/von_mises_test.py::VonMisesTest::test_with_two_distributions_cross-ent distrax_to_distrax__with_device - AttributeError: jax.interpreters.xla.abstractify was deprecated in JAX v0.5...
FAILED distrax/_src/utils/importance_sampling_test.py::ImportanceSamplingTest::test_importance_sampling_ratios_on_policy__with_device - AttributeError: jax.interpreters.xla.abstractify was deprecated in JAX v0.5...
FAILED distrax/_src/utils/jittable_test.py::JittableTest::test_different_jittables_to_compiled_function - AttributeError: jax.interpreters.xla.abstractify was deprecated in JAX v0.5...
FAILED distrax/_src/utils/importance_sampling_test.py::ImportanceSamplingTest::test_importance_sampling_ratios_on_policy__without_device - AttributeError: jax.interpreters.xla.abstractify was deprecated in JAX v0.5...
FAILED distrax/_src/utils/jittable_test.py::JittableTest::test_jittable - AttributeError: jax.interpreters.xla.abstractify was deprecated in JAX v0.5...
FAILED distrax/_src/utils/jittable_test.py::JittableTest::test_modifying_object_data_does_not_leak_tracers - AttributeError: jax.interpreters.xla.abstractify was deprecated in JAX v0.5...
FAILED distrax/_src/utils/importance_sampling_test.py::ImportanceSamplingTest::test_importance_sampling_ratios_on_policy__with_jit - AttributeError: jax.interpreters.xla.abstractify was deprecated in JAX v0.5...
FAILED distrax/_src/distributions/von_mises_test.py::VonMisesTest::test_with_two_distributions_cross-ent distrax_to_distrax__with_jit - AttributeError: jax.interpreters.xla.abstractify was deprecated in JAX v0.5...
FAILED distrax/_src/utils/jittable_test.py::JittableTest::test_metadata_modification_statements_are_removed_by_compilation - AttributeError: jax.interpreters.xla.abstractify was deprecated in JAX v0.5...
FAILED distrax/_src/distributions/von_mises_test.py::VonMisesTest::test_with_two_distributions_kl distrax_to_distrax__with_device - AttributeError: jax.interpreters.xla.abstractify was deprecated in JAX v0.5...
FAILED distrax/_src/distributions/von_mises_test.py::VonMisesTest::test_with_two_distributions_kl distrax_to_distrax__without_device - AttributeError: jax.interpreters.xla.abstractify was deprecated in JAX v0.5...
FAILED distrax/_src/utils/jittable_test.py::JittableTest::test_vmappable - AttributeError: jax.interpreters.xla.abstractify was deprecated in JAX v0.5...
FAILED distrax/_src/utils/importance_sampling_test.py::ImportanceSamplingTest::test_importance_sampling_ratios_off_policy__with_device - AttributeError: jax.interpreters.xla.abstractify was deprecated in JAX v0.5...
== 402 failed, 5313 passed, 1025 skipped, 2323 warnings in 183.23s (0:03:03) ===</pre>

python312Packages.equinox
<pre>            # Linearize so that we save residuals
            return jax.linearize(loop, init_xs)

        size = 100_000
        # nontrivial batch size is important to ensure that the `.at[].set()` is really a
        # scatter, and that XLA doesn't optimise it into a dynamic_update_slice. (Which
        # can be switched with `select` in the compiler.)
        args = jnp.array([0, 1]), jnp.zeros((2, size))
        f(*args)  # compile

        speed = timeit.timeit(lambda: f(*args), number=1)
>       assert speed < 4
E       assert 4.725688154809177 < 4

tests/test_while_loop.py:514: AssertionError
----------------------------- Captured stdout call -----------------------------
stop_gradient_perturb_val (False, False, False, (False, True))
=========================== short test summary info ============================
FAILED tests/test_while_loop.py::test_speed_buffer_while[True] - assert 4.725688154809177 < 4
============= 1 failed, 452 passed, 1 skipped in 70.17s (0:01:10) ==============</pre>

python313Packages.blackjax
<pre>  772  773  774  775  776  777  778  779  780  781  782  783  784  785
  786  787  788  789  790  791  792  793  794  795  796  797  798  799
  800  801  802  803  804  805  806  807  808  809  810  811  812  813
  814  815  816  817  818  819  820  821  822  823  824  825  826  827
  828  829  830  831  832  833  834  835  836  837  838  839  840  841
  842  843  844  845  846  847  848  849  850  851  852  853  854  855
  856  857  858  859  860  861  862  863  864  865  866  867  868  869
  870  871  872  873  874  875  876  877  878  879  880  881  882  883
  884  885  886  887  888  889  890  891  892  893  894  895  896  897
  898  899  900  901  902  903  904  905  906  907  908  909  910  911
  912  913  914  915  916  917  918  919  920  921  922  923  924  925
  926  927  928  929  930  931  932  933  934  935  936  937  938  939
  940  941  942  943  944  945  946  947  948  949  950  951  952  953
  954  955  956  957  958  959  960  961  962  963  964  965  966  967
  968  969  970  971  972  973  974  975  976  977  978  979  980  981
  982  983  984  985  986  987  988  989  990  991  992  993  994  995
  996  997  998  999 1000 1001]
=========================== short test summary info ============================
FAILED tests/adaptation/test_adaptation.py::test_chees_adaptation[adaptation_filters0] - AssertionError:
============= 1 failed, 461 passed, 1 skipped in 188.52s (0:03:08) =============</pre>
