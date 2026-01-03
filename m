From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.langsmith: 0.4.59 -> 0.5.1
Date: Sat, 03 Jan 2026 21:01:25 +0000
Message-ID: <474623.c3707353853@nixpkgs.nixlore.dev>
In-Reply-To: <474623@nixpkgs.nixlore.dev>
References: <474623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474623#issuecomment-3707353853
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 474623`
Commit: `c46a39c7be8d45091e1d982208685f694726b60e`

---
### `aarch64-darwin`

  :x: 32 packages failed to build:

- python313Packages.langchain-community
- python313Packages.langchain-community.dist
- python313Packages.langchain-experimental
- python313Packages.langchain-experimental.dist
- python313Packages.langchain-mongodb
- python313Packages.langchain-mongodb.dist
- python313Packages.langgraph-checkpoint-mongodb
- python313Packages.langgraph-checkpoint-mongodb.dist
- python313Packages.langgraph-store-mongodb
- python313Packages.langgraph-store-mongodb.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist
- python314Packages.great-tables
- python314Packages.great-tables.dist
- python314Packages.langchain-chroma
- python314Packages.langchain-chroma.dist
- python314Packages.langchain-community
- python314Packages.langchain-community.dist
- python314Packages.langchain-experimental
- python314Packages.langchain-experimental.dist
- python314Packages.langchain-fireworks
- python314Packages.langchain-fireworks.dist
- python314Packages.langchain-huggingface
- python314Packages.langchain-huggingface.dist
- python314Packages.langchain-mongodb
- python314Packages.langchain-mongodb.dist
- python314Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-checkpoint-mongodb.dist
- python314Packages.langgraph-store-mongodb
- python314Packages.langgraph-store-mongodb.dist
- python314Packages.shiny
- python314Packages.shiny.dist

  :white_check_mark: 122 packages built:

- langgraph-cli (python313Packages.langgraph-cli)
- langgraph-cli.dist (python313Packages.langgraph-cli.dist)
- mlflow-server
- mlflow-server.dist
- pentestgpt
- pentestgpt.dist
- python313Packages.databricks-sdk
- python313Packages.databricks-sdk.dist
- python313Packages.great-tables
- python313Packages.great-tables.dist
- python313Packages.langchain
- python313Packages.langchain-anthropic
- python313Packages.langchain-anthropic.dist
- python313Packages.langchain-aws
- python313Packages.langchain-aws.dist
- python313Packages.langchain-azure-dynamic-sessions
- python313Packages.langchain-azure-dynamic-sessions.dist
- python313Packages.langchain-chroma
- python313Packages.langchain-chroma.dist
- python313Packages.langchain-classic
- python313Packages.langchain-classic.dist
- python313Packages.langchain-core
- python313Packages.langchain-core.dist
- python313Packages.langchain-deepseek
- python313Packages.langchain-deepseek.dist
- python313Packages.langchain-fireworks
- python313Packages.langchain-fireworks.dist
- python313Packages.langchain-google-genai
- python313Packages.langchain-google-genai.dist
- python313Packages.langchain-groq
- python313Packages.langchain-groq.dist
- python313Packages.langchain-huggingface
- python313Packages.langchain-huggingface.dist
- python313Packages.langchain-mistralai
- python313Packages.langchain-mistralai.dist
- python313Packages.langchain-ollama
- python313Packages.langchain-ollama.dist
- python313Packages.langchain-openai
- python313Packages.langchain-openai.dist
- python313Packages.langchain-perplexity
- python313Packages.langchain-perplexity.dist
- python313Packages.langchain-tests
- python313Packages.langchain-tests.dist
- python313Packages.langchain-text-splitters
- python313Packages.langchain-text-splitters.dist
- python313Packages.langchain-xai
- python313Packages.langchain-xai.dist
- python313Packages.langchain.dist
- python313Packages.langgraph
- python313Packages.langgraph-checkpoint
- python313Packages.langgraph-checkpoint-postgres
- python313Packages.langgraph-checkpoint-postgres.dist
- python313Packages.langgraph-checkpoint-sqlite
- python313Packages.langgraph-checkpoint-sqlite.dist
- python313Packages.langgraph-checkpoint.dist
- python313Packages.langgraph-prebuilt
- python313Packages.langgraph-prebuilt.dist
- python313Packages.langgraph-runtime-inmem
- python313Packages.langgraph-runtime-inmem.dist
- python313Packages.langgraph.dist
- python313Packages.langsmith
- python313Packages.langsmith.dist
- python313Packages.mlflow
- python313Packages.mlflow.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.sagemaker-mlflow
- python313Packages.sagemaker-mlflow.dist
- python313Packages.shiny
- python313Packages.shiny.dist
- python314Packages.databricks-sdk
- python314Packages.databricks-sdk.dist
- python314Packages.langchain
- python314Packages.langchain-anthropic
- python314Packages.langchain-anthropic.dist
- python314Packages.langchain-aws
- python314Packages.langchain-aws.dist
- python314Packages.langchain-azure-dynamic-sessions
- python314Packages.langchain-azure-dynamic-sessions.dist
- python314Packages.langchain-classic
- python314Packages.langchain-classic.dist
- python314Packages.langchain-core
- python314Packages.langchain-core.dist
- python314Packages.langchain-deepseek
- python314Packages.langchain-deepseek.dist
- python314Packages.langchain-google-genai
- python314Packages.langchain-google-genai.dist
- python314Packages.langchain-groq
- python314Packages.langchain-groq.dist
- python314Packages.langchain-mistralai
- python314Packages.langchain-mistralai.dist
- python314Packages.langchain-ollama
- python314Packages.langchain-ollama.dist
- python314Packages.langchain-openai
- python314Packages.langchain-openai.dist
- python314Packages.langchain-perplexity
- python314Packages.langchain-perplexity.dist
- python314Packages.langchain-tests
- python314Packages.langchain-tests.dist
- python314Packages.langchain-text-splitters
- python314Packages.langchain-text-splitters.dist
- python314Packages.langchain-xai
- python314Packages.langchain-xai.dist
- python314Packages.langchain.dist
- python314Packages.langgraph
- python314Packages.langgraph-checkpoint
- python314Packages.langgraph-checkpoint-postgres
- python314Packages.langgraph-checkpoint-postgres.dist
- python314Packages.langgraph-checkpoint-sqlite
- python314Packages.langgraph-checkpoint-sqlite.dist
- python314Packages.langgraph-checkpoint.dist
- python314Packages.langgraph-cli
- python314Packages.langgraph-cli.dist
- python314Packages.langgraph-prebuilt
- python314Packages.langgraph-prebuilt.dist
- python314Packages.langgraph-runtime-inmem
- python314Packages.langgraph-runtime-inmem.dist
- python314Packages.langgraph.dist
- python314Packages.langsmith
- python314Packages.langsmith.dist

---

Error logs: `aarch64-darwin`

python313Packages.langchain-community
<pre>FAILED tests/unit_tests/test_sql_database_schema.py::test_table_info - sqlalchemy.exc.ProgrammingError: (_duckdb.CatalogException) Catalog Error: Table with name pg_collation does not exist!
Did you mean &quot;pg_constraint&quot;?

LINE 6: FROM pg_catalog.pg_collation
             ^
[SQL: SELECT pg_catalog.pg_attribute.attname AS name, pg_catalog.format_type(pg_catalog.pg_attribute.atttypid, pg_catalog.pg_attribute.atttypmod) AS format_type, (SELECT pg_catalog.pg_get_expr(pg_catalog.pg_attrdef.adbin, pg_catalog.pg_attrdef.adrelid) AS pg_get_expr_1
FROM pg_catalog.pg_attrdef
WHERE pg_catalog.pg_attrdef.adrelid = pg_catalog.pg_attribute.attrelid AND pg_catalog.pg_attrdef.adnum = pg_catalog.pg_attribute.attnum AND pg_catalog.pg_attribute.atthasdef) AS &quot;default&quot;, pg_catalog.pg_attribute.attnotnull AS not_null, pg_catalog.pg_class.relname AS table_name, pg_catalog.pg_description.description AS comment, NULL AS generated, NULL AS identity_options, CASE WHEN (pg_catalog.pg_attribute.attcollation != $1 AND (SELECT pg_catalog.pg_type.typcollation
FROM pg_catalog.pg_type
WHERE pg_catalog.pg_type.oid = pg_catalog.pg_attribute.atttypid) != pg_catalog.pg_attribute.attcollation) THEN (SELECT pg_catalog.pg_collation.collname
FROM pg_catalog.pg_collation
WHERE pg_catalog.pg_collation.oid = pg_catalog.pg_attribute.attcollation) ELSE NULL END AS collation
FROM pg_catalog.pg_class LEFT OUTER JOIN pg_catalog.pg_attribute ON pg_catalog.pg_class.oid = pg_catalog.pg_attribute.attrelid AND pg_catalog.pg_attribute.attnum &gt; $2 AND NOT pg_catalog.pg_attribute.attisdropped LEFT OUTER JOIN pg_catalog.pg_description ON pg_catalog.pg_description.objoid = pg_catalog.pg_attribute.attrelid AND pg_catalog.pg_description.objsubid = pg_catalog.pg_attribute.attnum JOIN pg_catalog.pg_namespace ON pg_catalog.pg_namespace.oid = pg_catalog.pg_class.relnamespace
WHERE pg_catalog.pg_class.relkind = ANY (ARRAY[$3, $4, $5]) AND pg_catalog.pg_table_is_visible(pg_catalog.pg_class.oid) AND pg_catalog.pg_namespace.nspname != $6 AND pg_namespace.nspname = $7 AND pg_catalog.pg_class.relname IN ($8) ORDER BY pg_catalog.pg_class.relname, pg_catalog.pg_attribute.attnum]
[parameters: (0, 0, &#x27;r&#x27;, &#x27;p&#x27;, &#x27;f&#x27;, &#x27;pg_catalog&#x27;, &#x27;schema_a&#x27;, &#x27;user&#x27;)]
(Background on this error at: https://sqlalche.me/e/20/f405)
FAILED tests/unit_tests/test_sql_database_schema.py::test_sql_database_run - Failed: DID NOT WARN. No warnings of type (&lt;class &#x27;Warning&#x27;&gt;,) were emitted.
 Emitted warnings: [].
== 2 failed, 1072 passed, 688 skipped, 5 deselected, 1021 warnings in 11.30s ===
Failed to send compressed multipart ingest: langsmith.utils.LangSmithError: Failed to POST https://api.smith.langchain.com/runs/multipart in LangSmith API. HTTPError(&#x27;403 Client Error: Forbidden for url: https://api.smith.langchain.com/runs/multipart&#x27;, &#x27;{&quot;error&quot;:&quot;Forbidden&quot;}\n&#x27;)</pre>

python314Packages.langchain-community
<pre>FAILED tests/unit_tests/test_sql_database_schema.py::test_table_info - sqlalchemy.exc.ProgrammingError: (_duckdb.CatalogException) Catalog Error: Table with name pg_collation does not exist!
Did you mean &quot;pg_constraint&quot;?

LINE 6: FROM pg_catalog.pg_collation
             ^
[SQL: SELECT pg_catalog.pg_attribute.attname AS name, pg_catalog.format_type(pg_catalog.pg_attribute.atttypid, pg_catalog.pg_attribute.atttypmod) AS format_type, (SELECT pg_catalog.pg_get_expr(pg_catalog.pg_attrdef.adbin, pg_catalog.pg_attrdef.adrelid) AS pg_get_expr_1
FROM pg_catalog.pg_attrdef
WHERE pg_catalog.pg_attrdef.adrelid = pg_catalog.pg_attribute.attrelid AND pg_catalog.pg_attrdef.adnum = pg_catalog.pg_attribute.attnum AND pg_catalog.pg_attribute.atthasdef) AS &quot;default&quot;, pg_catalog.pg_attribute.attnotnull AS not_null, pg_catalog.pg_class.relname AS table_name, pg_catalog.pg_description.description AS comment, NULL AS generated, NULL AS identity_options, CASE WHEN (pg_catalog.pg_attribute.attcollation != $1 AND (SELECT pg_catalog.pg_type.typcollation
FROM pg_catalog.pg_type
WHERE pg_catalog.pg_type.oid = pg_catalog.pg_attribute.atttypid) != pg_catalog.pg_attribute.attcollation) THEN (SELECT pg_catalog.pg_collation.collname
FROM pg_catalog.pg_collation
WHERE pg_catalog.pg_collation.oid = pg_catalog.pg_attribute.attcollation) ELSE NULL END AS collation
FROM pg_catalog.pg_class LEFT OUTER JOIN pg_catalog.pg_attribute ON pg_catalog.pg_class.oid = pg_catalog.pg_attribute.attrelid AND pg_catalog.pg_attribute.attnum &gt; $2 AND NOT pg_catalog.pg_attribute.attisdropped LEFT OUTER JOIN pg_catalog.pg_description ON pg_catalog.pg_description.objoid = pg_catalog.pg_attribute.attrelid AND pg_catalog.pg_description.objsubid = pg_catalog.pg_attribute.attnum JOIN pg_catalog.pg_namespace ON pg_catalog.pg_namespace.oid = pg_catalog.pg_class.relnamespace
WHERE pg_catalog.pg_class.relkind = ANY (ARRAY[$3, $4, $5]) AND pg_catalog.pg_table_is_visible(pg_catalog.pg_class.oid) AND pg_catalog.pg_namespace.nspname != $6 AND pg_namespace.nspname = $7 AND pg_catalog.pg_class.relname IN ($8) ORDER BY pg_catalog.pg_class.relname, pg_catalog.pg_attribute.attnum]
[parameters: (0, 0, &#x27;r&#x27;, &#x27;p&#x27;, &#x27;f&#x27;, &#x27;pg_catalog&#x27;, &#x27;schema_a&#x27;, &#x27;user&#x27;)]
(Background on this error at: https://sqlalche.me/e/20/f405)
FAILED tests/unit_tests/test_sql_database_schema.py::test_sql_database_run - Failed: DID NOT WARN. No warnings of type (&lt;class &#x27;Warning&#x27;&gt;,) were emitted.
 Emitted warnings: [].
=== 3 failed, 1071 passed, 688 skipped, 5 deselected, 541 warnings in 8.82s ====
Failed to send compressed multipart ingest: langsmith.utils.LangSmithError: Failed to POST https://api.smith.langchain.com/runs/multipart in LangSmith API. HTTPError(&#x27;403 Client Error: Forbidden for url: https://api.smith.langchain.com/runs/multipart&#x27;, &#x27;{&quot;error&quot;:&quot;Forbidden&quot;}\n&#x27;)</pre>
