From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnx: 1.20.0 -> 1.20.1
Date: Sat, 10 Jan 2026 23:52:46 +0000
Message-ID: <478567.c3733697853@nixpkgs.nixlore.dev>
In-Reply-To: <478567@nixpkgs.nixlore.dev>
References: <478567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478567#issuecomment-3733697853
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 478567`
Commit: `ecaed02ea8626c5ee85d305648297f4bf1a1ab10`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- python313Packages.clu
- python313Packages.clu.dist
- python313Packages.dm-sonnet
- python313Packages.dm-sonnet.dist
- python314Packages.pytorch-pfn-extras
- python314Packages.pytorch-pfn-extras.dist

  :white_check_mark: 172 packages built:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- babeldoc
- babeldoc.dist
- calibre
- deface
- deface.dist
- exo
- exo.dist
- immich-machine-learning
- immich-machine-learning.dist
- minari (python313Packages.minari)
- minari.dist (python313Packages.minari.dist)
- onnx
- onnx.dist
- open-webui
- open-webui.dist
- piper-tts
- piper-tts.dist
- python313Packages.ale-py
- python313Packages.ale-py.dist
- python313Packages.arviz
- python313Packages.arviz.dist
- python313Packages.bambi
- python313Packages.bambi.dist
- python313Packages.brax
- python313Packages.brax.dist
- python313Packages.corner
- python313Packages.corner.dist
- python313Packages.dalle-mini
- python313Packages.dalle-mini.dist
- python313Packages.deepface
- python313Packages.deepface.dist
- python313Packages.distrax
- python313Packages.distrax.dist
- python313Packages.edward
- python313Packages.edward.dist
- python313Packages.evosax
- python313Packages.evosax.dist
- python313Packages.flax
- python313Packages.flax.dist
- python313Packages.flowjax
- python313Packages.flowjax.dist
- python313Packages.gymnasium
- python313Packages.gymnasium.dist
- python313Packages.insightface
- python313Packages.insightface.dist
- python313Packages.keras
- python313Packages.keras.dist
- python313Packages.langchain-huggingface
- python313Packages.langchain-huggingface.dist
- python313Packages.lerobot
- python313Packages.lerobot.dist
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-embeddings-huggingface.dist
- python313Packages.llm-sentence-transformers
- python313Packages.llm-sentence-transformers.dist
- python313Packages.manifest-ml
- python313Packages.manifest-ml.dist
- python313Packages.mhcflurry
- python313Packages.mhcflurry.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mtcnn
- python313Packages.mtcnn.dist
- python313Packages.numpyro
- python313Packages.numpyro.dist
- python313Packages.nutpie
- python313Packages.nutpie.dist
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
- python313Packages.optimum-onnx
- python313Packages.optimum-onnx.dist
- python313Packages.pettingzoo
- python313Packages.pettingzoo.dist
- python313Packages.pymc
- python313Packages.pymc.dist
- python313Packages.pytensor
- python313Packages.pytensor.dist
- python313Packages.pytorch-pfn-extras
- python313Packages.pytorch-pfn-extras.dist
- python313Packages.retinaface
- python313Packages.retinaface.dist
- python313Packages.rlax
- python313Packages.rlax.dist
- python313Packages.sentence-transformers
- python313Packages.sentence-transformers.dist
- python313Packages.shimmy
- python313Packages.shimmy.dist
- python313Packages.skl2onnx
- python313Packages.skl2onnx.dist
- python313Packages.skrl
- python313Packages.skrl.dist
- python313Packages.stable-baselines3
- python313Packages.stable-baselines3.dist
- python313Packages.tensorflow-probability
- python313Packages.tensorflow-probability.dist
- python313Packages.tf2onnx
- python313Packages.tf2onnx.dist
- python313Packages.tianshou
- python313Packages.tianshou.dist
- python313Packages.tinygrad
- python313Packages.tinygrad.dist
- python313Packages.torchrl
- python313Packages.torchrl.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python313Packages.tyro
- python313Packages.tyro.dist
- python313Packages.ultralytics
- python313Packages.ultralytics.dist
- python313Packages.unsloth
- python313Packages.unsloth-zoo
- python313Packages.unsloth-zoo.dist
- python313Packages.unsloth.dist
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- python313Packages.vmas
- python313Packages.vmas.dist
- python313Packages.vqgan-jax
- python313Packages.vqgan-jax.dist
- python313Packages.waymax
- python313Packages.waymax.dist
- python314Packages.insightface
- python314Packages.insightface.dist
- python314Packages.langchain-huggingface
- python314Packages.langchain-huggingface.dist
- python314Packages.llm-sentence-transformers
- python314Packages.llm-sentence-transformers.dist
- python314Packages.manifest-ml
- python314Packages.manifest-ml.dist
- python314Packages.onnx
- python314Packages.onnx.dist
- python314Packages.onnxconverter-common
- python314Packages.onnxconverter-common.dist
- python314Packages.onnxmltools
- python314Packages.onnxmltools.dist
- python314Packages.onnxruntime-tools
- python314Packages.onnxruntime-tools.dist
- python314Packages.onnxslim
- python314Packages.onnxslim.dist
- python314Packages.optimum-onnx
- python314Packages.optimum-onnx.dist
- python314Packages.sentence-transformers
- python314Packages.sentence-transformers.dist
- python314Packages.skl2onnx
- python314Packages.skl2onnx.dist
- python314Packages.txtai
- python314Packages.txtai.dist
- python314Packages.ultralytics
- python314Packages.ultralytics.dist
- python314Packages.unstructured-inference
- python314Packages.unstructured-inference.dist
- rocmPackages.migraphx
- rocmPackages.mivisionx (rocmPackages.mivisionx-hip)
- unbook
- unstructured-api
- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim
- wyoming-piper
- wyoming-piper.dist

---

Error logs: `x86_64-linux`

python314Packages.pytorch-pfn-extras
<pre>when serializing pytorch_pfn_extras.profiler._tracing.ChromeTracer object
when serializing dict item &#x27;_tracer&#x27;
when serializing pytorch_pfn_extras.profiler._tracing.TraceableDataset state
when serializing pytorch_pfn_extras.profiler._tracing.TraceableDataset object
when serializing tuple item 1
when serializing dict item &#x27;_args&#x27;
when serializing multiprocessing.context.Process state
when serializing multiprocessing.context.Process object
FAILED tests/pytorch_pfn_extras_tests/profiler_tests/test_time_summary.py::test_report_from_other_process - TypeError: cannot pickle &#x27;_thread.lock&#x27; object
when serializing dict item &#x27;_summary_lock&#x27;
when serializing pytorch_pfn_extras.profiler._time_summary.TimeSummary state
when serializing pytorch_pfn_extras.profiler._time_summary.TimeSummary object
when serializing tuple item 0
when serializing dict item &#x27;_args&#x27;
when serializing multiprocessing.context.Process state
when serializing multiprocessing.context.Process object
FAILED tests/pytorch_pfn_extras_tests/profiler_tests/test_time_summary.py::test_global_summary - AssertionError: assert &#x27;foo&#x27; in {}
 +  where {} = compute_mean()
 +    where compute_mean = &lt;pytorch_pfn_extras.reporting.DictSummary object at 0x7ffbc6ad3890&gt;.compute_mean
==== 4 failed, 2011 passed, 65 skipped, 194 deselected in 183.74s (0:03:03) ====</pre>
