From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.{choreographer,kaleido,plotly}: updates
Date: Mon, 19 Oct 2026 22:59:18 +0000
Message-ID: <575385.c6279207783@nixpkgs.nixlore.dev>
In-Reply-To: <575385@nixpkgs.nixlore.dev>
References: <575385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575385#issuecomment-6279207783
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 575385 --checkout commit`
Commit: `d8a7eca7a5d8f7d08b1f3c175282c3bcf94def55`

---
### `aarch64-darwin`

  ⏩ 1 package marked as broken and skipped:

- checkov

  ❌ 12 packages failed to build:

- multiqc
- libretranslate
- python313Packages.hvplot
- python313Packages.intake
- python313Packages.libretranslate
- python313Packages.llama-index-readers-docling
- python313Packages.reflex
- python314Packages.hvplot
- python314Packages.intake
- python314Packages.libretranslate
- python314Packages.llama-index-readers-docling
- python314Packages.reflex

  ✅ 199 packages built:

- cve-bin-tool
- das
- deeptools
- flatten-references-graph
- aider-chat-with-help
- aider-chat-full
- heretic
- prowler
- python313Packages.amd-quark
- python313Packages.argos-translate-files
- python313Packages.argostranslate
- python313Packages.arviz
- python313Packages.arviz-plots
- python313Packages.bumps
- jadx
- python313Packages.choreographer
- apkleaks
- python313Packages.catboost
- python313Packages.compressai
- python313Packages.corner
- python313Packages.cyclebane
- python313Packages.dash
- python313Packages.dash-bootstrap-components
- python313Packages.dash-bootstrap-templates
- paperless-ngx
- python313Packages.energyflow
- python313Packages.explorerscript
- python313Packages.fastai
- python313Packages.fireworks-ai
- python313Packages.heretic-llm
- python313Packages.igraph
- python313Packages.experiment-utilities
- python313Packages.iplotx
- python313Packages.codecarbon
- python313Packages.kaleido
- python313Packages.kmapper
- python313Packages.itables
- python313Packages.cltk
- python313Packages.leidenalg
- python313Packages.langchain-fireworks
- python313Packages.llama-cloud
- python313Packages.llama-index-cli
- python313Packages.llama-index-core
- python313Packages.llama-index
- python313Packages.llama-index-embeddings-google-genai
- python313Packages.llama-index-embeddings-ollama
- python313Packages.llama-index-embeddings-openai
- python313Packages.llama-index-embeddings-openai-like
- python313Packages.llama-index-graph-stores-neo4j
- python313Packages.llama-index-graph-stores-neptune
- python313Packages.llama-index-legacy
- python313Packages.llama-index-llms-ollama
- python313Packages.llama-index-llms-openai
- python313Packages.llama-index-llms-openai-like
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-readers-database
- python313Packages.llama-index-node-parser-docling
- python313Packages.k-diffusion
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-twitter
- python313Packages.llama-index-readers-txtai
- python313Packages.llama-index-readers-weather
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-readers-json
- python313Packages.llama-index-vector-stores-google
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.llama-index-vector-stores-qdrant
- python313Packages.neurokit2
- python313Packages.niaarm
- python313Packages.optuna
- python313Packages.optuna-dashboard
- python313Packages.kokoro
- python313Packages.plotly
- python313Packages.plopp
- python313Packages.pyannote-pipeline
- python313Packages.llama-index-vector-stores-faiss
- python313Packages.llama-index-vector-stores-milvus
- python313Packages.pysbd
- python313Packages.pymc
- python313Packages.pytorch-bench
- python313Packages.pymoo
- python313Packages.sciline
- python313Packages.scipp
- python313Packages.sasmodels
- python313Packages.scippnexus
- python313Packages.spacy
- python313Packages.spacy-curated-transformers
- python313Packages.spacy-loggers
- python313Packages.spacy-lookups-data
- python313Packages.spacy-transformers
- python313Packages.scikit-tda
- python313Packages.synergy
- python313Packages.tcia-utils
- python313Packages.sphinx-gallery
- python313Packages.textnets
- python313Packages.translatehtml
- python313Packages.pyannote-audio
- python313Packages.wandb
- python313Packages.whisperx
- python313Packages.textacy
- python313Packages.scippneutron
- python314Packages.argostranslate
- python314Packages.argos-translate-files
- python314Packages.amd-quark
- python314Packages.arviz-plots
- python314Packages.arviz
- python314Packages.choreographer
- python314Packages.cltk
- python314Packages.codecarbon
- python313Packages.viser
- python314Packages.corner
- python314Packages.catboost
- python314Packages.dash
- python314Packages.dash-bootstrap-components
- python314Packages.dash-bootstrap-templates
- python314Packages.compressai
- python314Packages.explorerscript
- python314Packages.fastai
- python314Packages.bumps
- python314Packages.cyclebane
- python314Packages.igraph
- python314Packages.experiment-utilities
- python314Packages.iplotx
- python314Packages.itables
- python314Packages.k-diffusion
- python314Packages.kaleido
- python314Packages.kmapper
- python314Packages.kokoro
- python314Packages.fireworks-ai
- python314Packages.llama-index
- python314Packages.llama-index-cli
- python314Packages.llama-index-core
- python314Packages.llama-index-embeddings-google-genai
- python314Packages.llama-index-embeddings-huggingface
- python314Packages.llama-index-embeddings-ollama
- python314Packages.llama-index-embeddings-openai
- python314Packages.llama-index-embeddings-openai-like
- python314Packages.leidenalg
- python314Packages.llama-index-graph-stores-neptune
- python314Packages.llama-index-legacy
- python314Packages.llama-index-llms-ollama
- python314Packages.llama-index-llms-openai
- python314Packages.llama-index-llms-openai-like
- python314Packages.heretic-llm
- python314Packages.langchain-fireworks
- python314Packages.llama-index-node-parser-docling
- python314Packages.llama-index-graph-stores-neo4j
- python314Packages.llama-index-readers-database
- python314Packages.llama-index-readers-twitter
- python314Packages.llama-index-readers-txtai
- python314Packages.llama-index-readers-weather
- python314Packages.llama-index-readers-file
- python314Packages.llama-index-readers-s3
- python314Packages.llama-index-vector-stores-google
- python314Packages.llama-index-vector-stores-milvus
- python314Packages.llama-index-vector-stores-postgres
- python314Packages.llama-index-vector-stores-qdrant
- python314Packages.neurokit2
- python314Packages.niaarm
- python314Packages.optuna
- python314Packages.optuna-dashboard
- python314Packages.plopp
- python314Packages.plotly
- python314Packages.llama-index-vector-stores-chroma
- python314Packages.llama-index-readers-json
- python314Packages.pyannote-pipeline
- python314Packages.pyannote-audio
- python314Packages.pysbd
- python314Packages.pytorch-bench
- python314Packages.pymoo
- python314Packages.sasmodels
- python314Packages.pymc
- python314Packages.sciline
- python314Packages.scipp
- python314Packages.scippneutron
- python314Packages.scippnexus
- python314Packages.spacy
- python314Packages.spacy-curated-transformers
- python314Packages.spacy-loggers
- python314Packages.spacy-lookups-data
- python314Packages.spacy-transformers
- python314Packages.llama-index-vector-stores-faiss
- python314Packages.synergy
- python314Packages.tcia-utils
- python314Packages.scikit-tda
- python314Packages.textnets
- python314Packages.translatehtml
- python314Packages.textacy
- python314Packages.wandb
- python314Packages.sphinx-gallery
- quark-engine
- sphinx-gallery
- python314Packages.whisperx
- python314Packages.viser
- whisper-ctranslate2
- whisperx
- sptk
- theharvester

---

multiqc
<pre>adding &#x27;multiqc/utils/mqc_colour.py&#x27;
adding &#x27;multiqc/utils/pyaml_env.py&#x27;
adding &#x27;multiqc/utils/report.py&#x27;
adding &#x27;multiqc/utils/testing.py&#x27;
adding &#x27;multiqc/utils/util_functions.py&#x27;
adding &#x27;multiqc-1.30.dist-info/licenses/LICENSE&#x27;
adding &#x27;multiqc-1.30.dist-info/METADATA&#x27;
adding &#x27;multiqc-1.30.dist-info/WHEEL&#x27;
adding &#x27;multiqc-1.30.dist-info/entry_points.txt&#x27;
adding &#x27;multiqc-1.30.dist-info/top_level.txt&#x27;
adding &#x27;multiqc-1.30.dist-info/RECORD&#x27;
removing build/bdist.macosx-14.0-arm64/wheel
Successfully built multiqc-1.30-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for multiqc-1.30-py3-none-any.whl
  - kaleido==0.2.1 not satisfied by version 1.5.0</pre>
