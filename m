From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.wandb: 0.30.0 -> 0.31.0
Date: Mon, 19 Oct 2026 15:15:30 +0000
Message-ID: <574994.c6270644956@nixpkgs.nixlore.dev>
In-Reply-To: <574994@nixpkgs.nixlore.dev>
References: <574994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574994#issuecomment-6270644956
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 574994`
Commit: `45ec9893ffea1314bd04c19f1eaa66e2cf097929`

---
### `x86_64-linux`

  ❌ 9 packages failed to build:

- python313Packages.textacy
- python313Packages.textnets
- python314Packages.textnets
- python314Packages.textacy
- alpaca
- python313Packages.libretranslate
- newelle
- libretranslate
- python314Packages.libretranslate

  ✅ 99 packages built:

- python313Packages.fireworks-ai
- python313Packages.fastai
- python313Packages.cltk
- python313Packages.llama-index-embeddings-google-genai
- python313Packages.llama-index-embeddings-ollama
- python313Packages.llama-index-embeddings-openai
- python313Packages.k-diffusion
- python313Packages.llama-index-graph-stores-neo4j
- python313Packages.llama-index-graph-stores-neptune
- python313Packages.llama-index-legacy
- python313Packages.llama-index-llms-ollama
- python313Packages.llama-index-llms-openai
- python313Packages.llama-index-llms-openai-like
- python313Packages.llama-index-core
- python313Packages.llama-index-readers-database
- python313Packages.llama-index-node-parser-docling
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-json
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-twitter
- python313Packages.llama-index-readers-txtai
- python313Packages.llama-index-readers-weather
- python313Packages.llama-index-embeddings-openai-like
- python313Packages.llama-index-vector-stores-faiss
- python313Packages.llama-index-vector-stores-google
- python313Packages.llama-index-vector-stores-milvus
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.llama-index-vector-stores-qdrant
- python313Packages.pysbd
- python313Packages.kokoro
- python313Packages.spacy
- python313Packages.spacy-curated-transformers
- python313Packages.spacy-loggers
- python313Packages.spacy-lookups-data
- python313Packages.spacy-transformers
- python313Packages.torchtitan
- python313Packages.langchain-fireworks
- python313Packages.wandb
- python313Packages.llama-cloud
- python313Packages.llama-index
- python314Packages.fastai
- python314Packages.fireworks-ai
- python314Packages.langchain-fireworks
- python314Packages.kokoro
- python314Packages.llama-index
- python314Packages.llama-index-cli
- python314Packages.llama-index-core
- python314Packages.llama-index-embeddings-google-genai
- python314Packages.cltk
- python314Packages.llama-index-embeddings-ollama
- python314Packages.llama-index-embeddings-openai
- python314Packages.llama-index-embeddings-openai-like
- python314Packages.llama-index-graph-stores-neo4j
- python314Packages.llama-index-graph-stores-neptune
- python314Packages.llama-index-legacy
- python314Packages.llama-index-llms-ollama
- python314Packages.llama-index-llms-openai
- python314Packages.llama-index-llms-openai-like
- python314Packages.llama-index-node-parser-docling
- python314Packages.llama-index-readers-database
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-cli
- python314Packages.llama-index-readers-file
- python314Packages.llama-index-readers-s3
- python314Packages.llama-index-readers-twitter
- python314Packages.llama-index-readers-txtai
- python314Packages.llama-index-readers-weather
- python314Packages.llama-index-readers-json
- python314Packages.llama-index-vector-stores-faiss
- python314Packages.llama-index-vector-stores-google
- python314Packages.llama-index-vector-stores-milvus
- python314Packages.llama-index-vector-stores-postgres
- python314Packages.llama-index-vector-stores-qdrant
- python314Packages.pysbd
- python314Packages.k-diffusion
- python314Packages.skrl
- python314Packages.spacy
- python314Packages.spacy-loggers
- python314Packages.spacy-lookups-data
- python314Packages.spacy-curated-transformers
- python314Packages.spacy-transformers
- python314Packages.torchtitan
- python314Packages.wandb
- python313Packages.llama-index-readers-docling
- python313Packages.skrl
- python314Packages.llama-index-readers-docling
- python314Packages.llama-index-embeddings-huggingface
- aider-chat-full
- aider-chat-with-help
- python313Packages.argostranslate
- python314Packages.llama-index-vector-stores-chroma
- python313Packages.translatehtml
- python313Packages.argos-translate-files
- owocr
- python314Packages.argostranslate
- python314Packages.translatehtml
- python314Packages.argos-translate-files
- python313Packages.llama-index-embeddings-huggingface
- paperless-ngx

---
### `aarch64-linux`

  ❌ 9 packages failed to build:

- libretranslate
- python313Packages.textacy
- python313Packages.textnets
- python314Packages.textacy
- python314Packages.textnets
- python314Packages.libretranslate
- python313Packages.libretranslate
- newelle
- alpaca

  ✅ 99 packages built:

- aider-chat-full
- python313Packages.llama-index-graph-stores-neptune
- python313Packages.llama-index-legacy
- python313Packages.llama-index-llms-ollama
- python313Packages.llama-index-llms-openai
- python313Packages.llama-index-llms-openai-like
- python313Packages.llama-index-node-parser-docling
- python313Packages.llama-index-readers-database
- python313Packages.llama-index-readers-docling
- python313Packages.llama-index-readers-json
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-twitter
- python313Packages.llama-index-readers-txtai
- python313Packages.llama-index-readers-weather
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-vector-stores-faiss
- python313Packages.llama-index-vector-stores-google
- python313Packages.llama-index-vector-stores-milvus
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-vector-stores-qdrant
- python313Packages.pysbd
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.spacy
- python313Packages.spacy-curated-transformers
- python313Packages.spacy-loggers
- python313Packages.spacy-lookups-data
- python313Packages.spacy-transformers
- python313Packages.fireworks-ai
- python313Packages.torchtitan
- python313Packages.wandb
- python314Packages.argos-translate-files
- python314Packages.argostranslate
- python314Packages.cltk
- python313Packages.llama-index-graph-stores-neo4j
- python313Packages.llama-index-embeddings-ollama
- python314Packages.fastai
- python314Packages.kokoro
- python314Packages.langchain-fireworks
- python313Packages.llama-index
- python313Packages.llama-index-embeddings-openai
- python313Packages.llama-cloud
- python313Packages.langchain-fireworks
- python313Packages.llama-index-core
- python314Packages.fireworks-ai
- python313Packages.fastai
- python314Packages.k-diffusion
- python314Packages.llama-index-embeddings-ollama
- python314Packages.llama-index-graph-stores-neo4j
- python314Packages.llama-index-graph-stores-neptune
- python314Packages.llama-index-legacy
- python314Packages.llama-index-llms-ollama
- python314Packages.llama-index-llms-openai
- python314Packages.llama-index-llms-openai-like
- python314Packages.llama-index-node-parser-docling
- python314Packages.llama-index-readers-database
- python313Packages.cltk
- python314Packages.llama-index-embeddings-openai-like
- python314Packages.llama-index-readers-json
- python314Packages.llama-index-readers-s3
- python314Packages.llama-index-readers-twitter
- python314Packages.llama-index-readers-txtai
- python314Packages.llama-index-readers-weather
- python313Packages.k-diffusion
- python313Packages.kokoro
- python314Packages.llama-index-cli
- python314Packages.llama-index
- python314Packages.llama-index-vector-stores-milvus
- python314Packages.llama-index-vector-stores-qdrant
- python314Packages.llama-index-vector-stores-postgres
- python314Packages.pysbd
- python314Packages.spacy
- python314Packages.spacy-curated-transformers
- python314Packages.spacy-loggers
- python314Packages.spacy-lookups-data
- python314Packages.llama-index-core
- python314Packages.spacy-transformers
- python313Packages.llama-index-cli
- python314Packages.torchtitan
- python313Packages.argostranslate
- python314Packages.llama-index-embeddings-google-genai
- python314Packages.skrl
- python314Packages.llama-index-embeddings-openai
- python314Packages.translatehtml
- python314Packages.llama-index-readers-file
- python314Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-embeddings-google-genai
- aider-chat-with-help
- python314Packages.llama-index-vector-stores-google
- python314Packages.llama-index-vector-stores-faiss
- python314Packages.wandb
- python313Packages.llama-index-embeddings-openai-like
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.translatehtml
- python313Packages.skrl
- paperless-ngx
- python313Packages.argos-translate-files
- python314Packages.llama-index-readers-docling
- owocr
- python314Packages.llama-index-vector-stores-chroma

---
### `aarch64-darwin`

  ❌ 5 packages failed to build:

- libretranslate
- python313Packages.textnets
- python313Packages.libretranslate
- python314Packages.libretranslate
- python314Packages.textnets

  ✅ 96 packages built:

- python313Packages.fireworks-ai
- python313Packages.llama-index-llms-ollama
- python313Packages.llama-index-llms-openai-like
- python313Packages.cltk
- python313Packages.llama-index-node-parser-docling
- python313Packages.llama-index-readers-database
- python313Packages.llama-index-embeddings-google-genai
- python313Packages.llama-index-readers-json
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-twitter
- python313Packages.llama-index-readers-docling
- python313Packages.llama-index-readers-txtai
- python313Packages.llama-index-readers-weather
- python313Packages.llama-index-vector-stores-faiss
- python313Packages.llama-index-vector-stores-google
- python313Packages.fastai
- python313Packages.llama-index-legacy
- python313Packages.llama-index-vector-stores-milvus
- python313Packages.llama-index-vector-stores-qdrant
- python313Packages.spacy
- python313Packages.pysbd
- python313Packages.spacy-loggers
- python313Packages.spacy-curated-transformers
- python313Packages.spacy-lookups-data
- python313Packages.llama-index-embeddings-openai
- python313Packages.llama-index-readers-s3
- python313Packages.wandb
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index
- python313Packages.textacy
- python313Packages.spacy-transformers
- python313Packages.llama-index-embeddings-openai-like
- python313Packages.llama-index-embeddings-ollama
- python313Packages.llama-index-graph-stores-neptune
- python313Packages.translatehtml
- python313Packages.llama-index-cli
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.langchain-fireworks
- python313Packages.k-diffusion
- python313Packages.kokoro
- python313Packages.llama-cloud
- python313Packages.llama-index-embeddings-huggingface
- aider-chat-with-help
- python314Packages.llama-index-graph-stores-neo4j
- python314Packages.llama-index-graph-stores-neptune
- python314Packages.llama-index-legacy
- python314Packages.llama-index-llms-ollama
- python314Packages.llama-index-llms-openai
- python314Packages.llama-index-llms-openai-like
- python314Packages.llama-index-node-parser-docling
- python314Packages.llama-index-readers-database
- python314Packages.llama-index-readers-docling
- python314Packages.k-diffusion
- python314Packages.argostranslate
- python314Packages.llama-index-readers-file
- python314Packages.fireworks-ai
- python314Packages.fastai
- python314Packages.llama-index-readers-twitter
- python314Packages.langchain-fireworks
- python314Packages.cltk
- python314Packages.llama-index-vector-stores-chroma
- python314Packages.llama-index-vector-stores-milvus
- python314Packages.llama-index
- python314Packages.llama-index-vector-stores-postgres
- python314Packages.llama-index-vector-stores-qdrant
- python314Packages.pysbd
- python314Packages.spacy
- python314Packages.spacy-loggers
- python314Packages.spacy-lookups-data
- python314Packages.spacy-curated-transformers
- paperless-ngx
- python314Packages.translatehtml
- python314Packages.wandb
- python314Packages.argos-translate-files
- python314Packages.textacy
- python314Packages.llama-index-readers-json
- python314Packages.spacy-transformers
- python314Packages.llama-index-readers-weather
- python314Packages.llama-index-vector-stores-google
- python314Packages.llama-index-cli
- python314Packages.llama-index-readers-txtai
- python314Packages.llama-index-readers-s3
- python314Packages.kokoro
- python314Packages.llama-index-vector-stores-faiss
- python314Packages.llama-index-embeddings-google-genai
- python313Packages.llama-index-core
- aider-chat-full
- python314Packages.llama-index-embeddings-ollama
- python313Packages.llama-index-llms-openai
- python314Packages.llama-index-core
- python313Packages.argostranslate
- python313Packages.argos-translate-files
- python314Packages.llama-index-embeddings-openai
- python313Packages.llama-index-graph-stores-neo4j
- python314Packages.llama-index-embeddings-openai-like
- python314Packages.llama-index-embeddings-huggingface

---

Error logs: `x86_64-linux`

python313Packages.textnets
<pre>
/nix/store/gi5c4wpcjbayxy5bcjzlqy4fdq2fxg5w-python3.13-tqdm-4.70.0/lib/python3.13/site-packages/tqdm/contrib/concurrent.py:104: ValueError
=============================== warnings summary ===============================
../../nix/store/9829jyp4l07qj80zkpi3zmykw008715s-python3.13-textnets-0.10.5/lib/python3.13/site-packages/textnets/__init__.py:41
  /nix/store/9829jyp4l07qj80zkpi3zmykw008715s-python3.13-textnets-0.10.5/lib/python3.13/site-packages/textnets/__init__.py:41: Pandas4Warning: The &#x27;mode.copy_on_write&#x27; option is deprecated. Copy-on-Write can no longer be disabled (it is always enabled with pandas &gt;= 3.0), and setting the option has no impact. This option will be removed in pandas 4.0.
    options.mode.copy_on_write = True

tests/test_textnets.py::test_corpus_df
tests/test_textnets.py::test_corpus_csv
tests/test_textnets.py::test_corpus_files
tests/test_textnets.py::test_corpus_sql
tests/test_textnets.py::test_corpus_save_and_load
  /nix/store/9829jyp4l07qj80zkpi3zmykw008715s-python3.13-textnets-0.10.5/lib/python3.13/site-packages/textnets/corpus.py:187: Pandas4Warning: For backward compatibility, &#x27;str&#x27; dtypes are included by select_dtypes when &#x27;object&#x27; dtype is specified. This behavior is deprecated and will be removed in a future version. Explicitly pass &#x27;str&#x27; to `include` to select them, or to `exclude` to remove them and silence this warning.
  See https://pandas.pydata.org/docs/user_guide/migration-3-strings.html#string-migration-select-dtypes for details on how to write code that works with pandas 2 and 3.
    object_cols = data.select_dtypes(include=&quot;object&quot;).columns

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_textnets.py::test_corpus_long - ValueError: min() iterable argument is empty
============ 1 failed, 29 passed, 1 deselected, 6 warnings in 3.64s ============</pre>

python314Packages.textnets
<pre>
/nix/store/d87xc95fzjy0qf335cl1lvpngq92r8d8-python3.14-tqdm-4.70.0/lib/python3.14/site-packages/tqdm/contrib/concurrent.py:104: ValueError
=============================== warnings summary ===============================
../../nix/store/y6r0gisgp83j11l7vs3a1a90533rsmxg-python3.14-textnets-0.10.5/lib/python3.14/site-packages/textnets/__init__.py:41
  /nix/store/y6r0gisgp83j11l7vs3a1a90533rsmxg-python3.14-textnets-0.10.5/lib/python3.14/site-packages/textnets/__init__.py:41: Pandas4Warning: The &#x27;mode.copy_on_write&#x27; option is deprecated. Copy-on-Write can no longer be disabled (it is always enabled with pandas &gt;= 3.0), and setting the option has no impact. This option will be removed in pandas 4.0.
    options.mode.copy_on_write = True

tests/test_textnets.py::test_corpus_df
tests/test_textnets.py::test_corpus_csv
tests/test_textnets.py::test_corpus_files
tests/test_textnets.py::test_corpus_sql
tests/test_textnets.py::test_corpus_save_and_load
  /nix/store/y6r0gisgp83j11l7vs3a1a90533rsmxg-python3.14-textnets-0.10.5/lib/python3.14/site-packages/textnets/corpus.py:187: Pandas4Warning: For backward compatibility, &#x27;str&#x27; dtypes are included by select_dtypes when &#x27;object&#x27; dtype is specified. This behavior is deprecated and will be removed in a future version. Explicitly pass &#x27;str&#x27; to `include` to select them, or to `exclude` to remove them and silence this warning.
  See https://pandas.pydata.org/docs/user_guide/migration-3-strings.html#string-migration-select-dtypes for details on how to write code that works with pandas 2 and 3.
    object_cols = data.select_dtypes(include=&quot;object&quot;).columns

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_textnets.py::test_corpus_long - ValueError: min() iterable argument is empty
============ 1 failed, 29 passed, 1 deselected, 6 warnings in 3.58s ============</pre>

alpaca
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;dropIconThemeCache&quot; }
Removing /nix/store/z4s6ldsij5gffdlskkv0iak8jrhdalg9-alpaca-9.2.5/share/icons/hicolor/icon-theme.cache
Running phase: mimeinfoPreFixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;mimeinfoPreFixupPhase&quot; }
Running phase: dropIconThemeCache
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;dropIconThemeCache&quot; }
Running phase: dropIconThemeCache
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;dropIconThemeCache&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/z4s6ldsij5gffdlskkv0iak8jrhdalg9-alpaca-9.2.5
checking for references to /build/ in /nix/store/z4s6ldsij5gffdlskkv0iak8jrhdalg9-alpaca-9.2.5...
patching script interpreter paths in /nix/store/z4s6ldsij5gffdlskkv0iak8jrhdalg9-alpaca-9.2.5
/nix/store/z4s6ldsij5gffdlskkv0iak8jrhdalg9-alpaca-9.2.5/bin/alpaca_search_provider: interpreter directive changed from &quot;#!/usr/bin/python3&quot; to &quot;/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3&quot;
stripping (with command strip and flags -S -p) in /nix/store/z4s6ldsij5gffdlskkv0iak8jrhdalg9-alpaca-9.2.5/bin
Rewriting #!/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3 to #!/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8
wrapping `/nix/store/z4s6ldsij5gffdlskkv0iak8jrhdalg9-alpaca-9.2.5/bin/alpaca_search_provider&#x27;...
&lt;stdin&gt;: In function ‘main’:
&lt;stdin&gt;:62:6: error: #error makeCWrapper: Unknown argument ${gappsWrapperArgs[@]}
&lt;stdin&gt;:63:6: error: #error makeCWrapper: Unknown argument --prefix PATH : /nix/store/zn3r9nllhmi06dv2nsmnm5g63ha43i8d-xdg-utils-1.2.1/bin:/nix/store/md39cbfcxl0p8mzm2hi91bkv53fkjs2s-ollama-0.40.4/bin</pre>

newelle
<pre>Running phase: dropIconThemeCache
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;dropIconThemeCache&quot; }
Removing /nix/store/nm03w5s1jmriska5gbbx59ay67w8xqlq-newelle-1.5.0/share/icons/hicolor/icon-theme.cache
Running phase: mimeinfoPreFixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;mimeinfoPreFixupPhase&quot; }
Running phase: dropIconThemeCache
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;dropIconThemeCache&quot; }
Running phase: dropIconThemeCache
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;dropIconThemeCache&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/nm03w5s1jmriska5gbbx59ay67w8xqlq-newelle-1.5.0
checking for references to /build/ in /nix/store/nm03w5s1jmriska5gbbx59ay67w8xqlq-newelle-1.5.0...
patching script interpreter paths in /nix/store/nm03w5s1jmriska5gbbx59ay67w8xqlq-newelle-1.5.0
stripping (with command strip and flags -S -p) in /nix/store/nm03w5s1jmriska5gbbx59ay67w8xqlq-newelle-1.5.0/bin
Rewriting #!/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3 to #!/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8
wrapping `/nix/store/nm03w5s1jmriska5gbbx59ay67w8xqlq-newelle-1.5.0/bin/newelle&#x27;...
&lt;stdin&gt;: In function ‘main’:
&lt;stdin&gt;:62:6: error: #error makeCWrapper: Unknown argument ${gappsWrapperArgs[@]}
&lt;stdin&gt;:63:6: error: #error makeCWrapper: Unknown argument --prefix PATH : /nix/store/igq021mih1grnxs4ipd2d6v8ivg27sr1-lsb_release/bin:/nix/store/kwyi4bq5s2qgwbhz6cs4gjy57c2zdxws-bash-interactive-5.3p20/bin:/nix/store/9qh7i54hk78czcdvxwd78q4i1idc9mc3-ffmpeg-9.0.2-bin/bin</pre>

---

Error logs: `aarch64-linux`

python313Packages.textnets
<pre>
/nix/store/5lh82wvfx0ph7r4gpq6cvkd597aqz0rg-python3.13-tqdm-4.70.0/lib/python3.13/site-packages/tqdm/contrib/concurrent.py:104: ValueError
=============================== warnings summary ===============================
../../nix/store/0yg45xf7q1m5xqcbnda06kx18wi0z7jy-python3.13-textnets-0.10.5/lib/python3.13/site-packages/textnets/__init__.py:41
  /nix/store/0yg45xf7q1m5xqcbnda06kx18wi0z7jy-python3.13-textnets-0.10.5/lib/python3.13/site-packages/textnets/__init__.py:41: Pandas4Warning: The &#x27;mode.copy_on_write&#x27; option is deprecated. Copy-on-Write can no longer be disabled (it is always enabled with pandas &gt;= 3.0), and setting the option has no impact. This option will be removed in pandas 4.0.
    options.mode.copy_on_write = True

tests/test_textnets.py::test_corpus_df
tests/test_textnets.py::test_corpus_csv
tests/test_textnets.py::test_corpus_files
tests/test_textnets.py::test_corpus_sql
tests/test_textnets.py::test_corpus_save_and_load
  /nix/store/0yg45xf7q1m5xqcbnda06kx18wi0z7jy-python3.13-textnets-0.10.5/lib/python3.13/site-packages/textnets/corpus.py:187: Pandas4Warning: For backward compatibility, &#x27;str&#x27; dtypes are included by select_dtypes when &#x27;object&#x27; dtype is specified. This behavior is deprecated and will be removed in a future version. Explicitly pass &#x27;str&#x27; to `include` to select them, or to `exclude` to remove them and silence this warning.
  See https://pandas.pydata.org/docs/user_guide/migration-3-strings.html#string-migration-select-dtypes for details on how to write code that works with pandas 2 and 3.
    object_cols = data.select_dtypes(include=&quot;object&quot;).columns

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_textnets.py::test_corpus_long - ValueError: min() iterable argument is empty
============ 1 failed, 29 passed, 1 deselected, 6 warnings in 3.95s ============</pre>

python314Packages.textnets
<pre>
/nix/store/92l318syc58nzld5qgs562i1h3lxgi7z-python3.14-tqdm-4.70.0/lib/python3.14/site-packages/tqdm/contrib/concurrent.py:104: ValueError
=============================== warnings summary ===============================
../../nix/store/7nqbw3p8dssvlvhqiix35pc7378db0pb-python3.14-textnets-0.10.5/lib/python3.14/site-packages/textnets/__init__.py:41
  /nix/store/7nqbw3p8dssvlvhqiix35pc7378db0pb-python3.14-textnets-0.10.5/lib/python3.14/site-packages/textnets/__init__.py:41: Pandas4Warning: The &#x27;mode.copy_on_write&#x27; option is deprecated. Copy-on-Write can no longer be disabled (it is always enabled with pandas &gt;= 3.0), and setting the option has no impact. This option will be removed in pandas 4.0.
    options.mode.copy_on_write = True

tests/test_textnets.py::test_corpus_df
tests/test_textnets.py::test_corpus_csv
tests/test_textnets.py::test_corpus_files
tests/test_textnets.py::test_corpus_sql
tests/test_textnets.py::test_corpus_save_and_load
  /nix/store/7nqbw3p8dssvlvhqiix35pc7378db0pb-python3.14-textnets-0.10.5/lib/python3.14/site-packages/textnets/corpus.py:187: Pandas4Warning: For backward compatibility, &#x27;str&#x27; dtypes are included by select_dtypes when &#x27;object&#x27; dtype is specified. This behavior is deprecated and will be removed in a future version. Explicitly pass &#x27;str&#x27; to `include` to select them, or to `exclude` to remove them and silence this warning.
  See https://pandas.pydata.org/docs/user_guide/migration-3-strings.html#string-migration-select-dtypes for details on how to write code that works with pandas 2 and 3.
    object_cols = data.select_dtypes(include=&quot;object&quot;).columns

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_textnets.py::test_corpus_long - ValueError: min() iterable argument is empty
============ 1 failed, 29 passed, 1 deselected, 6 warnings in 2.81s ============</pre>

newelle
<pre>Installing /build/source/src/handlers/image_generator/openrouter_image_handler.py to /nix/store/asnqqigk4ilhf2avzasri2z65l165ilp-newelle-1.5.0/share/newelle/newelle/handlers/image_generator
Running custom install script &#x27;/nix/store/4fiq6brk7r80mq3277wrkbx64b7wda52-glib-2.88.3-dev/bin/glib-compile-schemas /nix/store/asnqqigk4ilhf2avzasri2z65l165ilp-newelle-1.5.0/share/glib-2.0/schemas&#x27;
Running custom install script &#x27;/nix/store/12p7lb8xcdz1am430q47mx3jccr1s86l-gtk4-4.22.4/bin/gtk4-update-icon-cache -q -t -f /nix/store/asnqqigk4ilhf2avzasri2z65l165ilp-newelle-1.5.0/share/icons/hicolor&#x27;
Running custom install script &#x27;/nix/store/0g5wixhahpvkkl2gjvbdn4brisc1msyj-desktop-file-utils-0.28/bin/update-desktop-database -q /nix/store/asnqqigk4ilhf2avzasri2z65l165ilp-newelle-1.5.0/share/applications&#x27;
Running phase: gappsWrapperArgsHook
Running phase: dropIconThemeCache
Removing /nix/store/asnqqigk4ilhf2avzasri2z65l165ilp-newelle-1.5.0/share/icons/hicolor/icon-theme.cache
Running phase: mimeinfoPreFixupPhase
Running phase: dropIconThemeCache
Running phase: dropIconThemeCache
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/asnqqigk4ilhf2avzasri2z65l165ilp-newelle-1.5.0
checking for references to /build/ in /nix/store/asnqqigk4ilhf2avzasri2z65l165ilp-newelle-1.5.0...
patching script interpreter paths in /nix/store/asnqqigk4ilhf2avzasri2z65l165ilp-newelle-1.5.0
stripping (with command strip and flags -S -p) in /nix/store/asnqqigk4ilhf2avzasri2z65l165ilp-newelle-1.5.0/bin
Rewriting #!/nix/store/lq2fsnmg0q3y0vlxn91w8s8wvj1m6fld-python3-3.14.8/bin/python3 to #!/nix/store/lq2fsnmg0q3y0vlxn91w8s8wvj1m6fld-python3-3.14.8
wrapping `/nix/store/asnqqigk4ilhf2avzasri2z65l165ilp-newelle-1.5.0/bin/newelle&#x27;...
&lt;stdin&gt;: In function ‘main’:
&lt;stdin&gt;:62:6: error: #error makeCWrapper: Unknown argument ${gappsWrapperArgs[@]}
&lt;stdin&gt;:63:6: error: #error makeCWrapper: Unknown argument --prefix PATH : /nix/store/a9br3c168kk3kblm8d6rz3k3pzghf7zr-lsb_release/bin:/nix/store/brnhnyb8lq3sfkdsdq10i5w85b120imz-bash-interactive-5.3p20/bin:/nix/store/g9y74ilr62zmrf7d8n1xv8s723pk0c6l-ffmpeg-9.0.2-bin/bin</pre>

alpaca
<pre>Running custom install script &#x27;/nix/store/4fiq6brk7r80mq3277wrkbx64b7wda52-glib-2.88.3-dev/bin/glib-compile-schemas /nix/store/zv4wsvnlaai6ldmb077ipzmszs8v9ab1-alpaca-9.2.5/share/glib-2.0/schemas&#x27;
Running custom install script &#x27;/nix/store/12p7lb8xcdz1am430q47mx3jccr1s86l-gtk4-4.22.4/bin/gtk4-update-icon-cache -q -t -f /nix/store/zv4wsvnlaai6ldmb077ipzmszs8v9ab1-alpaca-9.2.5/share/icons/hicolor&#x27;
Running custom install script &#x27;/nix/store/0g5wixhahpvkkl2gjvbdn4brisc1msyj-desktop-file-utils-0.28/bin/update-desktop-database -q /nix/store/zv4wsvnlaai6ldmb077ipzmszs8v9ab1-alpaca-9.2.5/share/applications&#x27;
Running phase: gappsWrapperArgsHook
Running phase: dropIconThemeCache
Removing /nix/store/zv4wsvnlaai6ldmb077ipzmszs8v9ab1-alpaca-9.2.5/share/icons/hicolor/icon-theme.cache
Running phase: mimeinfoPreFixupPhase
Running phase: dropIconThemeCache
Running phase: dropIconThemeCache
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/zv4wsvnlaai6ldmb077ipzmszs8v9ab1-alpaca-9.2.5
checking for references to /build/ in /nix/store/zv4wsvnlaai6ldmb077ipzmszs8v9ab1-alpaca-9.2.5...
patching script interpreter paths in /nix/store/zv4wsvnlaai6ldmb077ipzmszs8v9ab1-alpaca-9.2.5
/nix/store/zv4wsvnlaai6ldmb077ipzmszs8v9ab1-alpaca-9.2.5/bin/alpaca_search_provider: interpreter directive changed from &quot;#!/usr/bin/python3&quot; to &quot;/nix/store/lq2fsnmg0q3y0vlxn91w8s8wvj1m6fld-python3-3.14.8/bin/python3&quot;
stripping (with command strip and flags -S -p) in /nix/store/zv4wsvnlaai6ldmb077ipzmszs8v9ab1-alpaca-9.2.5/bin
Rewriting #!/nix/store/lq2fsnmg0q3y0vlxn91w8s8wvj1m6fld-python3-3.14.8/bin/python3 to #!/nix/store/lq2fsnmg0q3y0vlxn91w8s8wvj1m6fld-python3-3.14.8
wrapping `/nix/store/zv4wsvnlaai6ldmb077ipzmszs8v9ab1-alpaca-9.2.5/bin/alpaca_search_provider&#x27;...
&lt;stdin&gt;: In function ‘main’:
&lt;stdin&gt;:62:6: error: #error makeCWrapper: Unknown argument ${gappsWrapperArgs[@]}
&lt;stdin&gt;:63:6: error: #error makeCWrapper: Unknown argument --prefix PATH : /nix/store/v4j60vm5vnll4fc7897q03syklwdqlxh-xdg-utils-1.2.1/bin:/nix/store/9gqv76iik29xhds41azpghwx7wajkmym-ollama-0.40.4/bin</pre>

---

python313Packages.textnets
<pre>kwargs = {}

    def memof(*args, **kwargs):
        k = key(args, kwargs)
        try:
&gt;           return cache[k]
                   ^^^^^^^^
E           KeyError: &lt;Corpus with 1000 documents using language model &#x27;en_core_web_sm&#x27;&gt;

/nix/store/pbvnqaq3bqcq0grf0kp8qwv3vyb64jiy-python3.13-toolz-1.1.0/lib/python3.13/site-packages/toolz/functoolz.py:457: KeyError

During handling of the above exception, another exception occurred:

    def test_corpus_long():
        &quot;&quot;&quot;Test parallelized NLP on a long series.&quot;&quot;&quot;
        s = pd.Series(
            [
                &quot;one&quot;,
                &quot;two&quot;,
                &quot;thr</pre>

python314Packages.textnets
<pre>/nix/store/zd2m32jph35nnx2qsr9239709b7c1lhx-python3.14-tqdm-4.70.0/lib/python3.14/site-packages/tqdm/contrib/concurrent.py:104: ValueError
=============================== warnings summary ===============================
../../../../../store/751whk0gblrchgm75n9b57bflg9612xw-python3.14-textnets-0.10.5/lib/python3.14/site-packages/textnets/__init__.py:41
  /nix/store/751whk0gblrchgm75n9b57bflg9612xw-python3.14-textnets-0.10.5/lib/python3.14/site-packages/textnets/__init__.py:41: Pandas4Warning: The &#x27;mode.copy_on_write&#x27; option is deprecated. Copy-on-Write can no longer be disabled (it is always enabled with pandas &gt;= 3.0), and setting the option has no impact. This option will be removed in pandas 4.0.
    options.mode.copy_on_write = True

tests/test_textnets.py::test_corpus_df
tests/test_textnets.py::test_corpus_csv
tests/test_textnets.py::test_corpus_files
tests/test_textnets.py::test_corpus_sql
tests/test_textnets.py::test_corpus_save_and_load
  /nix/store/751whk0gblrchgm75n9b57bflg9612xw-python3.14-textnets-0.10.5/lib/python3.14/site-packages/textnets/corpus.py:187: Pandas4Warning: For backward compatibility, &#x27;str&#x27; dtypes are included by select_dtypes when &#x27;object&#x27; dtype is specified. This behavior is deprecated and will be removed in a future version. Explicitly pass &#x27;str&#x27; to `include` to select them, or to `exclude` to remove them and silence this warning.
  See https://pandas.pydata.org/docs/user_guide/migration-3-strings.html#string-migration-select-dtypes for details on how to write code that works with pandas 2 and 3.
    object_cols = data.select_dtypes(include=&quot;object&quot;).columns

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_textnets.py::test_corpus_long - ValueError: min() iterable argument is empty
FAILED tests/test_textnets.py::test_plot_backbone - ValueError: min() iterable argument is empty
============ 2 failed, 28 passed, 1 deselected, 6 warnings in 2.07s ============</pre>
