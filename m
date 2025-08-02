From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ml-dtypes: 0.5.2 -> 0.5.3
Date: Sat, 02 Aug 2025 01:09:25 +0000
Message-ID: <429448.c3146084659@nixpkgs.nixlore.dev>
In-Reply-To: <429448@nixpkgs.nixlore.dev>
References: <429448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429448#issuecomment-3146084659
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 429448`
Commit: `78318bc94ddf174d7eb2001182adbb97fb280504`

---
### `x86_64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- private-gpt
- python312Packages.private-gpt
- python313Packages.private-gpt

  :x: 26 packages failed to build:

- python312Packages.equinox
- python312Packages.equinox.dist
- python312Packages.flowjax
- python312Packages.flowjax.dist
- python312Packages.flowmc
- python312Packages.flowmc.dist
- python312Packages.lancedb
- python312Packages.lancedb.dist
- python312Packages.lineax
- python312Packages.lineax.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.nutpie
- python312Packages.nutpie.dist
- python312Packages.optimistix
- python312Packages.optimistix.dist
- python312Packages.paramax
- python312Packages.paramax.dist
- python312Packages.torchrl
- python312Packages.torchrl.dist
- python313Packages.anndata
- python313Packages.anndata.dist
- python313Packages.lancedb
- python313Packages.lancedb.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist

  :white_check_mark: 272 packages built:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- deface
- deface.dist
- exo
- exo.dist
- frigate
- immich-machine-learning
- immich-machine-learning.dist
- open-webui
- open-webui.dist
- python312Packages.ale-py
- python312Packages.ale-py.dist
- python312Packages.anndata
- python312Packages.anndata.dist
- python312Packages.array-api-compat
- python312Packages.array-api-compat.dist
- python312Packages.arviz
- python312Packages.arviz.dist
- python312Packages.augmax
- python312Packages.augmax.dist
- python312Packages.bambi
- python312Packages.bambi.dist
- python312Packages.baselines
- python312Packages.baselines.dist
- python312Packages.blackjax
- python312Packages.blackjax.dist
- python312Packages.brax
- python312Packages.brax.dist
- python312Packages.chex
- python312Packages.chex.dist
- python312Packages.cleanlab
- python312Packages.cleanlab.dist
- python312Packages.corner
- python312Packages.corner.dist
- python312Packages.dalle-mini
- python312Packages.dalle-mini.dist
- python312Packages.deepface
- python312Packages.deepface.dist
- python312Packages.distrax
- python312Packages.distrax.dist
- python312Packages.dm-haiku
- python312Packages.dm-haiku.dist
- python312Packages.dm-sonnet
- python312Packages.dm-sonnet.dist
- python312Packages.edward
- python312Packages.edward.dist
- python312Packages.energyflow
- python312Packages.energyflow.dist
- python312Packages.evosax
- python312Packages.evosax.dist
- python312Packages.flax
- python312Packages.flax.dist
- python312Packages.gpt-2-simple
- python312Packages.gpt-2-simple.dist
- python312Packages.gymnasium
- python312Packages.gymnasium.dist
- python312Packages.imgcat
- python312Packages.imgcat.dist
- python312Packages.insightface
- python312Packages.insightface.dist
- python312Packages.jax
- python312Packages.jax.dist
- python312Packages.jaxlib (python312Packages.jaxlib-bin)
- python312Packages.jaxlib.dist (python312Packages.jaxlib-bin.dist)
- python312Packages.jaxlib-build
- python312Packages.jaxlib-build.dist
- python312Packages.jaxopt
- python312Packages.jaxopt.dist
- python312Packages.jmp
- python312Packages.jmp.dist
- python312Packages.keras
- python312Packages.keras.dist
- python312Packages.langchain-huggingface
- python312Packages.langchain-huggingface.dist
- python312Packages.llama-index-embeddings-huggingface
- python312Packages.llama-index-embeddings-huggingface.dist
- python312Packages.llm-sentence-transformers
- python312Packages.llm-sentence-transformers.dist
- python312Packages.manifest-ml
- python312Packages.manifest-ml.dist
- python312Packages.mhcflurry
- python312Packages.mhcflurry.dist
- python312Packages.minari
- python312Packages.minari.dist
- python312Packages.ml-dtypes
- python312Packages.ml-dtypes.dist
- python312Packages.mtcnn
- python312Packages.mtcnn.dist
- python312Packages.mujoco-mjx
- python312Packages.mujoco-mjx.dist
- python312Packages.nifty8
- python312Packages.nifty8.dist
- python312Packages.numpyro
- python312Packages.numpyro.dist
- python312Packages.onnx
- python312Packages.onnx.dist
- python312Packages.onnxconverter-common
- python312Packages.onnxconverter-common.dist
- python312Packages.onnxmltools
- python312Packages.onnxmltools.dist
- python312Packages.onnxruntime-tools
- python312Packages.onnxruntime-tools.dist
- python312Packages.onnxslim
- python312Packages.onnxslim.dist
- python312Packages.optax
- python312Packages.optax.dist
- python312Packages.optax.testsout
- python312Packages.orbax-checkpoint
- python312Packages.orbax-checkpoint.dist
- python312Packages.paddle2onnx
- python312Packages.paddle2onnx.dist
- python312Packages.pettingzoo
- python312Packages.pettingzoo.dist
- python312Packages.pylance
- python312Packages.pylance.dist
- python312Packages.pymanopt
- python312Packages.pymanopt.dist
- python312Packages.pymc
- python312Packages.pymc.dist
- python312Packages.pytensor
- python312Packages.pytensor.dist
- python312Packages.pytorch-pfn-extras
- python312Packages.pytorch-pfn-extras.dist
- python312Packages.pyvers
- python312Packages.pyvers.dist
- python312Packages.retinaface
- python312Packages.retinaface.dist
- python312Packages.rlax
- python312Packages.rlax.dist
- python312Packages.sentence-transformers
- python312Packages.sentence-transformers.dist
- python312Packages.shimmy
- python312Packages.shimmy.dist
- python312Packages.skl2onnx
- python312Packages.skl2onnx.dist
- python312Packages.skrl
- python312Packages.skrl.dist
- python312Packages.sparsezoo
- python312Packages.sparsezoo.dist
- python312Packages.stable-baselines3
- python312Packages.stable-baselines3.dist
- python312Packages.tensordict
- python312Packages.tensordict.dist
- python312Packages.tensorflow (python312Packages.tensorflow-bin, python312Packages.tensorflowWithoutCuda)
- python312Packages.tensorflow.dist (python312Packages.tensorflow-bin.dist, python312Packages.tensorflowWithoutCuda.dist)
- python312Packages.tensorflow-datasets
- python312Packages.tensorflow-datasets.dist
- python312Packages.tensorflow-probability
- python312Packages.tensorflow-probability.dist
- python312Packages.tensorflowWithCuda
- python312Packages.tensorflowWithCuda.dist
- python312Packages.tensorstore
- python312Packages.tensorstore.dist
- python312Packages.tf-keras
- python312Packages.tf-keras.dist
- python312Packages.tf2onnx
- python312Packages.tf2onnx.dist
- python312Packages.tflearn
- python312Packages.tflearn.dist
- python312Packages.tianshou
- python312Packages.tianshou.dist
- python312Packages.tinygrad
- python312Packages.tinygrad.dist
- python312Packages.treescope
- python312Packages.treescope.dist
- python312Packages.txtai
- python312Packages.txtai.dist
- python312Packages.tyro
- python312Packages.tyro.dist
- python312Packages.ultralytics
- python312Packages.ultralytics.dist
- python312Packages.unsloth
- python312Packages.unsloth-zoo
- python312Packages.unsloth-zoo.dist
- python312Packages.unsloth.dist
- python312Packages.vqgan-jax
- python312Packages.vqgan-jax.dist
- python312Packages.waymax
- python312Packages.waymax.dist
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
- python313Packages.insightface
- python313Packages.insightface.dist
- python313Packages.jax
- python313Packages.jax.dist
- python313Packages.jaxlib (python313Packages.jaxlib-bin)
- python313Packages.jaxlib.dist (python313Packages.jaxlib-bin.dist)
- python313Packages.jaxlib-build
- python313Packages.jaxlib-build.dist
- python313Packages.jaxopt
- python313Packages.jaxopt.dist
- python313Packages.jmp
- python313Packages.jmp.dist
- python313Packages.langchain-huggingface
- python313Packages.langchain-huggingface.dist
- python313Packages.lineax
- python313Packages.lineax.dist
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-embeddings-huggingface.dist
- python313Packages.llm-sentence-transformers
- python313Packages.llm-sentence-transformers.dist
- python313Packages.manifest-ml
- python313Packages.manifest-ml.dist
- python313Packages.ml-dtypes
- python313Packages.ml-dtypes.dist
- python313Packages.mujoco-mjx
- python313Packages.mujoco-mjx.dist
- python313Packages.nifty8
- python313Packages.nifty8.dist
- python313Packages.onnx
- python313Packages.onnx.dist
- python313Packages.onnxconverter-common
- python313Packages.onnxconverter-common.dist
- python313Packages.onnxmltools
- python313Packages.onnxmltools.dist
- python313Packages.onnxruntime-tools
- python313Packages.onnxruntime-tools.dist
- python313Packages.onnxslim
- python313Packages.onnxslim.dist
- python313Packages.optax
- python313Packages.optax.dist
- python313Packages.optax.testsout
- python313Packages.optimistix
- python313Packages.optimistix.dist
- python313Packages.orbax-checkpoint
- python313Packages.orbax-checkpoint.dist
- python313Packages.paramax
- python313Packages.paramax.dist
- python313Packages.pylance
- python313Packages.pylance.dist
- python313Packages.pytorch-pfn-extras
- python313Packages.pytorch-pfn-extras.dist
- python313Packages.pyvers
- python313Packages.pyvers.dist
- python313Packages.sentence-transformers
- python313Packages.sentence-transformers.dist
- python313Packages.skl2onnx
- python313Packages.skl2onnx.dist
- python313Packages.tensordict
- python313Packages.tensordict.dist
- python313Packages.tensorstore
- python313Packages.tensorstore.dist
- python313Packages.tinygrad
- python313Packages.tinygrad.dist
- python313Packages.treescope
- python313Packages.treescope.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python313Packages.ultralytics
- python313Packages.ultralytics.dist
- rocmPackages.migraphx (rocmPackages_6.migraphx)
- rocmPackages.mivisionx (rocmPackages.mivisionx-hip, rocmPackages_6.mivisionx, rocmPackages_6.mivisionx-hip)
- rocmPackages.mivisionx-cpu (rocmPackages_6.mivisionx-cpu)
- unstructured-api
- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim
- wyoming-openwakeword
- wyoming-openwakeword.dist

---

Error logs: `x86_64-linux`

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
E       assert 6.005945670884103 < 4

tests/test_while_loop.py:514: AssertionError
----------------------------- Captured stdout call -----------------------------
stop_gradient_perturb_val (False, False, False, (False, True))
=========================== short test summary info ============================
FAILED tests/test_while_loop.py::test_speed_buffer_while[True] - assert 6.005945670884103 < 4
============= 1 failed, 452 passed, 1 skipped in 123.33s (0:02:03) =============</pre>

python312Packages.lancedb
<pre>   Compiling datafusion-optimizer v45.0.0
   Compiling datafusion-functions-nested v45.0.0
   Compiling datafusion-catalog v45.0.0
   Compiling datafusion-physical-optimizer v45.0.0
   Compiling datafusion-functions-table v45.0.0
   Compiling datafusion v45.0.0
   Compiling lance-arrow v0.25.0
   Compiling lance-core v0.25.0
   Compiling lance-testing v0.25.0
   Compiling lance-io v0.25.0
   Compiling lance-datafusion v0.25.0
   Compiling lance v0.25.0
   Compiling lancedb v0.18.2-beta.1 (/build/source/rust/lancedb)
error: could not compile `lancedb-python` (lib)

Caused by:
  process didn't exit successfully: `rustc --crate-name _lancedb --edition=2021 python/src/lib.rs --error-format=json --json=diagnostic-rendered-ansi,artifacts,future-incompat --crate-type cdylib --emit=dep-info,link -C opt-level=3 -C lto=fat -C codegen-units=1 --cfg 'feature="default"' --cfg 'feature="remote"' --check-cfg 'cfg(docsrs,test)' --check-cfg 'cfg(feature, values("default", "fp16kernels", "remote"))' -C metadata=21a76d0ce7ea8f91 --out-dir /build/source/target/x86_64-unknown-linux-gnu/release/deps --target x86_64-unknown-linux-gnu -C linker=/nix/store/67x7pknz0qa2j16x02idf0x98lpcspah-gcc-wrapper-14.3.0/bin/cc -C strip=debuginfo -L dependency=/build/source/target/x86_64-unknown-linux-gnu/release/deps -L dependency=/build/source/target/release/deps --extern arrow=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libarrow-1292ed8ea484fe1b.rlib --extern env_logger=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libenv_logger-31633cef904e4359.rlib --extern futures=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libfutures-56e0233d3b124a8b.rlib --extern lancedb=/build/source/target/x86_64-unknown-linux-gnu/release/deps/liblancedb-91519a164d8f6855.rlib --extern pin_project=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libpin_project-a8067e483c650a62.rlib --extern pyo3=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libpyo3-0e53992517909f4c.rlib --extern pyo3_async_runtimes=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libpyo3_async_runtimes-bd09da20590289c1.rlib --extern tokio=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libtokio-24f7b73880b6d00a.rlib -C strip=symbols -Cforce-frame-pointers=yes -C target-cpu=haswell -C target-feature=+avx2,+fma,+f16c '-Wclippy::all' '-Wclippy::style' '-Wclippy::fallible_impl_from' '-Wclippy::manual_let_else' '-Wclippy::redundant_pub_crate' '-Wclippy::string_add_assign' '-Wclippy::string_add' '-Wclippy::string_lit_as_bytes' '-Wclippy::string_to_string' '-Wclippy::use_self' '-Dclippy::cargo' '-Dclippy::dbg_macro' '-Aclippy::multiple-crate-versions' '-Aclippy::wildcard_dependencies' -L native=/build/source/target/x86_64-unknown-linux-gnu/release/build/zstd-sys-c9c7c8b22b382a81/out -L native=/build/source/target/x86_64-unknown-linux-gnu/release/build/aws-lc-sys-54d6b3c1ac312918/out -L native=/build/source/target/x86_64-unknown-linux-gnu/release/build/ring-9ed8283a46b3b070/out -L native=/build/source/target/x86_64-unknown-linux-gnu/release/build/blake3-4c8546fbd2d94067/out -L native=/build/source/target/x86_64-unknown-linux-gnu/release/build/blake3-4c8546fbd2d94067/out` (signal: 15, SIGTERM: termination signal)
💥 maturin failed
  Caused by: Failed to build a native library through cargo
  Caused by: Cargo build finished with "exit status: 101": `env -u CARGO PYO3_ENVIRONMENT_SIGNATURE="cpython-3.12-64bit" PYO3_PYTHON="/nix/store/2i76abyx06asxr2k3rgsp8zx647qj38h-python3-3.12.11/bin/python3.12" PYTHON_SYS_EXECUTABLE="/nix/store/2i76abyx06asxr2k3rgsp8zx647qj38h-python3-3.12.11/bin/python3.12" "cargo" "rustc" "--jobs" "32" "--target" "x86_64-unknown-linux-gnu" "--message-format" "json-render-diagnostics" "--offline" "--manifest-path" "/build/source/python/Cargo.toml" "--release" "--lib" "--" "-C" "strip=symbols"`</pre>

python312Packages.mmcv
<pre>  File "/nix/store/zmzn9r6i0gz0wyzjpyy25in6cwdhp110-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/utils/cpp_extension.py", line 1010, in build_extensions
    build_ext.build_extensions(self)
  File "/nix/store/5jkw5dxdv41mjmqgh7nn643hlby6w7vs-python3.12-setuptools-80.7.1/lib/python3.12/site-packages/setuptools/_distutils/command/build_ext.py", line 484, in build_extensions
    self._build_extensions_serial()
  File "/nix/store/5jkw5dxdv41mjmqgh7nn643hlby6w7vs-python3.12-setuptools-80.7.1/lib/python3.12/site-packages/setuptools/_distutils/command/build_ext.py", line 510, in _build_extensions_serial
    self.build_extension(ext)
  File "/nix/store/5jkw5dxdv41mjmqgh7nn643hlby6w7vs-python3.12-setuptools-80.7.1/lib/python3.12/site-packages/setuptools/command/build_ext.py", line 261, in build_extension
    _build_ext.build_extension(self, ext)
  File "/nix/store/5jkw5dxdv41mjmqgh7nn643hlby6w7vs-python3.12-setuptools-80.7.1/lib/python3.12/site-packages/setuptools/_distutils/command/build_ext.py", line 565, in build_extension
    objects = self.compiler.compile(
              ^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/zmzn9r6i0gz0wyzjpyy25in6cwdhp110-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/utils/cpp_extension.py", line 815, in unix_wrap_ninja_compile
    _write_ninja_file_and_compile_objects(
  File "/nix/store/zmzn9r6i0gz0wyzjpyy25in6cwdhp110-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/utils/cpp_extension.py", line 2159, in _write_ninja_file_and_compile_objects
    _run_ninja_build(
  File "/nix/store/zmzn9r6i0gz0wyzjpyy25in6cwdhp110-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/utils/cpp_extension.py", line 2522, in _run_ninja_build
    raise RuntimeError(message) from e
RuntimeError: Error compiling objects for extension

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python313Packages.anndata
<pre>tests/test_x.py::test_setter_view[csr-csr]
tests/test_x.py::test_setter_view[csc-csr]
tests/test_x.py::test_setter_view[csr_array-csr]
tests/test_x.py::test_setter_view[csc_array-csr]
tests/test_x.py::test_setter_view[ndarray-csr]
  /nix/store/ii5bnvgqqyd3hlqdg63a7ik16v7qi3ri-python3.13-scipy-1.16.0/lib/python3.13/site-packages/scipy/sparse/_index.py:201: SparseEfficiencyWarning: Changing the sparsity structure of a csr_matrix is expensive. lil and dok are more efficient.
    self._set_arrayXarray_sparse(i, j, x)

tests/test_x.py::test_setter_view[csr_array-csr_array]
tests/test_x.py::test_setter_view[csr-csr_array]
tests/test_x.py::test_setter_view[csc-csr_array]
tests/test_x.py::test_setter_view[csc_array-csr_array]
tests/test_x.py::test_setter_view[ndarray-csr_array]
  /nix/store/ii5bnvgqqyd3hlqdg63a7ik16v7qi3ri-python3.13-scipy-1.16.0/lib/python3.13/site-packages/scipy/sparse/_index.py:201: SparseEfficiencyWarning: Changing the sparsity structure of a csr_array is expensive. lil and dok are more efficient.
    self._set_arrayXarray_sparse(i, j, x)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_io_elementwise.py::test_read_lazy_2d_chunk_kwargs[zarr-csc-chunks12-expected_chunksize12] - AssertionError:
= 1 failed, 3259 passed, 23 skipped, 74 xfailed, 303 warnings in 288.05s (0:04:48) =</pre>

python313Packages.lancedb
<pre>   Compiling datafusion-optimizer v45.0.0
   Compiling datafusion-functions-nested v45.0.0
   Compiling datafusion-catalog v45.0.0
   Compiling datafusion-physical-optimizer v45.0.0
   Compiling datafusion-functions-table v45.0.0
   Compiling datafusion v45.0.0
   Compiling lance-arrow v0.25.0
   Compiling lance-core v0.25.0
   Compiling lance-testing v0.25.0
   Compiling lance-io v0.25.0
   Compiling lance-datafusion v0.25.0
   Compiling lance v0.25.0
   Compiling lancedb v0.18.2-beta.1 (/build/source/rust/lancedb)
error: could not compile `lancedb-python` (lib)

Caused by:
  process didn't exit successfully: `rustc --crate-name _lancedb --edition=2021 python/src/lib.rs --error-format=json --json=diagnostic-rendered-ansi,artifacts,future-incompat --crate-type cdylib --emit=dep-info,link -C opt-level=3 -C lto=fat -C codegen-units=1 --cfg 'feature="default"' --cfg 'feature="remote"' --check-cfg 'cfg(docsrs,test)' --check-cfg 'cfg(feature, values("default", "fp16kernels", "remote"))' -C metadata=21a76d0ce7ea8f91 --out-dir /build/source/target/x86_64-unknown-linux-gnu/release/deps --target x86_64-unknown-linux-gnu -C linker=/nix/store/67x7pknz0qa2j16x02idf0x98lpcspah-gcc-wrapper-14.3.0/bin/cc -C strip=debuginfo -L dependency=/build/source/target/x86_64-unknown-linux-gnu/release/deps -L dependency=/build/source/target/release/deps --extern arrow=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libarrow-1292ed8ea484fe1b.rlib --extern env_logger=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libenv_logger-31633cef904e4359.rlib --extern futures=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libfutures-56e0233d3b124a8b.rlib --extern lancedb=/build/source/target/x86_64-unknown-linux-gnu/release/deps/liblancedb-91519a164d8f6855.rlib --extern pin_project=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libpin_project-a8067e483c650a62.rlib --extern pyo3=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libpyo3-0e53992517909f4c.rlib --extern pyo3_async_runtimes=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libpyo3_async_runtimes-bd09da20590289c1.rlib --extern tokio=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libtokio-24f7b73880b6d00a.rlib -C strip=symbols -Cforce-frame-pointers=yes -C target-cpu=haswell -C target-feature=+avx2,+fma,+f16c '-Wclippy::all' '-Wclippy::style' '-Wclippy::fallible_impl_from' '-Wclippy::manual_let_else' '-Wclippy::redundant_pub_crate' '-Wclippy::string_add_assign' '-Wclippy::string_add' '-Wclippy::string_lit_as_bytes' '-Wclippy::string_to_string' '-Wclippy::use_self' '-Dclippy::cargo' '-Dclippy::dbg_macro' '-Aclippy::multiple-crate-versions' '-Aclippy::wildcard_dependencies' -L native=/build/source/target/x86_64-unknown-linux-gnu/release/build/zstd-sys-c9c7c8b22b382a81/out -L native=/build/source/target/x86_64-unknown-linux-gnu/release/build/aws-lc-sys-54d6b3c1ac312918/out -L native=/build/source/target/x86_64-unknown-linux-gnu/release/build/ring-9ed8283a46b3b070/out -L native=/build/source/target/x86_64-unknown-linux-gnu/release/build/blake3-4c8546fbd2d94067/out -L native=/build/source/target/x86_64-unknown-linux-gnu/release/build/blake3-4c8546fbd2d94067/out` (signal: 15, SIGTERM: termination signal)
💥 maturin failed
  Caused by: Failed to build a native library through cargo
  Caused by: Cargo build finished with "exit status: 101": `env -u CARGO PYO3_ENVIRONMENT_SIGNATURE="cpython-3.13-64bit" PYO3_PYTHON="/nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/bin/python3.13" PYTHON_SYS_EXECUTABLE="/nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/bin/python3.13" "cargo" "rustc" "--jobs" "32" "--target" "x86_64-unknown-linux-gnu" "--message-format" "json-render-diagnostics" "--offline" "--manifest-path" "/build/source/python/Cargo.toml" "--release" "--lib" "--" "-C" "strip=symbols"`</pre>

python313Packages.mmcv
<pre>    ...<11 lines>...
        with_cuda=with_cuda,
        ^^^^^^^^^^^^^^^^^^^^
        with_sycl=with_sycl)
        ^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/npf3qpq8w7mk21l0af6jk5m62wk0nbcg-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/utils/cpp_extension.py", line 2159, in _write_ninja_file_and_compile_objects
    _run_ninja_build(
    ~~~~~~~~~~~~~~~~^
        build_directory,
        ^^^^^^^^^^^^^^^^
    ...<2 lines>...
        # that failed to build but there isn't a good way to get it here.
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
        error_prefix='Error compiling objects for extension')
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/npf3qpq8w7mk21l0af6jk5m62wk0nbcg-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/utils/cpp_extension.py", line 2522, in _run_ninja_build
    raise RuntimeError(message) from e
RuntimeError: Error compiling objects for extension

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
