From: "osbm" <osbm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.transformers: 5.2.0 -> 5.3.0
Date: Thu, 05 Mar 2026 12:47:49 +0000
Message-ID: <496691.c4004820860@nixpkgs.nixlore.dev>
In-Reply-To: <496691@nixpkgs.nixlore.dev>
References: <496691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496691#issuecomment-4004820860
X-GitHub-Login: osbm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 496691`
Commit: `e9e4e359ac132ed3b6b38768c66f8d6bcbbd0a9f`

---
### `x86_64-linux`

  :fast_forward: 68 packages marked as broken and skipped:

- docling
- docling-serve
- docling-serve.dist
- docling.dist
- mistral-inference
- mistral-inference.dist
- python313Packages.docling
- python313Packages.docling-jobkit
- python313Packages.docling-jobkit.dist
- python313Packages.docling-mcp
- python313Packages.docling-mcp.dist
- python313Packages.docling-parse
- python313Packages.docling-parse.dist
- python313Packages.docling-serve
- python313Packages.docling-serve.dist
- python313Packages.docling.dist
- python313Packages.exllamav2
- python313Packages.exllamav2.dist
- python313Packages.exllamav3
- python313Packages.exllamav3.dist
- python313Packages.haystack-ai
- python313Packages.haystack-ai.dist
- python313Packages.llama-index-readers-docling
- python313Packages.llama-index-readers-docling.dist
- python313Packages.mamba-ssm
- python313Packages.mamba-ssm.dist
- python313Packages.mistral-inference
- python313Packages.mistral-inference.dist
- python313Packages.paddleocr
- python313Packages.paddleocr.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- python313Packages.speechbrain
- python313Packages.speechbrain.dist
- python313Packages.transformers_4
- python313Packages.transformers_4.dist
- python313Packages.whisperx
- python313Packages.whisperx.dist
- python314Packages.docling
- python314Packages.docling-jobkit
- python314Packages.docling-jobkit.dist
- python314Packages.docling-mcp
- python314Packages.docling-mcp.dist
- python314Packages.docling-parse
- python314Packages.docling-parse.dist
- python314Packages.docling-serve
- python314Packages.docling-serve.dist
- python314Packages.docling.dist
- python314Packages.exllamav2
- python314Packages.exllamav2.dist
- python314Packages.exllamav3
- python314Packages.exllamav3.dist
- python314Packages.haystack-ai
- python314Packages.haystack-ai.dist
- python314Packages.mamba-ssm
- python314Packages.mamba-ssm.dist
- python314Packages.mistral-inference
- python314Packages.mistral-inference.dist
- python314Packages.speechbrain
- python314Packages.speechbrain.dist
- python314Packages.transformers_4
- python314Packages.transformers_4.dist
- tabbyapi
- tabbyapi.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist
- whisperx
- whisperx.dist

  :x: 46 packages failed to build:

- open-interpreter (python313Packages.open-interpreter)
- open-interpreter.dist (python313Packages.open-interpreter.dist)
- openllm
- openllm.dist
- python313Packages.clu
- python313Packages.clu.dist
- python313Packages.dm-sonnet
- python313Packages.dm-sonnet.dist
- python313Packages.executorch
- python313Packages.executorch.dist
- python313Packages.gradio
- python313Packages.gradio.dist
- python313Packages.langchain-huggingface
- python313Packages.langchain-huggingface.dist
- python313Packages.langchain-mistralai
- python313Packages.langchain-mistralai.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- python313Packages.tensorflow-datasets
- python313Packages.tensorflow-datasets.dist
- python313Packages.torchrl
- python313Packages.torchrl.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python313Packages.unsloth
- python313Packages.unsloth-zoo
- python313Packages.unsloth-zoo.dist
- python313Packages.unsloth.dist
- python314Packages.gradio
- python314Packages.gradio.dist
- python314Packages.langchain-huggingface
- python314Packages.langchain-huggingface.dist
- python314Packages.langchain-mistralai
- python314Packages.langchain-mistralai.dist
- python314Packages.markitdown
- python314Packages.markitdown.dist
- python314Packages.open-interpreter
- python314Packages.open-interpreter.dist
- python314Packages.outlines-core
- python314Packages.outlines-core.dist
- python314Packages.smolagents
- python314Packages.smolagents.dist
- python314Packages.txtai
- python314Packages.txtai.dist
- rembg
- rembg.dist

  :white_check_mark: 430 packages built:

- aider-chat
- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-bedrock
- aider-chat-with-bedrock.dist
- aider-chat-with-browser
- aider-chat-with-browser.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- aider-chat-with-playwright
- aider-chat-with-playwright.dist
- aider-chat.dist
- alpaca
- babeldoc
- babeldoc.dist
- convertx
- crewai (python313Packages.crewai)
- crewai.dist (python313Packages.crewai.dist)
- datatrove
- datatrove.dist
- exo
- exo.dist
- gpt-cli
- gpt-cli.dist
- hns
- hns.dist
- immich-machine-learning
- immich-machine-learning.dist
- lacus
- lacus.dist
- libretranslate (python313Packages.libretranslate)
- libretranslate.dist (python313Packages.libretranslate.dist)
- litellm
- litellm.dist
- markitdown-mcp
- markitdown-mcp.dist
- minari (python313Packages.minari)
- minari.dist (python313Packages.minari.dist)
- mokuro
- mokuro.dist
- newelle
- nixpkgs-manual
- open-webui
- open-webui.dist
- owocr
- owocr.dist
- pocket-tts (python313Packages.pocket-tts)
- pocket-tts.dist (python313Packages.pocket-tts.dist)
- python313Packages.accelerate
- python313Packages.accelerate.dist
- python313Packages.argilla
- python313Packages.argilla.dist
- python313Packages.argos-translate-files
- python313Packages.argos-translate-files.dist
- python313Packages.argostranslate
- python313Packages.argostranslate.dist
- python313Packages.banks
- python313Packages.banks.dist
- python313Packages.chromadb
- python313Packages.chromadb.dist
- python313Packages.cleanvision
- python313Packages.cleanvision.dist
- python313Packages.cltk
- python313Packages.cltk.dist
- python313Packages.cohere
- python313Packages.cohere.dist
- python313Packages.colbert-ai
- python313Packages.colbert-ai.dist
- python313Packages.compressed-tensors
- python313Packages.compressed-tensors.dist
- python313Packages.ctranslate2
- python313Packages.ctranslate2.dist
- python313Packages.curated-transformers
- python313Packages.curated-transformers.dist
- python313Packages.datasets
- python313Packages.datasets.dist
- python313Packages.deepsearch-toolkit
- python313Packages.deepsearch-toolkit.dist
- python313Packages.diffusers
- python313Packages.diffusers.dist
- python313Packages.docling-core
- python313Packages.docling-core.dist
- python313Packages.docling-ibm-models
- python313Packages.docling-ibm-models.dist
- python313Packages.effdet
- python313Packages.effdet.dist
- python313Packages.evaluate
- python313Packages.evaluate.dist
- python313Packages.fastembed
- python313Packages.fastembed.dist
- python313Packages.faster-whisper
- python313Packages.faster-whisper.dist
- python313Packages.gliner
- python313Packages.gliner.dist
- python313Packages.gradio-client
- python313Packages.gradio-client.dist
- python313Packages.gradio-pdf
- python313Packages.gradio-pdf.dist
- python313Packages.guidance
- python313Packages.guidance.dist
- python313Packages.huggingface-hub
- python313Packages.huggingface-hub.dist
- python313Packages.k-diffusion
- python313Packages.k-diffusion.dist
- python313Packages.kagglehub
- python313Packages.kagglehub.dist
- python313Packages.kernels
- python313Packages.kernels.dist
- python313Packages.kokoro
- python313Packages.kokoro.dist
- python313Packages.kserve
- python313Packages.kserve-storage
- python313Packages.kserve-storage.dist
- python313Packages.kserve.dist
- python313Packages.lacuscore
- python313Packages.lacuscore.dist
- python313Packages.langchain-chroma
- python313Packages.langchain-chroma.dist
- python313Packages.lerobot
- python313Packages.lerobot.dist
- python313Packages.lida
- python313Packages.lida.dist
- python313Packages.litellm
- python313Packages.litellm.dist
- python313Packages.llama-cloud-services
- python313Packages.llama-cloud-services.dist
- python313Packages.llama-cpp-python
- python313Packages.llama-cpp-python.dist
- python313Packages.llama-index
- python313Packages.llama-index-cli
- python313Packages.llama-index-cli.dist
- python313Packages.llama-index-core
- python313Packages.llama-index-core.dist
- python313Packages.llama-index-embeddings-gemini
- python313Packages.llama-index-embeddings-gemini.dist
- python313Packages.llama-index-embeddings-google
- python313Packages.llama-index-embeddings-google.dist
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-embeddings-huggingface.dist
- python313Packages.llama-index-embeddings-ollama
- python313Packages.llama-index-embeddings-ollama.dist
- python313Packages.llama-index-embeddings-openai
- python313Packages.llama-index-embeddings-openai.dist
- python313Packages.llama-index-graph-stores-neo4j
- python313Packages.llama-index-graph-stores-neo4j.dist
- python313Packages.llama-index-graph-stores-neptune
- python313Packages.llama-index-graph-stores-neptune.dist
- python313Packages.llama-index-indices-managed-llama-cloud
- python313Packages.llama-index-indices-managed-llama-cloud.dist
- python313Packages.llama-index-legacy
- python313Packages.llama-index-legacy.dist
- python313Packages.llama-index-llms-ollama
- python313Packages.llama-index-llms-ollama.dist
- python313Packages.llama-index-llms-openai
- python313Packages.llama-index-llms-openai-like
- python313Packages.llama-index-llms-openai-like.dist
- python313Packages.llama-index-llms-openai.dist
- python313Packages.llama-index-multi-modal-llms-openai
- python313Packages.llama-index-multi-modal-llms-openai.dist
- python313Packages.llama-index-node-parser-docling
- python313Packages.llama-index-node-parser-docling.dist
- python313Packages.llama-index-readers-database
- python313Packages.llama-index-readers-database.dist
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-file.dist
- python313Packages.llama-index-readers-json
- python313Packages.llama-index-readers-json.dist
- python313Packages.llama-index-readers-llama-parse
- python313Packages.llama-index-readers-llama-parse.dist
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-s3.dist
- python313Packages.llama-index-readers-twitter
- python313Packages.llama-index-readers-twitter.dist
- python313Packages.llama-index-readers-txtai
- python313Packages.llama-index-readers-txtai.dist
- python313Packages.llama-index-readers-weather
- python313Packages.llama-index-readers-weather.dist
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-vector-stores-chroma.dist
- python313Packages.llama-index-vector-stores-google
- python313Packages.llama-index-vector-stores-google.dist
- python313Packages.llama-index-vector-stores-milvus
- python313Packages.llama-index-vector-stores-milvus.dist
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.llama-index-vector-stores-postgres.dist
- python313Packages.llama-index-vector-stores-qdrant
- python313Packages.llama-index-vector-stores-qdrant.dist
- python313Packages.llama-index.dist
- python313Packages.llama-parse
- python313Packages.llama-parse.dist
- python313Packages.llguidance
- python313Packages.llguidance.dist
- python313Packages.llm-command-r
- python313Packages.llm-command-r.dist
- python313Packages.llm-gguf
- python313Packages.llm-gguf.dist
- python313Packages.llm-sentence-transformers
- python313Packages.llm-sentence-transformers.dist
- python313Packages.llmx
- python313Packages.llmx.dist
- python313Packages.lm-eval
- python313Packages.lm-eval.dist
- python313Packages.manga-ocr
- python313Packages.manga-ocr.dist
- python313Packages.manifest-ml
- python313Packages.manifest-ml.dist
- python313Packages.markitdown
- python313Packages.markitdown.dist
- python313Packages.mflux
- python313Packages.mflux.dist
- python313Packages.mistral-common
- python313Packages.mistral-common.dist
- python313Packages.mlx-lm
- python313Packages.mlx-lm.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.open-clip-torch
- python313Packages.open-clip-torch.dist
- python313Packages.optimum
- python313Packages.optimum-onnx
- python313Packages.optimum-onnx.dist
- python313Packages.optimum.dist
- python313Packages.outlines
- python313Packages.outlines-core
- python313Packages.outlines-core.dist
- python313Packages.outlines.dist
- python313Packages.paddlex
- python313Packages.paddlex.dist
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
- python313Packages.spacy-curated-transformers
- python313Packages.spacy-curated-transformers.dist
- python313Packages.spacy-transformers
- python313Packages.spacy-transformers.dist
- python313Packages.speechrecognition
- python313Packages.speechrecognition.dist
- python313Packages.stanza
- python313Packages.stanza.dist
- python313Packages.staticvectors
- python313Packages.staticvectors.dist
- python313Packages.syne-tune
- python313Packages.syne-tune.dist
- python313Packages.tami4edgeapi
- python313Packages.tami4edgeapi.dist
- python313Packages.timm
- python313Packages.timm.dist
- python313Packages.tinygrad
- python313Packages.tinygrad.dist
- python313Packages.tokenizers
- python313Packages.tokenizers.dist
- python313Packages.torchao
- python313Packages.torchao.dist
- python313Packages.torchdata
- python313Packages.torchdata.dist
- python313Packages.torchinfo
- python313Packages.torchinfo.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist
- python313Packages.transformers
- python313Packages.transformers.dist
- python313Packages.translatehtml
- python313Packages.translatehtml.dist
- python313Packages.trl
- python313Packages.trl.dist
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- vllm (python313Packages.vllm)
- vllm.dist (python313Packages.vllm.dist)
- python313Packages.vqgan-jax
- python313Packages.vqgan-jax.dist
- python313Packages.xgrammar
- python313Packages.xgrammar.dist
- python314Packages.accelerate
- python314Packages.accelerate.dist
- python314Packages.argilla
- python314Packages.argilla.dist
- python314Packages.banks
- python314Packages.banks.dist
- python314Packages.cleanvision
- python314Packages.cleanvision.dist
- python314Packages.cohere
- python314Packages.cohere.dist
- python314Packages.colbert-ai
- python314Packages.colbert-ai.dist
- python314Packages.ctranslate2
- python314Packages.ctranslate2.dist
- python314Packages.curated-transformers
- python314Packages.curated-transformers.dist
- python314Packages.datasets
- python314Packages.datasets.dist
- python314Packages.deepsearch-toolkit
- python314Packages.deepsearch-toolkit.dist
- python314Packages.diffusers
- python314Packages.diffusers.dist
- python314Packages.docling-core
- python314Packages.docling-core.dist
- python314Packages.docling-ibm-models
- python314Packages.docling-ibm-models.dist
- python314Packages.effdet
- python314Packages.effdet.dist
- python314Packages.evaluate
- python314Packages.evaluate.dist
- python314Packages.fastembed
- python314Packages.fastembed.dist
- python314Packages.faster-whisper
- python314Packages.faster-whisper.dist
- python314Packages.gliner
- python314Packages.gliner.dist
- python314Packages.gradio-client
- python314Packages.gradio-client.dist
- python314Packages.gradio-pdf
- python314Packages.gradio-pdf.dist
- python314Packages.guidance
- python314Packages.guidance.dist
- python314Packages.huggingface-hub
- python314Packages.huggingface-hub.dist
- python314Packages.k-diffusion
- python314Packages.k-diffusion.dist
- python314Packages.kagglehub
- python314Packages.kagglehub.dist
- python314Packages.kernels
- python314Packages.kernels.dist
- python314Packages.kserve-storage
- python314Packages.kserve-storage.dist
- python314Packages.lacuscore
- python314Packages.lacuscore.dist
- python314Packages.lida
- python314Packages.lida.dist
- python314Packages.litellm
- python314Packages.litellm.dist
- python314Packages.llama-cpp-python
- python314Packages.llama-cpp-python.dist
- python314Packages.llguidance
- python314Packages.llguidance.dist
- python314Packages.llm-command-r
- python314Packages.llm-command-r.dist
- python314Packages.llm-gguf
- python314Packages.llm-gguf.dist
- python314Packages.llm-sentence-transformers
- python314Packages.llm-sentence-transformers.dist
- python314Packages.llmx
- python314Packages.llmx.dist
- python314Packages.lm-eval
- python314Packages.lm-eval.dist
- python314Packages.manga-ocr
- python314Packages.manga-ocr.dist
- python314Packages.manifest-ml
- python314Packages.manifest-ml.dist
- python314Packages.mflux
- python314Packages.mflux.dist
- python314Packages.mistral-common
- python314Packages.mistral-common.dist
- python314Packages.mlx-lm
- python314Packages.mlx-lm.dist
- python314Packages.open-clip-torch
- python314Packages.open-clip-torch.dist
- python314Packages.optimum
- python314Packages.optimum-onnx
- python314Packages.optimum-onnx.dist
- python314Packages.optimum.dist
- python314Packages.paddlex
- python314Packages.paddlex.dist
- python314Packages.peacasso
- python314Packages.peacasso.dist
- python314Packages.peft
- python314Packages.peft.dist
- python314Packages.pocket-tts
- python314Packages.pocket-tts.dist
- python314Packages.pypasser
- python314Packages.pypasser.dist
- python314Packages.pytorch-tokenizers
- python314Packages.pytorch-tokenizers.dist
- python314Packages.sentence-transformers
- python314Packages.sentence-transformers.dist
- python314Packages.speechrecognition
- python314Packages.speechrecognition.dist
- python314Packages.stanza
- python314Packages.stanza.dist
- python314Packages.staticvectors
- python314Packages.staticvectors.dist
- python314Packages.tami4edgeapi
- python314Packages.tami4edgeapi.dist
- python314Packages.timm
- python314Packages.timm.dist
- python314Packages.tinygrad
- python314Packages.tinygrad.dist
- python314Packages.tokenizers
- python314Packages.tokenizers.dist
- python314Packages.torchdata
- python314Packages.torchdata.dist
- python314Packages.torchinfo
- python314Packages.torchinfo.dist
- python314Packages.transformers
- python314Packages.transformers.dist
- python314Packages.trl
- python314Packages.trl.dist
- python314Packages.unstructured-inference
- python314Packages.unstructured-inference.dist
- python314Packages.xgrammar
- python314Packages.xgrammar.dist
- ramalama
- ramalama.dist
- rclip
- rclip.dist
- rlama
- seagoat
- seagoat.dist
- shell-gpt
- shell-gpt.dist
- tandoor-recipes
- tests.home-assistant-component-tests.tami4
- tts
- tts.dist
- unstructured-api
- vectorcode
- vectorcode.dist
- vimPlugins.aider-nvim
- vimPlugins.vectorcode-nvim
- wyoming-faster-whisper
- wyoming-faster-whisper.dist

---

Error logs: `x86_64-linux`

open-interpreter
<pre>Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built open_interpreter-0.4.2-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/open_interpreter-0.4.2...OK
Repacking wheel as ./open_interpreter-0.4.2-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for open_interpreter-0.4.2-py3-none-any.whl
  - ipykernel&lt;7.0.0,&gt;=6.26.0 not satisfied by version 7.1.0
  - send2trash&lt;2.0.0,&gt;=1.8.2 not satisfied by version 2.1.0</pre>

python313Packages.executorch
<pre>[ 97%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/xx-pad/xx-pad-p4-scalar-u16.c.o
[ 97%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/xx-transposev/xx-transposev-1x1-scalar-memcpy.c.o
[ 97%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/exp2-k-over-64.c.o
[ 97%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/exp2-k-over-2048.c.o
[ 97%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/exp2minus-k-over-4.c.o
[ 97%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/exp2minus-k-over-8.c.o
[ 97%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/exp2minus-k-over-16.c.o
[ 97%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/exp2minus-k-over-32.c.o
[ 97%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/exp2minus-k-over-64.c.o
[ 97%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/exp2minus-k-over-2048.c.o
[ 97%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/vlog.c.o
[ 97%] Linking C static library libxnnpack-microkernels-prod.a
[ 97%] Built target xnnpack-microkernels-prod
[ 97%] Linking CXX static library liboptimized_portable_kernels.a
[ 97%] Built target optimized_portable_kernels
make[1]: *** [CMakeFiles/Makefile2:1156: CMakeFiles/portable_lib.dir/rule] Error 2
make: *** [Makefile:221: portable_lib] Error 2
error: command &#x27;/nix/store/csry57ibd85gpfl0w73kgpakyjc4i23p-python3.13-cmake-4.1.2/bin/cmake&#x27; failed with exit code 2

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python313Packages.gradio
<pre>js/multimodaltextbox -&gt; dist
js/core -&gt; dist
js/navbar -&gt; dist
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built gradio-6.5.1-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/gradio-6.5.1...OK
Repacking wheel as ./gradio-6.5.1-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
buildPhase completed in 3 minutes 30 seconds
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for gradio-6.5.1-py3-none-any.whl
  - tomlkit&lt;0.14.0,&gt;=0.12.0 not satisfied by version 0.14.0</pre>

python313Packages.langchain-huggingface
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built langchain_huggingface-1.2.0-py3-none-any.whl
Finished creating a wheel...
/build/source/libs/partners/huggingface/dist /build/source/libs/partners/huggingface
Unpacking to: unpacked/langchain_huggingface-1.2.0...OK
Repacking wheel as ./langchain_huggingface-1.2.0-py3-none-any.whl...OK
/build/source/libs/partners/huggingface
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for langchain_huggingface-1.2.0-py3-none-any.whl
  - huggingface-hub&lt;1.0.0,&gt;=0.33.4 not satisfied by version 1.5.0</pre>

python313Packages.langchain-mistralai
<pre>-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html

-------------------------------------------- benchmark: 1 tests --------------------------------------------
Name (time in ms)        Min     Max    Mean  StdDev  Median     IQR  Outliers       OPS  Rounds  Iterations
------------------------------------------------------------------------------------------------------------
test_init_time        1.3163  6.2068  2.3767  0.4651  2.3378  0.3137     17;10  420.7590     308           1
------------------------------------------------------------------------------------------------------------

Legend:
  Outliers: 1 Standard Deviation from Mean; 1.5 IQR (InterQuartile Range) from 1st Quartile and 3rd Quartile.
  OPS: Operations Per Second, computed as 1 / Mean
============================= slowest 5 durations ==============================
4.01s call     tests/unit_tests/test_chat_models.py::test_retry_with_failure_then_success
1.74s call     tests/unit_tests/test_standard.py::TestMistralStandard::test_init_time
1.14s call     tests/unit_tests/test_embeddings.py::test_mistral_init
0.01s call     tests/unit_tests/test_chat_models.py::test_extra_kwargs
0.01s call     tests/unit_tests/test_chat_models.py::test_astream_with_callback
=========================== short test summary info ============================
FAILED tests/unit_tests/test_embeddings.py::test_mistral_init - RuntimeError: Cannot send a request, as the client has been closed.
====== 1 failed, 27 passed, 1 skipped, 3 deselected, 7 warnings in 8.31s =======</pre>

python313Packages.tensorflow-datasets
<pre>    new_node = cls(

tensorflow_datasets/video/moving_sequence_test.py::MovingSequenceTest::test_images_as_moving_sequence
  /nix/store/drdlcnjl51yax7fpvm73mgki0838adyl-python3.13-gast-0.7.0/lib/python3.13/site-packages/gast/astn.py:23: DeprecationWarning: BinOp.__init__ got an unexpected keyword argument &#x27;___pyct_anno&#x27;. Support for arbitrary keyword arguments is deprecated and will be removed in Python 3.15.
    new_node = cls(

tensorflow_datasets/video/moving_sequence_test.py::MovingSequenceTest::test_images_as_moving_sequence
tensorflow_datasets/video/moving_sequence_test.py::MovingSequenceTest::test_images_as_moving_sequence
  /nix/store/drdlcnjl51yax7fpvm73mgki0838adyl-python3.13-gast-0.7.0/lib/python3.13/site-packages/gast/astn.py:23: DeprecationWarning: List.__init__ got an unexpected keyword argument &#x27;___pyct_anno&#x27;. Support for arbitrary keyword arguments is deprecated and will be removed in Python 3.15.
    new_node = cls(

tensorflow_datasets/video/moving_sequence_test.py::MovingSequenceTest::test_images_as_moving_sequence
  /nix/store/drdlcnjl51yax7fpvm73mgki0838adyl-python3.13-gast-0.7.0/lib/python3.13/site-packages/gast/astn.py:23: DeprecationWarning: UnaryOp.__init__ got an unexpected keyword argument &#x27;___pyct_anno&#x27;. Support for arbitrary keyword arguments is deprecated and will be removed in Python 3.15.
    new_node = cls(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tensorflow_datasets/testing/fake_data_generation/smallnorb_test.py::SmallnorbTest::test_write_and_read_int32 - TypeError: only 0-dimensional arrays can be converted to Python scalars
FAILED tensorflow_datasets/testing/fake_data_generation/smallnorb_test.py::SmallnorbTest::test_write_and_read_uint8 - TypeError: only 0-dimensional arrays can be converted to Python scalars
==== 2 failed, 3338 passed, 588 skipped, 598 warnings in 103.42s (0:01:43) =====</pre>

python313Packages.unsloth-zoo
<pre>Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/p3s3pbr862x8a3g83576dd2a36j3swqc-unsloth_zoo-2026.1.3.tar.gz
source root is unsloth_zoo-2026.1.3
setting SOURCE_DATE_EPOCH to timestamp 1768486551 of file &quot;unsloth_zoo-2026.1.3/setup.cfg&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/10qmhvllmjncv0kxms7sp3krc6b65x1z-dont-require-unsloth.patch
patching file unsloth_zoo/__init__.py
Hunk #1 FAILED at 64.
Hunk #2 FAILED at 75.
2 out of 2 hunks FAILED -- saving rejects to file unsloth_zoo/__init__.py.rej</pre>

python314Packages.gradio
<pre>js/multimodaltextbox -&gt; dist
js/core -&gt; dist
js/navbar -&gt; dist
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built gradio-6.5.1-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/gradio-6.5.1...OK
Repacking wheel as ./gradio-6.5.1-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
buildPhase completed in 3 minutes 7 seconds
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for gradio-6.5.1-py3-none-any.whl
  - tomlkit&lt;0.14.0,&gt;=0.12.0 not satisfied by version 0.14.0</pre>

python314Packages.langchain-mistralai
<pre>-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html

--------------------------------------------- benchmark: 1 tests --------------------------------------------
Name (time in ms)        Min      Max    Mean  StdDev  Median     IQR  Outliers       OPS  Rounds  Iterations
-------------------------------------------------------------------------------------------------------------
test_init_time        1.7614  15.7899  5.0683  2.0241  5.6679  3.1124     117;4  197.3055     340           1
-------------------------------------------------------------------------------------------------------------

Legend:
  Outliers: 1 Standard Deviation from Mean; 1.5 IQR (InterQuartile Range) from 1st Quartile and 3rd Quartile.
  OPS: Operations Per Second, computed as 1 / Mean
============================= slowest 5 durations ==============================
4.01s call     tests/unit_tests/test_chat_models.py::test_retry_with_failure_then_success
2.74s call     tests/unit_tests/test_standard.py::TestMistralStandard::test_init_time
1.35s call     tests/unit_tests/test_embeddings.py::test_mistral_init
0.02s call     tests/unit_tests/test_chat_models.py::test_astream_with_callback
0.01s call     tests/unit_tests/test_chat_models.py::test_stream_with_callback
=========================== short test summary info ============================
FAILED tests/unit_tests/test_embeddings.py::test_mistral_init - RuntimeError: Cannot send a request, as the client has been closed.
===== 1 failed, 27 passed, 1 skipped, 3 deselected, 18 warnings in 10.08s ======</pre>

python314Packages.outlines-core
<pre>  cargo:rerun-if-env-changed=PYO3_CROSS
  cargo:rerun-if-env-changed=PYO3_CROSS_LIB_DIR
  cargo:rerun-if-env-changed=PYO3_CROSS_PYTHON_VERSION
  cargo:rerun-if-env-changed=PYO3_CROSS_PYTHON_IMPLEMENTATION
  cargo:rerun-if-env-changed=PYO3_NO_PYTHON
  cargo:rerun-if-env-changed=_PYTHON_SYSCONFIGDATA_NAME
  cargo:rerun-if-env-changed=PYO3_ENVIRONMENT_SIGNATURE
  cargo:rerun-if-env-changed=PYO3_PYTHON
  cargo:rerun-if-env-changed=PYO3_USE_ABI3_FORWARD_COMPATIBILITY
  cargo:rerun-if-env-changed=PYO3_PRINT_CONFIG
  cargo:rerun-if-env-changed=PYO3_USE_ABI3_FORWARD_COMPATIBILITY

  --- stderr
  error: the configured Python interpreter version (3.14) is newer than PyO3&#x27;s maximum supported version (3.13)
  = help: please check if an updated version of PyO3 is available. Current version: 0.24.2
  = help: set PYO3_USE_ABI3_FORWARD_COMPATIBILITY=1 to suppress this check and build anyway using the stable ABI
warning: build failed, waiting for other jobs to finish...
💥 maturin failed
  Caused by: Failed to build a native library through cargo
  Caused by: Cargo build finished with &quot;exit status: 101&quot;: `env -u CARGO PYO3_BUILD_EXTENSION_MODULE=&quot;1&quot; PYO3_ENVIRONMENT_SIGNATURE=&quot;cpython-3.14-64bit&quot; PYO3_PYTHON=&quot;/nix/store/8gnchv834z56s561v3sx2h0ra1a2xn46-python3-3.14.3/bin/python3.14&quot; PYTHON_SYS_EXECUTABLE=&quot;/nix/store/8gnchv834z56s561v3sx2h0ra1a2xn46-python3-3.14.3/bin/python3.14&quot; &quot;cargo&quot; &quot;rustc&quot; &quot;--jobs&quot; &quot;28&quot; &quot;--profile&quot; &quot;release&quot; &quot;--features&quot; &quot;python-bindings&quot; &quot;--target&quot; &quot;x86_64-unknown-linux-gnu&quot; &quot;--message-format&quot; &quot;json-render-diagnostics&quot; &quot;--offline&quot; &quot;--manifest-path&quot; &quot;/build/source/Cargo.toml&quot; &quot;--lib&quot; &quot;--crate-type&quot; &quot;cdylib&quot; &quot;--&quot; &quot;-C&quot; &quot;strip=symbols&quot;`</pre>
