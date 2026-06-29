From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nltk: skip failing test on darwin
Date: Mon, 29 Jun 2026 16:46:49 +0000
Message-ID: <536713.c4834927601@nixpkgs.nixlore.dev>
In-Reply-To: <536713@nixpkgs.nixlore.dev>
References: <536713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536713#issuecomment-4834927601
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 536713`
Commit: `a56d36b39b334e229e8071c7edca40ea4a9f097c`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- python313Packages.torchrl

  :white_check_mark: 85 packages built:

- aider-chat-full
- aider-chat-with-help
- datatrove
- devtoolbox
- exo
- mealie
- newelle
- open-webui
- paperless-ngx
- poetryPlugins.poetry-audit-plugin
- python313Packages.cltk
- python313Packages.clu
- python313Packages.dataprep-ml
- python313Packages.dm-sonnet
- python313Packages.g2pkk
- python313Packages.hakuin
- python313Packages.ingredient-parser-nlp
- python313Packages.llama-cloud
- python313Packages.llama-index
- python313Packages.llama-index-cli
- python313Packages.llama-index-core
- python313Packages.llama-index-embeddings-google-genai
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-embeddings-ollama
- python313Packages.llama-index-embeddings-openai
- python313Packages.llama-index-embeddings-openai-like
- python313Packages.llama-index-graph-stores-neo4j
- python313Packages.llama-index-graph-stores-neptune
- python313Packages.llama-index-legacy
- python313Packages.llama-index-llms-ollama
- python313Packages.llama-index-llms-openai
- python313Packages.llama-index-llms-openai-like
- python313Packages.llama-index-node-parser-docling
- python313Packages.llama-index-readers-database
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-json
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-twitter
- python313Packages.llama-index-readers-txtai
- python313Packages.llama-index-readers-weather
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-vector-stores-faiss
- python313Packages.llama-index-vector-stores-google
- python313Packages.llama-index-vector-stores-milvus
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.llama-index-vector-stores-qdrant
- python313Packages.lm-eval
- python313Packages.mindsdb-evaluator
- python313Packages.mlx-lm
- python313Packages.mlx-vlm
- python313Packages.niaarm
- python313Packages.nltk
- python313Packages.rouge-score
- safety-cli (python313Packages.safety)
- python313Packages.tensorflow-datasets
- python313Packages.textblob
- python313Packages.textstat
- python313Packages.ttstokenizer
- python313Packages.type-infer
- python313Packages.unstructured
- whisperx (python313Packages.whisperx)
- python313Packages.wiktextract
- python314Packages.dataprep-ml
- python314Packages.g2pkk
- python314Packages.hakuin
- python314Packages.ingredient-parser-nlp
- python314Packages.lm-eval
- python314Packages.mindsdb-evaluator
- python314Packages.mlx-lm
- python314Packages.mlx-vlm
- python314Packages.niaarm
- python314Packages.nltk
- python314Packages.rouge-score
- python314Packages.safety
- python314Packages.textblob
- python314Packages.textstat
- python314Packages.ttstokenizer
- python314Packages.type-infer
- python314Packages.unstructured
- python314Packages.whisperx
- python314Packages.wiktextract
- ramalama
- streamcontroller
- tts
- unstructured-api

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- python313Packages.torchrl

  :white_check_mark: 80 packages built:

- aider-chat-full
- aider-chat-with-help
- datatrove
- devtoolbox
- exo
- mealie
- newelle
- open-webui
- paperless-ngx
- poetryPlugins.poetry-audit-plugin
- python313Packages.cltk
- python313Packages.dataprep-ml
- python313Packages.g2pkk
- python313Packages.hakuin
- python313Packages.ingredient-parser-nlp
- python313Packages.llama-cloud
- python313Packages.llama-index
- python313Packages.llama-index-cli
- python313Packages.llama-index-core
- python313Packages.llama-index-embeddings-google-genai
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-embeddings-ollama
- python313Packages.llama-index-embeddings-openai
- python313Packages.llama-index-embeddings-openai-like
- python313Packages.llama-index-graph-stores-neo4j
- python313Packages.llama-index-graph-stores-neptune
- python313Packages.llama-index-legacy
- python313Packages.llama-index-llms-ollama
- python313Packages.llama-index-llms-openai
- python313Packages.llama-index-llms-openai-like
- python313Packages.llama-index-node-parser-docling
- python313Packages.llama-index-readers-database
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-json
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-twitter
- python313Packages.llama-index-readers-txtai
- python313Packages.llama-index-readers-weather
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-vector-stores-faiss
- python313Packages.llama-index-vector-stores-google
- python313Packages.llama-index-vector-stores-milvus
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.llama-index-vector-stores-qdrant
- python313Packages.lm-eval
- python313Packages.mindsdb-evaluator
- python313Packages.mlx-lm
- python313Packages.mlx-vlm
- python313Packages.niaarm
- python313Packages.nltk
- python313Packages.rouge-score
- safety-cli (python313Packages.safety)
- python313Packages.textblob
- python313Packages.textstat
- python313Packages.ttstokenizer
- python313Packages.type-infer
- python313Packages.unstructured
- whisperx (python313Packages.whisperx)
- python313Packages.wiktextract
- python314Packages.dataprep-ml
- python314Packages.g2pkk
- python314Packages.hakuin
- python314Packages.ingredient-parser-nlp
- python314Packages.lm-eval
- python314Packages.mindsdb-evaluator
- python314Packages.mlx-lm
- python314Packages.mlx-vlm
- python314Packages.niaarm
- python314Packages.nltk
- python314Packages.rouge-score
- python314Packages.safety
- python314Packages.textblob
- python314Packages.textstat
- python314Packages.ttstokenizer
- python314Packages.type-infer
- python314Packages.unstructured
- python314Packages.whisperx
- python314Packages.wiktextract
- ramalama
- streamcontroller

---
### `aarch64-darwin`

  :white_check_mark: 76 packages built:

- datatrove
- exo
- mealie
- paperless-ngx
- poetryPlugins.poetry-audit-plugin
- python313Packages.cltk
- python313Packages.dataprep-ml
- python313Packages.g2pkk
- python313Packages.hakuin
- python313Packages.ingredient-parser-nlp
- python313Packages.llama-cloud
- python313Packages.llama-index
- python313Packages.llama-index-cli
- python313Packages.llama-index-core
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
- python313Packages.llama-index-node-parser-docling
- python313Packages.llama-index-readers-database
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-json
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-twitter
- python313Packages.llama-index-readers-txtai
- python313Packages.llama-index-readers-weather
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-vector-stores-faiss
- python313Packages.llama-index-vector-stores-google
- python313Packages.llama-index-vector-stores-milvus
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.llama-index-vector-stores-qdrant
- python313Packages.lm-eval
- python313Packages.mindsdb-evaluator
- python313Packages.mlx-lm
- python313Packages.mlx-vlm
- python313Packages.niaarm
- python313Packages.nltk
- python313Packages.rouge-score
- safety-cli (python313Packages.safety)
- python313Packages.textblob
- python313Packages.textstat
- python313Packages.ttstokenizer
- python313Packages.type-infer
- python313Packages.unstructured
- whisperx (python313Packages.whisperx)
- python313Packages.wiktextract
- python313Packages.xgrammar
- python314Packages.dataprep-ml
- python314Packages.g2pkk
- python314Packages.hakuin
- python314Packages.ingredient-parser-nlp
- python314Packages.lm-eval
- python314Packages.mindsdb-evaluator
- python314Packages.mlx-lm
- python314Packages.mlx-vlm
- python314Packages.niaarm
- python314Packages.nltk
- python314Packages.rouge-score
- python314Packages.safety
- python314Packages.textblob
- python314Packages.textstat
- python314Packages.ttstokenizer
- python314Packages.type-infer
- python314Packages.unstructured
- python314Packages.whisperx
- python314Packages.wiktextract
- python314Packages.xgrammar
- tts
- unstructured-api
