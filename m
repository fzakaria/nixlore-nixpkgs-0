From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.safetensors: 0.6.1 -> 0.6.2
Date: Fri, 08 Aug 2025 16:56:54 +0000
Message-ID: <432019.c3168703136@nixpkgs.nixlore.dev>
In-Reply-To: <432019@nixpkgs.nixlore.dev>
References: <432019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432019#issuecomment-3168703136
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 432019`
Commit: `6238ed3a0f8e3fcca4d3b8ba52afaae14c99cfa9`

---
### `x86_64-linux`

  :x: 22 packages failed to build:

- python312Packages.arviz
- python312Packages.arviz.dist
- python312Packages.bambi
- python312Packages.bambi.dist
- python312Packages.corner
- python312Packages.corner.dist
- python312Packages.flowjax
- python312Packages.flowjax.dist
- python312Packages.numpyro
- python312Packages.numpyro.dist
- python312Packages.nutpie
- python312Packages.nutpie.dist
- python312Packages.pymc
- python312Packages.pymc.dist
- python312Packages.stable-baselines3
- python312Packages.stable-baselines3.dist
- python312Packages.torchao
- python312Packages.torchao.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.torchao
- python313Packages.torchao.dist

  :white_check_mark: 300 packages built:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- alpaca
- docling (python313Packages.docling)
- docling-serve (python313Packages.docling-serve)
- docling-serve.dist (python313Packages.docling-serve.dist)
- docling.dist (python313Packages.docling.dist)
- exo
- exo.dist
- frigate
- lacus
- lacus.dist
- libretranslate (python313Packages.libretranslate)
- libretranslate.dist (python313Packages.libretranslate.dist)
- mokuro
- mokuro.dist
- newelle
- open-webui
- open-webui.dist
- owocr
- owocr.dist
- python312Packages.accelerate
- python312Packages.accelerate.dist
- python312Packages.ale-py
- python312Packages.ale-py.dist
- python312Packages.argos-translate-files
- python312Packages.argos-translate-files.dist
- python312Packages.argostranslate
- python312Packages.argostranslate.dist
- python312Packages.brax
- python312Packages.brax.dist
- python312Packages.cleanlab
- python312Packages.cleanlab.dist
- python312Packages.colbert-ai
- python312Packages.colbert-ai.dist
- python312Packages.compressed-tensors
- python312Packages.compressed-tensors.dist
- python312Packages.ctranslate2
- python312Packages.ctranslate2.dist
- python312Packages.dalle-mini
- python312Packages.dalle-mini.dist
- python312Packages.deepsearch-toolkit
- python312Packages.deepsearch-toolkit.dist
- python312Packages.diffusers
- python312Packages.diffusers.dist
- python312Packages.docling
- python312Packages.docling-core
- python312Packages.docling-core.dist
- python312Packages.docling-ibm-models
- python312Packages.docling-ibm-models.dist
- python312Packages.docling-jobkit
- python312Packages.docling-jobkit.dist
- python312Packages.docling-parse
- python312Packages.docling-parse.dist
- python312Packages.docling-serve
- python312Packages.docling-serve.dist
- python312Packages.docling.dist
- python312Packages.effdet
- python312Packages.effdet.dist
- python312Packages.evosax
- python312Packages.evosax.dist
- python312Packages.faster-whisper
- python312Packages.faster-whisper.dist
- python312Packages.flax
- python312Packages.flax.dist
- python312Packages.gliner
- python312Packages.gliner.dist
- python312Packages.gradio
- python312Packages.gradio-client
- python312Packages.gradio-client.dist
- python312Packages.gradio-pdf
- python312Packages.gradio-pdf.dist
- python312Packages.gradio.dist
- python312Packages.guidance
- python312Packages.guidance.dist
- python312Packages.gymnasium
- python312Packages.gymnasium.dist
- python312Packages.k-diffusion
- python312Packages.k-diffusion.dist
- python312Packages.kokoro
- python312Packages.kokoro.dist
- python312Packages.lacuscore
- python312Packages.lacuscore.dist
- python312Packages.langchain-huggingface
- python312Packages.langchain-huggingface.dist
- python312Packages.libretranslate
- python312Packages.libretranslate.dist
- python312Packages.llama-index-embeddings-huggingface
- python312Packages.llama-index-embeddings-huggingface.dist
- python312Packages.llama-index-llms-openai-like
- python312Packages.llama-index-llms-openai-like.dist
- python312Packages.llguidance
- python312Packages.llguidance.dist
- python312Packages.llm-sentence-transformers
- python312Packages.llm-sentence-transformers.dist
- python312Packages.lm-eval
- python312Packages.lm-eval.dist
- python312Packages.manga-ocr
- python312Packages.manga-ocr.dist
- python312Packages.manifest-ml
- python312Packages.manifest-ml.dist
- python312Packages.markitdown
- python312Packages.markitdown.dist
- python312Packages.minari
- python312Packages.minari.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mmengine
- python312Packages.mmengine.dist
- python312Packages.open-clip-torch
- python312Packages.open-clip-torch.dist
- python312Packages.optimum
- python312Packages.optimum.dist
- python312Packages.orbax-checkpoint
- python312Packages.orbax-checkpoint.dist
- python312Packages.outlines
- python312Packages.outlines-core
- python312Packages.outlines-core.dist
- python312Packages.outlines.dist
- python312Packages.peacasso
- python312Packages.peacasso.dist
- python312Packages.peft
- python312Packages.peft.dist
- python312Packages.pettingzoo
- python312Packages.pettingzoo.dist
- python312Packages.safetensors
- python312Packages.safetensors.dist
- python312Packages.sentence-transformers
- python312Packages.sentence-transformers.dist
- python312Packages.shimmy
- python312Packages.shimmy.dist
- python312Packages.skorch
- python312Packages.skorch.dist
- python312Packages.skrl
- python312Packages.skrl.dist
- python312Packages.smolagents
- python312Packages.smolagents.dist
- python312Packages.spacy-transformers
- python312Packages.spacy-transformers.dist
- python312Packages.speechrecognition
- python312Packages.speechrecognition.dist
- python312Packages.stanza
- python312Packages.stanza.dist
- python312Packages.staticvectors
- python312Packages.staticvectors.dist
- python312Packages.tianshou
- python312Packages.tianshou.dist
- python312Packages.timm
- python312Packages.timm.dist
- python312Packages.tinygrad
- python312Packages.tinygrad.dist
- python312Packages.torchinfo
- python312Packages.torchinfo.dist
- python312Packages.transformers
- python312Packages.transformers.dist
- python312Packages.translatehtml
- python312Packages.translatehtml.dist
- python312Packages.trl
- python312Packages.trl.dist
- python312Packages.txtai
- python312Packages.txtai.dist
- python312Packages.tyro
- python312Packages.tyro.dist
- python312Packages.unsloth
- python312Packages.unsloth-zoo
- python312Packages.unsloth-zoo.dist
- python312Packages.unsloth.dist
- python312Packages.unstructured-inference
- python312Packages.unstructured-inference.dist
- python312Packages.viser
- python312Packages.viser.dist
- python312Packages.vqgan-jax
- python312Packages.vqgan-jax.dist
- python312Packages.waymax
- python312Packages.waymax.dist
- python312Packages.whisperx
- python312Packages.whisperx.dist
- python312Packages.xgrammar
- python312Packages.xgrammar.dist
- python313Packages.accelerate
- python313Packages.accelerate.dist
- python313Packages.argos-translate-files
- python313Packages.argos-translate-files.dist
- python313Packages.argostranslate
- python313Packages.argostranslate.dist
- python313Packages.colbert-ai
- python313Packages.colbert-ai.dist
- python313Packages.compressed-tensors
- python313Packages.compressed-tensors.dist
- python313Packages.ctranslate2
- python313Packages.ctranslate2.dist
- python313Packages.deepsearch-toolkit
- python313Packages.deepsearch-toolkit.dist
- python313Packages.diffusers
- python313Packages.diffusers.dist
- python313Packages.docling-core
- python313Packages.docling-core.dist
- python313Packages.docling-ibm-models
- python313Packages.docling-ibm-models.dist
- python313Packages.docling-jobkit
- python313Packages.docling-jobkit.dist
- python313Packages.docling-parse
- python313Packages.docling-parse.dist
- python313Packages.effdet
- python313Packages.effdet.dist
- python313Packages.faster-whisper
- python313Packages.faster-whisper.dist
- python313Packages.gliner
- python313Packages.gliner.dist
- python313Packages.gradio
- python313Packages.gradio-client
- python313Packages.gradio-client.dist
- python313Packages.gradio-pdf
- python313Packages.gradio-pdf.dist
- python313Packages.gradio.dist
- python313Packages.k-diffusion
- python313Packages.k-diffusion.dist
- python313Packages.kokoro
- python313Packages.kokoro.dist
- python313Packages.lacuscore
- python313Packages.lacuscore.dist
- python313Packages.langchain-huggingface
- python313Packages.langchain-huggingface.dist
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-embeddings-huggingface.dist
- python313Packages.llama-index-llms-openai-like
- python313Packages.llama-index-llms-openai-like.dist
- python313Packages.llm-sentence-transformers
- python313Packages.llm-sentence-transformers.dist
- python313Packages.manga-ocr
- python313Packages.manga-ocr.dist
- python313Packages.manifest-ml
- python313Packages.manifest-ml.dist
- python313Packages.markitdown
- python313Packages.markitdown.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.open-clip-torch
- python313Packages.open-clip-torch.dist
- python313Packages.optimum
- python313Packages.optimum.dist
- python313Packages.orbax-checkpoint
- python313Packages.orbax-checkpoint.dist
- python313Packages.outlines
- python313Packages.outlines-core
- python313Packages.outlines-core.dist
- python313Packages.outlines.dist
- python313Packages.peacasso
- python313Packages.peacasso.dist
- python313Packages.peft
- python313Packages.peft.dist
- python313Packages.safetensors
- python313Packages.safetensors.dist
- python313Packages.sentence-transformers
- python313Packages.sentence-transformers.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- python313Packages.spacy-transformers
- python313Packages.spacy-transformers.dist
- python313Packages.speechrecognition
- python313Packages.speechrecognition.dist
- python313Packages.stanza
- python313Packages.stanza.dist
- python313Packages.staticvectors
- python313Packages.staticvectors.dist
- python313Packages.timm
- python313Packages.timm.dist
- python313Packages.tinygrad
- python313Packages.tinygrad.dist
- python313Packages.torchinfo
- python313Packages.torchinfo.dist
- python313Packages.transformers
- python313Packages.transformers.dist
- python313Packages.translatehtml
- python313Packages.translatehtml.dist
- python313Packages.trl
- python313Packages.trl.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- python313Packages.xgrammar
- python313Packages.xgrammar.dist
- rclip
- rclip.dist
- rembg
- rembg.dist
- rlama
- unstructured-api
- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim
- whisper-ctranslate2
- whisper-ctranslate2.dist
- wyoming-faster-whisper
- wyoming-faster-whisper.dist

---

Error logs: `x86_64-linux`

python312Packages.numpyro
<pre>test/contrib/test_infer_discrete.py::test_distribution_3_simple[0]
test/contrib/test_infer_discrete.py::test_distribution_3_simple[1]
test/contrib/test_infer_discrete.py::test_distribution_3[0]
test/contrib/test_infer_discrete.py::test_distribution_3[1]
test/contrib/test_infer_discrete.py::test_mcmc_model_side_enumeration[1-model_zzxx]
  /nix/store/9fz60xkkkqny8iwwy2mmr1wra2k1a7zd-python3.12-jax-0.6.2/lib/python3.12/site-packages/jax/_src/linear_util.py:396: DeprecationWarning: Passing arguments 'a', 'a_min' or 'a_max' to jax.numpy.clip is deprecated. Please use 'arr', 'min' or 'max' respectively instead.
    ans = _fun(*args, **kwargs)

test/contrib/test_tfp.py::test_logistic_regression
test/contrib/test_tfp.py::test_beta_bernoulli
  /nix/store/rz1l9nf2nih1jxf8j40cjr9r8xabmzmh-python3.12-tensorflow-probability-0.25.0/lib/python3.12/site-packages/tensorflow_probability/python/internal/backend/jax/random_generators.py:285: DeprecationWarning: shape requires ndarray or scalar arguments, got <class 'NoneType'> at position 0. In a future JAX release this will be an error.
    final_rank = max([len(shape), len(np.shape(minval)), len(np.shape(maxval))])

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/test_distributions.py::test_dirichlet_multinomial_log_prob[batch_shape2-10]
FAILED test/test_distributions.py::test_mean_var[BetaProportion-<lambda>-params9]
FAILED test/test_distributions.py::test_log_prob_gradient[GaussianCopulaBeta-None-params37]
FAILED test/test_distributions.py::test_distribution_constraints[prepend_shape0-CirculantNormal-_circulant_to_scipy-params19]
= 4 failed, 7826 passed, 1722 skipped, 49 xfailed, 1 xpassed, 312 warnings in 1399.19s (0:23:19) =</pre>

python312Packages.stable-baselines3
<pre>pytest flags: -m pytest --ignore-glob=tests/test_cnn.py --ignore-glob=tests/test_dict_env.py --ignore-glob=tests/test_her.py --ignore-glob=tests/test_save_load.py -k not\ \(test_fps_logger\)\ and\ not\ \(test_make_atari_env\)\ and\ not\ \(test_vec_env_monitor_kwargs\)
============================= test session starts ==============================
platform linux -- Python 3.12.11, pytest-8.3.5, pluggy-1.6.0
rootdir: /build/source
configfile: pyproject.toml
plugins: hypothesis-6.131.17
collecting ...
collecting 17 items
collecting 550 items
collected 628 items / 35 deselected / 593 selected

tests/test_buffers.py ........ssss.....                                  [  2%]
tests/test_callbacks.py ..................                               [  5%]
tests/test_custom_policy.py .......................................      [ 12%]
tests/test_deterministic.py .....                                        [ 13%]
tests/test_distributions.py .................                            [ 16%]
tests/test_env_checker.py .....................                          [ 19%]
tests/test_envs.py ....................................                  [ 25%]
tests/test_gae.py ......................                                 [ 29%]
tests/test_identity.py .Terminated                 /nix/store/2i76abyx06asxr2k3rgsp8zx647qj38h-python3-3.12.11/bin/python3.12 "${flagsArray[@]}"</pre>

python312Packages.torchao
<pre>test/quantization/pt2e/test_quantize_pt2e_qat.py::TestQuantizePT2EQAT_ConvBn1d::test_qat_conv_bn_fusion_no_conv_bias
  /nix/store/zmzn9r6i0gz0wyzjpyy25in6cwdhp110-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/fx/graph.py:1179: UserWarning: erase_node(batch_norm_7) on an already erased node
    warnings.warn(f"erase_node({to_erase}) on an already erased node")

test/quantization/pt2e/test_x86inductor_quantizer.py::TestQuantizePT2EX86Inductor::test_set_module_name_and_module_type_with_mixed_configs
  /nix/store/cm46lfly7377zpx69nz057igz9g46d1n-python3.12-ao-0.11.0/lib/python3.12/site-packages/torchao/quantization/pt2e/quantizer/x86_inductor_quantizer.py:484: UserWarning: Mixed dynamic and static quantization config is not supported.
    warnings.warn(

test/quantization/pt2e/test_x86inductor_quantizer.py::TestQuantizePT2EX86Inductor::test_set_module_name_and_module_type_with_mixed_configs
  /nix/store/cm46lfly7377zpx69nz057igz9g46d1n-python3.12-ao-0.11.0/lib/python3.12/site-packages/torchao/quantization/pt2e/quantizer/x86_inductor_quantizer.py:383: UserWarning: Skip the quantization config for <class 'torch.nn.modules.linear.Linear'>.
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/integration/test_integration.py::TestSaveLoadMeta::test_save_load_int4woqtensors_2_cpu - FileNotFoundError: [Errno 2] No such file or directory: 'test.pth'
FAILED test/integration/test_integration.py::TestSaveLoadMeta::test_save_load_int8woqtensors_2_cpu - AssertionError: got sqnr: 42.0, expected: 35
assert tensor(-4.1875, dtype=torch.bfloat16) > 35
 +  where tensor(-4.1875, dtype=torch.bfloat16) = SQNR(tensor([[ 0.2793,  0.1689, -0.3027,  ...,  0.1719, -0.0005,  0.1670],\n        [-0.4121,  0.3691, -0.0134,  ...,  0.441... -0.1240,  0.1484],\n        [-0.1660,  0.3457,  0.1406,  ...,  0.0265,  0.5000,  0.4023]],\n       dtype=torch.bfloat16), tensor([[ 0.2852, -0.0610,  0.0957,  ...,  0.0649,  0.2197, -0.2139],\n        [ 0.2197,  0.1196,  0.0913,  ..., -0.098... -0.1846, -0.1240],\n        [ 0.2676,  0.4258,  0.2080,  ...,  0.3047,  0.1924, -0.3574]],\n       dtype=torch.bfloat16))
FAILED test/prototype/test_spinquant.py::test_spinquant_no_quantization[cpu]
==== 3 failed, 644 passed, 2148 skipped, 211 warnings in 4495.61s (1:14:55) ====</pre>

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

python313Packages.torchao
<pre>-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/integration/test_integration.py::TestSaveLoadMeta::test_save_load_int4woqtensors_2_cpu - torch._inductor.exc.InductorError: AssertionError: Pointwise(
  'cpu',
  torch.bfloat16,
  def inner_fn(index):
      i0 = index
      tmp0 = ops.load(arg1_1, i0)
      tmp1 = ops.to_dtype(tmp0, torch.bfloat16, src_dtype=torch.float32)
      return tmp1
  ,
  ranges=[32],
  origin_node=convert_element_type_3,
  origins=OrderedSet([convert_element_type_3])
)

Set TORCHDYNAMO_VERBOSE=1 for the internal stack trace (please do this especially if you're reporting a bug to PyTorch). For even more developer context, set TORCH_LOGS="+dynamo"
FAILED test/integration/test_integration.py::TestSaveLoadMeta::test_save_load_int8woqtensors_0_cpu - FileNotFoundError: [Errno 2] No such file or directory: 'test.pth'
FAILED test/prototype/test_spinquant.py::test_spinquant_no_quantization[cpu]
==== 3 failed, 644 passed, 2148 skipped, 211 warnings in 3942.26s (1:05:42) ====</pre>
