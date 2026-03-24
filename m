From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nltk: patch CVE-2025-33231 and CVE-2026-33236
Date: Tue, 24 Mar 2026 16:10:57 +0000
Message-ID: <502569.c4119535267@nixpkgs.nixlore.dev>
In-Reply-To: <502569@nixpkgs.nixlore.dev>
References: <502569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502569#issuecomment-4119535267
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502569`
Commit: [`74e0286032b42709e2a9df2fb86f199144fb5065`](https://github.com/NixOS/nixpkgs/commit/74e0286032b42709e2a9df2fb86f199144fb5065) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/74e0286032b42709e2a9df2fb86f199144fb5065..pull/502569/head))
Merge: [`c82655406895db023510b424f95571dbb3a2c9ee`](https://github.com/NixOS/nixpkgs/commit/c82655406895db023510b424f95571dbb3a2c9ee)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/23491190236

---
### `x86_64-linux`

  :x: 77 packages failed to build:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- exo
- exo.dist
- newelle
- python313Packages.cltk
- python313Packages.cltk.dist
- python313Packages.llama-cloud-services
- python313Packages.llama-cloud-services.dist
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
- python313Packages.torchrl
- python313Packages.torchrl.dist
- tts
- tts.dist

  :white_check_mark: 85 packages built:

- datatrove
- datatrove.dist
- devtoolbox
- mealie
- mealie.dist
- open-webui
- open-webui.dist
- paperless-ngx
- paperless-ngx.dist
- poetryPlugins.poetry-audit-plugin
- poetryPlugins.poetry-audit-plugin.dist
- python313Packages.clu
- python313Packages.clu.dist
- python313Packages.dataprep-ml
- python313Packages.dataprep-ml.dist
- python313Packages.dm-sonnet
- python313Packages.dm-sonnet.dist
- python313Packages.g2pkk
- python313Packages.g2pkk.dist
- python313Packages.hakuin
- python313Packages.hakuin.dist
- python313Packages.ingredient-parser-nlp
- python313Packages.ingredient-parser-nlp.dist
- python313Packages.lm-eval
- python313Packages.lm-eval.dist
- python313Packages.mindsdb-evaluator
- python313Packages.mindsdb-evaluator.dist
- python313Packages.mlx-lm
- python313Packages.mlx-lm.dist
- python313Packages.niaarm
- python313Packages.niaarm.dist
- python313Packages.nltk
- python313Packages.nltk.dist
- python313Packages.rouge-score
- python313Packages.rouge-score.dist
- safety-cli (python313Packages.safety)
- safety-cli.dist (python313Packages.safety.dist)
- python313Packages.tensorflow-datasets
- python313Packages.tensorflow-datasets.dist
- python313Packages.textblob
- python313Packages.textblob.dist
- python313Packages.textstat
- python313Packages.textstat.dist
- python313Packages.ttstokenizer
- python313Packages.ttstokenizer.dist
- python313Packages.type-infer
- python313Packages.type-infer.dist
- python313Packages.unstructured
- python313Packages.unstructured.dist
- python314Packages.dataprep-ml
- python314Packages.dataprep-ml.dist
- python314Packages.g2pkk
- python314Packages.g2pkk.dist
- python314Packages.hakuin
- python314Packages.hakuin.dist
- python314Packages.ingredient-parser-nlp
- python314Packages.ingredient-parser-nlp.dist
- python314Packages.lm-eval
- python314Packages.lm-eval.dist
- python314Packages.mindsdb-evaluator
- python314Packages.mindsdb-evaluator.dist
- python314Packages.mlx-lm
- python314Packages.mlx-lm.dist
- python314Packages.niaarm
- python314Packages.niaarm.dist
- python314Packages.nltk
- python314Packages.nltk.dist
- python314Packages.rouge-score
- python314Packages.rouge-score.dist
- python314Packages.safety
- python314Packages.safety.dist
- python314Packages.textblob
- python314Packages.textblob.dist
- python314Packages.textstat
- python314Packages.textstat.dist
- python314Packages.ttstokenizer
- python314Packages.ttstokenizer.dist
- python314Packages.type-infer
- python314Packages.type-infer.dist
- python314Packages.unstructured
- python314Packages.unstructured.dist
- ramalama
- ramalama.dist
- streamcontroller
- unstructured-api

---

Error logs: `x86_64-linux`

exo
<pre>E            +  where 0 = len({})

src/exo/worker/tests/unittests/test_mlx/test_auto_parallel.py:132: AssertionError
=============================== warnings summary ===============================
../../nix/store/0wnscii4625qqnngfh93mw44lxq5w5b2-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/config/__init__.py:1428
  /nix/store/0wnscii4625qqnngfh93mw44lxq5w5b2-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/config/__init__.py:1428: PytestConfigWarning: Unknown config option: env

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

src/exo/utils/tests/test_mp_channel.py::test_channel_ipc[asyncio]
src/exo/utils/tests/test_mp_channel.py::test_channel_ipc[asyncio]
  /nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/lib/python3.13/multiprocessing/popen_fork.py:67: DeprecationWarning: This process (pid=909) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED src/exo/worker/tests/unittests/test_mlx/test_auto_parallel.py::test_composed_call_works - AssertionError: Expected 2 results, got 0. Errors: {}
assert 0 == 2
 +  where 0 = len({})
===== 1 failed, 204 passed, 2 skipped, 41 deselected, 3 warnings in 50.00s =====</pre>

python313Packages.torchrl
<pre>    ^
  File &quot;/nix/store/z3d7pnc8xzv5l4i07cjiflzwjm8r23jl-python3.13-torchrl-0.11.1/lib/python3.13/site-packages/torchrl/collectors/distributed/generic.py&quot;, line 1113, in _next_async
    if self._store.get(f&quot;NODE_{rank}_status&quot;) == b&quot;done&quot;:
       ~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^
torch.distributed.DistStoreError: wait timeout after 10000ms, keys: /NODE_1_status

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File &quot;/build/source/test/test_distributed.py&quot;, line 320, in _test_distributed_collector_class
    for data in collector:
                ^^^^^^^^^
  File &quot;/nix/store/z3d7pnc8xzv5l4i07cjiflzwjm8r23jl-python3.13-torchrl-0.11.1/lib/python3.13/site-packages/torchrl/collectors/_base.py&quot;, line 954, in __iter__
    self.shutdown()
    ~~~~~~~~~~~~~^^
  File &quot;/nix/store/z3d7pnc8xzv5l4i07cjiflzwjm8r23jl-python3.13-torchrl-0.11.1/lib/python3.13/site-packages/torchrl/collectors/distributed/generic.py&quot;, line 1168, in shutdown
    status = self._store.get(f&quot;NODE_{rank}_out&quot;)
torch.distributed.DistStoreError: wait timeout after 10000ms, keys: /NODE_1_out
= 8 failed, 21147 passed, 3090 skipped, 2456 deselected, 42615 warnings in 8007.89s (2:13:27) =
&lt;sys&gt;:0: DeprecationWarning: builtin type swigvarlink has no __module__ attribute</pre>

---
### `aarch64-linux`

  :x: 71 packages failed to build:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- newelle
- python313Packages.cltk
- python313Packages.cltk.dist
- python313Packages.llama-cloud-services
- python313Packages.llama-cloud-services.dist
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

  :white_check_mark: 80 packages built:

- datatrove
- datatrove.dist
- devtoolbox
- exo
- exo.dist
- mealie
- mealie.dist
- open-webui
- open-webui.dist
- paperless-ngx
- paperless-ngx.dist
- poetryPlugins.poetry-audit-plugin
- poetryPlugins.poetry-audit-plugin.dist
- python313Packages.dataprep-ml
- python313Packages.dataprep-ml.dist
- python313Packages.g2pkk
- python313Packages.g2pkk.dist
- python313Packages.hakuin
- python313Packages.hakuin.dist
- python313Packages.ingredient-parser-nlp
- python313Packages.ingredient-parser-nlp.dist
- python313Packages.lm-eval
- python313Packages.lm-eval.dist
- python313Packages.mindsdb-evaluator
- python313Packages.mindsdb-evaluator.dist
- python313Packages.mlx-lm
- python313Packages.mlx-lm.dist
- python313Packages.niaarm
- python313Packages.niaarm.dist
- python313Packages.nltk
- python313Packages.nltk.dist
- python313Packages.rouge-score
- python313Packages.rouge-score.dist
- safety-cli (python313Packages.safety)
- safety-cli.dist (python313Packages.safety.dist)
- python313Packages.textblob
- python313Packages.textblob.dist
- python313Packages.textstat
- python313Packages.textstat.dist
- python313Packages.ttstokenizer
- python313Packages.ttstokenizer.dist
- python313Packages.type-infer
- python313Packages.type-infer.dist
- python313Packages.unstructured
- python313Packages.unstructured.dist
- python314Packages.dataprep-ml
- python314Packages.dataprep-ml.dist
- python314Packages.g2pkk
- python314Packages.g2pkk.dist
- python314Packages.hakuin
- python314Packages.hakuin.dist
- python314Packages.ingredient-parser-nlp
- python314Packages.ingredient-parser-nlp.dist
- python314Packages.lm-eval
- python314Packages.lm-eval.dist
- python314Packages.mindsdb-evaluator
- python314Packages.mindsdb-evaluator.dist
- python314Packages.mlx-lm
- python314Packages.mlx-lm.dist
- python314Packages.niaarm
- python314Packages.niaarm.dist
- python314Packages.nltk
- python314Packages.nltk.dist
- python314Packages.rouge-score
- python314Packages.rouge-score.dist
- python314Packages.safety
- python314Packages.safety.dist
- python314Packages.textblob
- python314Packages.textblob.dist
- python314Packages.textstat
- python314Packages.textstat.dist
- python314Packages.ttstokenizer
- python314Packages.ttstokenizer.dist
- python314Packages.type-infer
- python314Packages.type-infer.dist
- python314Packages.unstructured
- python314Packages.unstructured.dist
- ramalama
- ramalama.dist
- streamcontroller

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 70 packages failed to build:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- python313Packages.cltk
- python313Packages.cltk.dist
- python313Packages.llama-cloud-services
- python313Packages.llama-cloud-services.dist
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
- python313Packages.llama-index-vector-stores-qdrant
- python313Packages.llama-index-vector-stores-qdrant.dist
- python313Packages.llama-index.dist
- python313Packages.llama-parse
- python313Packages.llama-parse.dist
- tts
- tts.dist

  :white_check_mark: 85 packages built:

- datatrove
- datatrove.dist
- exo
- exo.dist
- mealie
- mealie.dist
- paperless-ngx
- paperless-ngx.dist
- poetryPlugins.poetry-audit-plugin
- poetryPlugins.poetry-audit-plugin.dist
- python313Packages.dataprep-ml
- python313Packages.dataprep-ml.dist
- python313Packages.g2pkk
- python313Packages.g2pkk.dist
- python313Packages.hakuin
- python313Packages.hakuin.dist
- python313Packages.ingredient-parser-nlp
- python313Packages.ingredient-parser-nlp.dist
- python313Packages.lm-eval
- python313Packages.lm-eval.dist
- python313Packages.mindsdb-evaluator
- python313Packages.mindsdb-evaluator.dist
- python313Packages.mlx-lm
- python313Packages.mlx-lm.dist
- python313Packages.mlx-vlm
- python313Packages.mlx-vlm.dist
- python313Packages.niaarm
- python313Packages.niaarm.dist
- python313Packages.nltk
- python313Packages.nltk.dist
- python313Packages.rouge-score
- python313Packages.rouge-score.dist
- safety-cli (python313Packages.safety)
- safety-cli.dist (python313Packages.safety.dist)
- python313Packages.textblob
- python313Packages.textblob.dist
- python313Packages.textstat
- python313Packages.textstat.dist
- python313Packages.ttstokenizer
- python313Packages.ttstokenizer.dist
- python313Packages.type-infer
- python313Packages.type-infer.dist
- python313Packages.unstructured
- python313Packages.unstructured.dist
- python313Packages.xgrammar
- python313Packages.xgrammar.dist
- python314Packages.dataprep-ml
- python314Packages.dataprep-ml.dist
- python314Packages.g2pkk
- python314Packages.g2pkk.dist
- python314Packages.hakuin
- python314Packages.hakuin.dist
- python314Packages.ingredient-parser-nlp
- python314Packages.ingredient-parser-nlp.dist
- python314Packages.lm-eval
- python314Packages.lm-eval.dist
- python314Packages.mindsdb-evaluator
- python314Packages.mindsdb-evaluator.dist
- python314Packages.mlx-lm
- python314Packages.mlx-lm.dist
- python314Packages.mlx-vlm
- python314Packages.mlx-vlm.dist
- python314Packages.niaarm
- python314Packages.niaarm.dist
- python314Packages.nltk
- python314Packages.nltk.dist
- python314Packages.rouge-score
- python314Packages.rouge-score.dist
- python314Packages.safety
- python314Packages.safety.dist
- python314Packages.textblob
- python314Packages.textblob.dist
- python314Packages.textstat
- python314Packages.textstat.dist
- python314Packages.ttstokenizer
- python314Packages.ttstokenizer.dist
- python314Packages.type-infer
- python314Packages.type-infer.dist
- python314Packages.unstructured
- python314Packages.unstructured.dist
- python314Packages.xgrammar
- python314Packages.xgrammar.dist
- ramalama
- ramalama.dist
- unstructured-api
