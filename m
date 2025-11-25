From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.transformers: 4.57.1 -> 4.57.3
Date: Tue, 25 Nov 2025 23:56:56 +0000
Message-ID: <465054.c3578108987@nixpkgs.nixlore.dev>
In-Reply-To: <465054@nixpkgs.nixlore.dev>
References: <465054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465054#issuecomment-3578108987
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 465054`
Commit: `67b8e91cb14eb1e67b13a45923b701565142f503`

---
### `x86_64-linux`

  :x: 18 packages failed to build:

- python312Packages.docling-ibm-models
- python312Packages.docling-ibm-models.dist
- python312Packages.gradio
- python312Packages.gradio.dist
- python312Packages.smolagents
- python312Packages.smolagents.dist
- python312Packages.txtai
- python312Packages.txtai.dist
- python313Packages.docling-ibm-models
- python313Packages.docling-ibm-models.dist
- python313Packages.gradio
- python313Packages.gradio.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- rembg
- rembg.dist

  :white_check_mark: 265 packages built:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- alpaca
- exo
- exo.dist
- frigate
- home-assistant-component-tests.tami4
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
- python312Packages.argos-translate-files
- python312Packages.argos-translate-files.dist
- python312Packages.argostranslate
- python312Packages.argostranslate.dist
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
- python312Packages.docling-core
- python312Packages.docling-core.dist
- python312Packages.faster-whisper
- python312Packages.faster-whisper.dist
- python312Packages.gliner
- python312Packages.gliner.dist
- python312Packages.guidance
- python312Packages.guidance.dist
- python312Packages.k-diffusion
- python312Packages.k-diffusion.dist
- python312Packages.kokoro
- python312Packages.kokoro.dist
- python312Packages.kserve
- python312Packages.kserve.dist
- python312Packages.lacuscore
- python312Packages.lacuscore.dist
- python312Packages.langchain-huggingface
- python312Packages.langchain-huggingface.dist
- python312Packages.lerobot
- python312Packages.lerobot.dist
- python312Packages.libretranslate
- python312Packages.libretranslate.dist
- python312Packages.llama-index-embeddings-huggingface
- python312Packages.llama-index-embeddings-huggingface.dist
- python312Packages.llama-index-llms-openai-like
- python312Packages.llama-index-llms-openai-like.dist
- python312Packages.llama-index-node-parser-docling
- python312Packages.llama-index-node-parser-docling.dist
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
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mmengine
- python312Packages.mmengine.dist
- python312Packages.open-clip-torch
- python312Packages.open-clip-torch.dist
- python312Packages.optimum
- python312Packages.optimum.dist
- python312Packages.outlines
- python312Packages.outlines-core
- python312Packages.outlines-core.dist
- python312Packages.outlines.dist
- python312Packages.peacasso
- python312Packages.peacasso.dist
- python312Packages.peft
- python312Packages.peft.dist
- python312Packages.pypasser
- python312Packages.pypasser.dist
- python312Packages.pytorch-tokenizers
- python312Packages.pytorch-tokenizers.dist
- python312Packages.sentence-transformers
- python312Packages.sentence-transformers.dist
- python312Packages.skorch
- python312Packages.skorch.dist
- python312Packages.spacy-transformers
- python312Packages.spacy-transformers.dist
- python312Packages.speechrecognition
- python312Packages.speechrecognition.dist
- python312Packages.stanza
- python312Packages.stanza.dist
- python312Packages.tami4edgeapi
- python312Packages.tami4edgeapi.dist
- python312Packages.tinygrad
- python312Packages.tinygrad.dist
- python312Packages.torchao
- python312Packages.torchao.dist
- python312Packages.torchinfo
- python312Packages.torchinfo.dist
- python312Packages.torchrl
- python312Packages.torchrl.dist
- python312Packages.torchtune
- python312Packages.torchtune.dist
- python312Packages.transformers
- python312Packages.transformers.dist
- python312Packages.translatehtml
- python312Packages.translatehtml.dist
- python312Packages.trl
- python312Packages.trl.dist
- python312Packages.unsloth
- python312Packages.unsloth-zoo
- python312Packages.unsloth-zoo.dist
- python312Packages.unsloth.dist
- python312Packages.unstructured-inference
- python312Packages.unstructured-inference.dist
- vllm (python312Packages.vllm)
- vllm.dist (python312Packages.vllm.dist)
- python312Packages.vqgan-jax
- python312Packages.vqgan-jax.dist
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
- python313Packages.dalle-mini
- python313Packages.dalle-mini.dist
- python313Packages.deepsearch-toolkit
- python313Packages.deepsearch-toolkit.dist
- python313Packages.docling-core
- python313Packages.docling-core.dist
- python313Packages.faster-whisper
- python313Packages.faster-whisper.dist
- python313Packages.gliner
- python313Packages.gliner.dist
- python313Packages.guidance
- python313Packages.guidance.dist
- python313Packages.k-diffusion
- python313Packages.k-diffusion.dist
- python313Packages.kokoro
- python313Packages.kokoro.dist
- python313Packages.kserve
- python313Packages.kserve.dist
- python313Packages.lacuscore
- python313Packages.lacuscore.dist
- python313Packages.langchain-huggingface
- python313Packages.langchain-huggingface.dist
- python313Packages.lerobot
- python313Packages.lerobot.dist
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-embeddings-huggingface.dist
- python313Packages.llama-index-llms-openai-like
- python313Packages.llama-index-llms-openai-like.dist
- python313Packages.llama-index-node-parser-docling
- python313Packages.llama-index-node-parser-docling.dist
- python313Packages.llguidance
- python313Packages.llguidance.dist
- python313Packages.llm-sentence-transformers
- python313Packages.llm-sentence-transformers.dist
- python313Packages.lm-eval
- python313Packages.lm-eval.dist
- python313Packages.manga-ocr
- python313Packages.manga-ocr.dist
- python313Packages.manifest-ml
- python313Packages.manifest-ml.dist
- python313Packages.markitdown
- python313Packages.markitdown.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.open-clip-torch
- python313Packages.open-clip-torch.dist
- python313Packages.optimum
- python313Packages.optimum.dist
- python313Packages.outlines
- python313Packages.outlines-core
- python313Packages.outlines-core.dist
- python313Packages.outlines.dist
- python313Packages.peacasso
- python313Packages.peacasso.dist
- python313Packages.peft
- python313Packages.peft.dist
- python313Packages.pypasser
- python313Packages.pypasser.dist
- python313Packages.pytorch-tokenizers
- python313Packages.pytorch-tokenizers.dist
- python313Packages.sentence-transformers
- python313Packages.sentence-transformers.dist
- python313Packages.spacy-transformers
- python313Packages.spacy-transformers.dist
- python313Packages.speechrecognition
- python313Packages.speechrecognition.dist
- python313Packages.stanza
- python313Packages.stanza.dist
- python313Packages.tami4edgeapi
- python313Packages.tami4edgeapi.dist
- python313Packages.tinygrad
- python313Packages.tinygrad.dist
- python313Packages.torchao
- python313Packages.torchao.dist
- python313Packages.torchinfo
- python313Packages.torchinfo.dist
- python313Packages.torchrl
- python313Packages.torchrl.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist
- python313Packages.transformers
- python313Packages.transformers.dist
- python313Packages.translatehtml
- python313Packages.translatehtml.dist
- python313Packages.trl
- python313Packages.trl.dist
- python313Packages.unsloth
- python313Packages.unsloth-zoo
- python313Packages.unsloth-zoo.dist
- python313Packages.unsloth.dist
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- python313Packages.vllm
- python313Packages.vllm.dist
- python313Packages.vqgan-jax
- python313Packages.vqgan-jax.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- python313Packages.xgrammar
- python313Packages.xgrammar.dist
- rclip
- rclip.dist
- rlama
- tts
- tts.dist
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

python312Packages.docling-ibm-models
<pre>adding &#x27;docling_ibm_models/tableformer/utils/mem_monitor.py&#x27;
adding &#x27;docling_ibm_models/tableformer/utils/utils.py&#x27;
adding &#x27;docling_ibm_models-3.9.1.dist-info/licenses/LICENSE&#x27;
adding &#x27;docling_ibm_models-3.9.1.dist-info/METADATA&#x27;
adding &#x27;docling_ibm_models-3.9.1.dist-info/WHEEL&#x27;
adding &#x27;docling_ibm_models-3.9.1.dist-info/top_level.txt&#x27;
adding &#x27;docling_ibm_models-3.9.1.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built docling_ibm_models-3.9.1-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/docling_ibm_models-3.9.1...OK
Repacking wheel as ./docling_ibm_models-3.9.1-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for docling_ibm_models-3.9.1-py3-none-any.whl
  - pillow&lt;12.0.0,&gt;=10.0.0 not satisfied by version 12.0.0</pre>

python312Packages.gradio
<pre>js/chatbot -&gt; dist
js/core -&gt; dist
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built gradio-5.38.2-py3-none-any.whl
Finished creating a wheel...
deleting: gradio/_frontend_code/lite/examples/transformers_basic/run.py
/build/source/dist /build/source
Unpacking to: unpacked/gradio-5.38.2...OK
Repacking wheel as ./gradio-5.38.2-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
buildPhase completed in 4 minutes 5 seconds
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for gradio-5.38.2-py3-none-any.whl
  - pillow&lt;12.0,&gt;=8.0 not satisfied by version 12.0.0</pre>
