From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] awscli2: 2.35.11 -> 2.37.11
Date: Sat, 10 Oct 2026 14:12:49 +0000
Message-ID: <572486.c6098372533@nixpkgs.nixlore.dev>
In-Reply-To: <572486@nixpkgs.nixlore.dev>
References: <572486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572486#issuecomment-6098372533
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 572486`
Commit: `6e79e0e73e51f3ecde9d0e9eba356e0cb529a515`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- python313Packages.textacy
- python314Packages.textacy

  ✅ 143 packages built:

- awscurl
- awscli2
- bash-my-aws
- home-assistant-custom-components.homewhiz
- liquidsoap
- docling-serve
- libretranslate
- owocr
- aider-chat-full
- python313Packages.awscrt
- python313Packages.awsiotsdk
- aider-chat-with-help
- newelle
- alpaca
- python313Packages.argos-translate-files
- python313Packages.fastai
- python313Packages.fuzzytm
- python313Packages.gensim
- python313Packages.bpemb
- python313Packages.kokoro
- python313Packages.libretranslate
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
- python313Packages.llama-index-readers-docling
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
- python313Packages.argostranslate
- python313Packages.llama-index-vector-stores-qdrant
- python313Packages.navec
- python313Packages.pysbd
- python313Packages.pyworxcloud
- python313Packages.slovnet
- python313Packages.smart-open
- python313Packages.natasha
- python313Packages.snakemake
- python313Packages.snakemake-logger-plugin-rich
- paperless-ngx
- python313Packages.snakemake-storage-plugin-fs
- python313Packages.snakemake-storage-plugin-s3
- python313Packages.snakemake-storage-plugin-xrootd
- python313Packages.spacy
- python313Packages.spacy-curated-transformers
- python313Packages.snakemake-executor-plugin-cluster-generic
- python313Packages.spacy-lookups-data
- python313Packages.spacy-transformers
- python313Packages.textnets
- python313Packages.thinqconnect
- python313Packages.translatehtml
- python313Packages.weasel
- python314Packages.argostranslate
- python314Packages.awscrt
- python314Packages.awsiotsdk
- python314Packages.bpemb
- python314Packages.cltk
- python314Packages.argos-translate-files
- python314Packages.docling-jobkit
- python314Packages.fastai
- python314Packages.fuzzytm
- python314Packages.gensim
- python314Packages.docling-serve
- python313Packages.kserve
- python314Packages.llama-index
- python314Packages.llama-index-cli
- python314Packages.llama-index-core
- python314Packages.kokoro
- python314Packages.llama-index-embeddings-google-genai
- python314Packages.llama-index-embeddings-ollama
- python314Packages.llama-index-embeddings-openai
- python314Packages.llama-index-embeddings-openai-like
- python314Packages.llama-index-graph-stores-neo4j
- python314Packages.llama-index-graph-stores-neptune
- python314Packages.llama-index-legacy
- python314Packages.llama-index-llms-ollama
- python314Packages.llama-index-llms-openai
- python314Packages.llama-index-llms-openai-like
- python314Packages.libretranslate
- python313Packages.cltk
- python314Packages.llama-index-node-parser-docling
- python314Packages.llama-index-embeddings-huggingface
- python314Packages.llama-index-readers-json
- python314Packages.llama-index-readers-s3
- python314Packages.llama-index-readers-twitter
- python314Packages.llama-index-readers-file
- python314Packages.llama-index-readers-txtai
- python314Packages.llama-index-readers-weather
- python314Packages.llama-index-vector-stores-faiss
- python314Packages.llama-index-vector-stores-google
- python314Packages.llama-index-vector-stores-milvus
- python314Packages.llama-index-vector-stores-postgres
- python314Packages.llama-index-readers-database
- python314Packages.llama-index-vector-stores-qdrant
- python314Packages.llama-index-readers-docling
- python314Packages.navec
- python314Packages.pysbd
- python314Packages.llama-index-vector-stores-chroma
- python314Packages.smart-open
- python314Packages.pyworxcloud
- python314Packages.slovnet
- python314Packages.natasha
- python314Packages.snakemake
- python314Packages.snakemake-storage-plugin-http
- python314Packages.snakemake-storage-plugin-s3
- python314Packages.snakemake-storage-plugin-fs
- python314Packages.spacy
- python313Packages.docling-jobkit
- python314Packages.spacy-lookups-data
- python314Packages.snakemake-storage-plugin-xrootd
- python314Packages.spacy-curated-transformers
- python314Packages.spacy-transformers
- python314Packages.snakemake-executor-plugin-cluster-generic
- python314Packages.snakemake-logger-plugin-rich
- python314Packages.weasel
- python314Packages.thinqconnect
- snakemake
- python314Packages.textnets
- python314Packages.translatehtml
- python313Packages.docling-serve
- python313Packages.snakemake-storage-plugin-http
- tests.home-assistant-components.lg_thinq
