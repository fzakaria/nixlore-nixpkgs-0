From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.langsmith: 0.4.59 -> 0.5.1
Date: Sat, 03 Jan 2026 20:59:28 +0000
Message-ID: <474623.c3707352754@nixpkgs.nixlore.dev>
In-Reply-To: <474623@nixpkgs.nixlore.dev>
References: <474623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474623#issuecomment-3707352754
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 474623`
Commit: `c46a39c7be8d45091e1d982208685f694726b60e`

---
### `x86_64-linux`

  :x: 58 packages failed to build:

- open-webui
- open-webui.dist
- python313Packages.executorch
- python313Packages.executorch.dist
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
- python314Packages.databricks-sdk
- python314Packages.databricks-sdk.dist
- python314Packages.langchain
- python314Packages.langchain-anthropic
- python314Packages.langchain-anthropic.dist
- python314Packages.langchain-azure-dynamic-sessions
- python314Packages.langchain-azure-dynamic-sessions.dist
- python314Packages.langchain-chroma
- python314Packages.langchain-chroma.dist
- python314Packages.langchain-classic
- python314Packages.langchain-classic.dist
- python314Packages.langchain-community
- python314Packages.langchain-community.dist
- python314Packages.langchain-deepseek
- python314Packages.langchain-deepseek.dist
- python314Packages.langchain-experimental
- python314Packages.langchain-experimental.dist
- python314Packages.langchain-fireworks
- python314Packages.langchain-fireworks.dist
- python314Packages.langchain-huggingface
- python314Packages.langchain-huggingface.dist
- python314Packages.langchain-mongodb
- python314Packages.langchain-mongodb.dist
- python314Packages.langchain-openai
- python314Packages.langchain-openai.dist
- python314Packages.langchain-xai
- python314Packages.langchain-xai.dist
- python314Packages.langchain.dist
- python314Packages.langgraph
- python314Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-checkpoint-mongodb.dist
- python314Packages.langgraph-checkpoint-postgres
- python314Packages.langgraph-checkpoint-postgres.dist
- python314Packages.langgraph-cli
- python314Packages.langgraph-cli.dist
- python314Packages.langgraph-prebuilt
- python314Packages.langgraph-prebuilt.dist
- python314Packages.langgraph-runtime-inmem
- python314Packages.langgraph-runtime-inmem.dist
- python314Packages.langgraph-store-mongodb
- python314Packages.langgraph-store-mongodb.dist
- python314Packages.langgraph.dist

  :white_check_mark: 100 packages built:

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
- python314Packages.great-tables
- python314Packages.great-tables.dist
- python314Packages.langchain-aws
- python314Packages.langchain-aws.dist
- python314Packages.langchain-core
- python314Packages.langchain-core.dist
- python314Packages.langchain-google-genai
- python314Packages.langchain-google-genai.dist
- python314Packages.langchain-groq
- python314Packages.langchain-groq.dist
- python314Packages.langchain-mistralai
- python314Packages.langchain-mistralai.dist
- python314Packages.langchain-ollama
- python314Packages.langchain-ollama.dist
- python314Packages.langchain-perplexity
- python314Packages.langchain-perplexity.dist
- python314Packages.langchain-tests
- python314Packages.langchain-tests.dist
- python314Packages.langchain-text-splitters
- python314Packages.langchain-text-splitters.dist
- python314Packages.langgraph-checkpoint
- python314Packages.langgraph-checkpoint-sqlite
- python314Packages.langgraph-checkpoint-sqlite.dist
- python314Packages.langgraph-checkpoint.dist
- python314Packages.langsmith
- python314Packages.langsmith.dist
- python314Packages.shiny
- python314Packages.shiny.dist

---

Error logs: `x86_64-linux`

python313Packages.langchain-community
<pre>WHERE pg_catalog.pg_collation.oid = pg_catalog.pg_attribute.attcollation) ELSE NULL END AS collation
FROM pg_catalog.pg_class LEFT OUTER JOIN pg_catalog.pg_attribute ON pg_catalog.pg_class.oid = pg_catalog.pg_attribute.attrelid AND pg_catalog.pg_attribute.attnum &gt; $2 AND NOT pg_catalog.pg_attribute.attisdropped LEFT OUTER JOIN pg_catalog.pg_description ON pg_catalog.pg_description.objoid = pg_catalog.pg_attribute.attrelid AND pg_catalog.pg_description.objsubid = pg_catalog.pg_attribute.attnum JOIN pg_catalog.pg_namespace ON pg_catalog.pg_namespace.oid = pg_catalog.pg_class.relnamespace
WHERE pg_catalog.pg_class.relkind = ANY (ARRAY[$3, $4, $5]) AND pg_catalog.pg_table_is_visible(pg_catalog.pg_class.oid) AND pg_catalog.pg_namespace.nspname != $6 AND pg_namespace.nspname = $7 AND pg_catalog.pg_class.relname IN ($8) ORDER BY pg_catalog.pg_class.relname, pg_catalog.pg_attribute.attnum]
[parameters: (0, 0, &#x27;r&#x27;, &#x27;p&#x27;, &#x27;f&#x27;, &#x27;pg_catalog&#x27;, &#x27;schema_a&#x27;, &#x27;user&#x27;)]
(Background on this error at: https://sqlalche.me/e/20/f405)
FAILED tests/unit_tests/test_sql_database_schema.py::test_sql_database_run - Failed: DID NOT WARN. No warnings of type (&lt;class &#x27;Warning&#x27;&gt;,) were emitted.
 Emitted warnings: [].
=== 2 failed, 1072 passed, 688 skipped, 5 deselected, 1021 warnings in 9.72s ===
Failed to multipart ingest runs: Connection error caused failure to POST https://api.smith.langchain.com/runs/multipart in LangSmith API. Please confirm your internet connection. ConnectionError(MaxRetryError(&#x27;HTTPSConnectionPool(host=\&#x27;api.smith.langchain.com\&#x27;, port=443): Max retries exceeded with url: /runs/multipart (Caused by NameResolutionError(&quot;HTTPSConnection(host=\&#x27;api.smith.langchain.com\&#x27;, port=443): Failed to resolve \&#x27;api.smith.langchain.com\&#x27; ([Errno -3] Temporary failure in name resolution)&quot;))&#x27;))
Content-Length: 223378
API Key: fooootrace=019b859d-4f92-7692-b7d9-9c650c507f8c,id=019b859d-4f92-7692-b7d9-9c650c507f8c; trace=019b859d-4f92-7692-b7d9-9c650c507f8c,id=019b859d-4f96-7662-aa3b-3b99ce410d27; trace=019b859d-4f92-7692-b7d9-9c650c507f8c,id=019b859d-4f96-7662-aa3b-3bab1c80c604; trace=019b859d-4f92-7692-b7d9-9c650c507f8c,id=019b859d-4f97-7432-b4bc-dff562fac56f; trace=019b859d-4f92-7692-b7d9-9c650c507f8c,id=019b859d-4f98-7642-a668-2a1ca09b5a4e; trace=019b859d-4f98-7642-a668-2a2fe6038a59,id=019b859d-4f98-7642-a668-2a2fe6038a59; trace=019b859d-4f98-7642-a668-2a2fe6038a59,id=019b859d-4f98-7642-a668-2a380acae56a; trace=019b859d-4f98-7642-a668-2a2fe6038a59,id=019b859d-4f99-70d1-9671-107069321d0d; trace=019b859d-4f98-7642-a668-2a2fe6038a59,id=019b859d-4f99-70d1-9671-1086186b4ea6; trace=019b859d-4f98-7642-a668-2a2fe6038a59,id=019b859d-4f9a-7711-9ec5-d912794ec131; trace=019b859d-4f9a-7711-9ec5-d9295a72ccb9,id=019b859d-4f9a-7711-9ec5-d9295a72ccb9; trace=019b859d-4f9a-7711-9ec5-d9295a72ccb9,id=019b859d-4f9b-7a71-9015-3467d7187374; trace=019b859d-4f9a-7711-9ec5-d9295a72ccb9,id=019b859d-4f9b-7a71-9015-347b66bc4319; trace=019b859d-4fa3-7d42-af3d-2960816ade4a,id=019b859d-4fa3-7d42-af3d-2960816ade4a; trace=019b859d-4fa3-7d42-af3d-2960816ade4a,id=019b859d-4fa4-7280-ada8-9a3b50da3b20; trace=019b859d-4fa3-7d42-af3d-2960816ade4a,id=019b859d-4fa4-7280-ada8-9a4b8e122a15; trace=019b859d-4fa4-7280-ada8-9a5065db9f25,id=019b859d-4fa4-7280-ada8-9a5065db9f25; trace=019b859d-4fa4-7280-ada8-9a5065db9f25,id=019b859d-4fa5-7333-9194-8abe7630404b; trace=019b859d-4fa5-7333-9194-8acef1c40c33,id=019b859d-4fa5-7333-9194-8acef1c40c33; trace=019b859d-4fa5-7333-9194-8acef1c40c33,id=019b859d-4fa6-7f02-a132-2bed6510a294; trace=019b859d-4fa5-7333-9194-8acef1c40c33,id=019b859d-4fa6-7f02-a132-2bff30c94efe; trace=019b859d-4fa6-7f02-a132-2c0b86976c2e,id=019b859d-4fa6-7f02-a132-2c0b86976c2e; trace=019b859d-4fa6-7f02-a132-2c0b86976c2e,id=019b859d-4fa6-7f02-a132-2c1c4ca31a90; trace=019b859d-4fb8-7f00-a39c-db06de90b323,id=019b859d-4fb8-7f00-a39c-db06de90b323; trace=019b859d-4fb9-7dc2-8aae-1e7f9458de92,id=019b859d-4fb9-7dc2-8aae-1e7f9458de92; trace=019b859d-4fb9-7dc2-8aae-1e7f9458de92,id=019b859d-4fba-76d2-8363-f98f580fcbf1; trace=019b859d-4fba-76d2-8363-f99929055209,id=019b859d-4fba-76d2-8363-f99929055209; trace=019b859d-4fba-76d2-8363-f99929055209,id=019b859d-4fba-76d2-8363-f9a4edcc0ea3; trace=019b859d-4fbc-7af1-84f7-3dea0222eab5,id=019b859d-4fbc-7af1-84f7-3dea0222eab5; trace=019b859d-4fbc-7af1-84f7-3dea0222eab5,id=019b859d-4fbc-7af1-84f7-3df573afe48d; trace=019b859d-4fbe-7f10-9856-2651677b4626,id=019b859d-4fbe-7f10-9856-2651677b4626; trace=019b859d-4fbe-7f10-9856-2651677b4626,id=019b859d-4fbe-7f10-9856-2665cac6fa55; trace=019b859d-4fc0-77b3-b42b-9945013a60c8,id=019b859d-4fc0-77b3-b42b-9945013a60c8; trace=019b859d-4fc0-77b3-b42b-9945013a60c8,id=019b859d-4fc0-77b3-b42b-995bfbbe2207; trace=019b859d-4fc0-77b3-b42b-9945013a60c8,id=019b859d-4fc0-77b3-b42b-996da8ddb34b; trace=019b859d-4fc0-77b3-b42b-9945013a60c8,id=019b859d-4fc1-7e30-8630-02c1b5f8e1b0; trace=019b859d-4fc0-77b3-b42b-9945013a60c8,id=019b859d-4fc1-7e30-8630-02d19771201c; trace=019b859d-4fc3-7653-b96f-4fc2fd64fc80,id=019b859d-4fc3-7653-b96f-4fc2fd64fc80; trace=019b859d-4fc3-7653-b96f-4fc2fd64fc80,id=019b859d-4fc3-7653-b96f-4fd25fce57d0; trace=019b859d-4fc3-7653-b96f-4fc2fd64fc80,id=019b859d-4fc3-7653-b96f-4fe3d984d005; trace=019b859d-4fc3-7653-b96f-4fc2fd64fc80,id=019b859d-4fc3-7653-b96f-4ff2b9aa2391; trace=019b859d-4fc3-7653-b96f-4fc2fd64fc80,id=019b859d-4fc4-7833-8afd-e3215564fdd8; trace=019b859d-4fc7-7c40-9a2b-57ffd8d13d91,id=019b859d-4fc7-7c40-9a2b-57ffd8d13d91; trace=019b859d-4fc7-7c40-9a2b-57ffd8d13d91,id=019b859d-4fc8-7392-8a4f-d095eb8d5e1a; trace=019b859d-4fc7-7c40-9a2b-57ffd8d13d91,id=019b859d-4fc8-7392-8a4f-d0afd0eda04a; trace=019b859d-4fc7-7c40-9a2b-57ffd8d13d91,id=019b859d-4fc8-7392-8a4f-d0bef963e393; trace=019b859d-4fc7-7c40-9a2b-57ffd8d13d91,id=019b859d-4fc9-71a1-87a4-b22310bf6378
Failed to multipart ingest runs: Connection error caused failure to POST https://api.smith.langchain.com/runs/multipart in LangSmith API. Please confirm your internet connection. ConnectionError(MaxRetryError(&#x27;HTTPSConnectionPool(host=\&#x27;api.smith.langchain.com\&#x27;, port=443): Max retries exceeded with url: /runs/multipart (Caused by NameResolutionError(&quot;HTTPSConnection(host=\&#x27;api.smith.langchain.com\&#x27;, port=443): Failed to resolve \&#x27;api.smith.langchain.com\&#x27; ([Errno -3] Temporary failure in name resolution)&quot;))&#x27;))
Content-Length: 141670
API Key: fooootrace=019b859d-5116-7870-a12a-f65f77284fa2,id=019b859d-5116-7870-a12a-f65f77284fa2; trace=019b859d-5119-7263-950e-82649962e973,id=019b859d-5119-7263-950e-82649962e973; trace=019b859d-55a6-7b20-b6ed-250e34f34cde,id=019b859d-55a6-7b20-b6ed-250e34f34cde; trace=019b859d-5626-71f2-a1bd-a0c8873e63d2,id=019b859d-5626-71f2-a1bd-a0c8873e63d2; trace=019b859d-563c-7690-9de9-ea41f7614939,id=019b859d-563c-7690-9de9-ea41f7614939; trace=019b859d-5652-7ef1-abd8-5e3292146435,id=019b859d-5652-7ef1-abd8-5e3292146435; trace=019b859d-5668-7b10-b808-8339d98acbee,id=019b859d-5668-7b10-b808-8339d98acbee; trace=019b859d-5b29-7c02-a543-b47cdfb46ba6,id=019b859d-5b29-7c02-a543-b47cdfb46ba6; trace=019b859d-5b2b-7092-bfd0-e25406523de3,id=019b859d-5b2b-7092-bfd0-e25406523de3; trace=019b859d-5b2d-79c3-961a-af1ce9421f95,id=019b859d-5b2d-79c3-961a-af1ce9421f95; trace=019b859d-5b41-7293-8edc-2d7dc9ed5226,id=019b859d-5b41-7293-8edc-2d7dc9ed5226; trace=019b859d-5b44-78d2-9d6e-23455026ed9e,id=019b859d-5b44-78d2-9d6e-23455026ed9e; trace=019b859d-5b6a-7283-89a0-575866c447bb,id=019b859d-5b6a-7283-89a0-575866c447bb; trace=019b859d-5b6c-7fe2-a5fa-db57ef573f78,id=019b859d-5b6c-7fe2-a5fa-db57ef573f78; trace=019b859d-5b6e-7062-82f1-20937d8dd50c,id=019b859d-5b6e-7062-82f1-20937d8dd50c; trace=019b859d-5b73-7b91-82a2-9db461b2d96a,id=019b859d-5b73-7b91-82a2-9db461b2d96a; trace=019b859d-5b80-76b1-b98d-43c9fd7765d9,id=019b859d-5b80-76b1-b98d-43c9fd7765d9; trace=019b859d-5b82-74c0-88cf-17a702dc1a5c,id=019b859d-5b82-74c0-88cf-17a702dc1a5c; trace=019b859d-5b83-7182-b4c1-5f3dfcfe66fd,id=019b859d-5b83-7182-b4c1-5f3dfcfe66fd; trace=019b859d-5b85-7400-819b-e2ae5c07b5bb,id=019b859d-5b85-7400-819b-e2ae5c07b5bb; trace=019b859d-5b87-7cb0-82e9-53d3f756fa88,id=019b859d-5b87-7cb0-82e9-53d3f756fa88; trace=019b859d-5b89-77e2-a817-befb28b10af4,id=019b859d-5b89-77e2-a817-befb28b10af4; trace=019b859d-5c58-78a2-9aa6-4c3f2b6968a6,id=019b859d-5c58-78a2-9aa6-4c3f2b6968a6; trace=019b859d-5c59-75c0-b2ee-6a846895c917,id=019b859d-5c59-75c0-b2ee-6a846895c917; trace=019b859d-5c59-75c0-b2ee-6a94fab5b8e6,id=019b859d-5c59-75c0-b2ee-6a94fab5b8e6; trace=019b859d-5c5b-76f2-9c8b-bf4f21b5878f,id=019b859d-5c5b-76f2-9c8b-bf4f21b5878f; trace=019b859d-5c5d-7360-99d1-3e7166b3561d,id=019b859d-5c5d-7360-99d1-3e7166b3561d; trace=019b859d-5c5e-7982-bfc4-cb8daf8943a6,id=019b859d-5c5e-7982-bfc4-cb8daf8943a6; trace=019b859d-5c72-7850-ac4f-39fd28d0fbf7,id=019b859d-5c72-7850-ac4f-39fd28d0fbf7; trace=019b859d-5c7d-7a02-a7bc-f6a45426a8de,id=019b859d-5c7d-7a02-a7bc-f6a45426a8de; trace=019b859d-5c7f-7082-b3a5-3e8748f93b04,id=019b859d-5c7f-7082-b3a5-3e8748f93b04; trace=019b859d-5c85-7613-8992-382c2ac74c4b,id=019b859d-5c85-7613-8992-382c2ac74c4b; trace=019b859d-5ca2-7e40-96fa-43b087823811,id=019b859d-5ca2-7e40-96fa-43b087823811; trace=019b859d-5ca6-79c1-acd3-9b1b4d0390c9,id=019b859d-5ca6-79c1-acd3-9b1b4d0390c9; trace=019b859d-5ca8-7691-b791-8455210abf3b,id=019b859d-5ca8-7691-b791-8455210abf3b; trace=019b859d-5cae-7bd1-8693-9e237680691d,id=019b859d-5cae-7bd1-8693-9e237680691d; trace=019b859d-5cb3-7411-b98f-f06864bb1216,id=019b859d-5cb3-7411-b98f-f06864bb1216; trace=019b859d-5cb3-7411-b98f-f0789faf822b,id=019b859d-5cb3-7411-b98f-f0789faf822b; trace=019b859d-5cb7-7b63-abe4-386246d6a4eb,id=019b859d-5cb7-7b63-abe4-386246d6a4eb; trace=019b859d-5cb9-7640-937c-4cd259bbffa3,id=019b859d-5cb9-7640-937c-4cd259bbffa3; trace=019b859d-5cbd-7d61-b23f-6cdf19e487ed,id=019b859d-5cbd-7d61-b23f-6cdf19e487ed; trace=019b859d-5cbd-7d61-b23f-6ce2f56a0a30,id=019b859d-5cbd-7d61-b23f-6ce2f56a0a30; trace=019b859d-5cc3-74c1-b088-493488a64951,id=019b859d-5cc3-74c1-b088-493488a64951; trace=019b859d-5cc4-70b1-a0e3-225f9a43319e,id=019b859d-5cc4-70b1-a0e3-225f9a43319e; trace=019b859d-5cc9-78f2-bc0f-24f5c615cd99,id=019b859d-5cc9-78f2-bc0f-24f5c615cd99; trace=019b859d-5cce-79f1-81a7-34f808f6ae46,id=019b859d-5cce-79f1-81a7-34f808f6ae46; trace=019b859d-5cd1-7ae0-bb4c-19fbfd242103,id=019b859d-5cd1-7ae0-bb4c-19fbfd242103; trace=019b859d-5cd7-7510-b350-ced2b5b45026,id=019b859d-5cd7-7510-b350-ced2b5b45026; trace=019b859d-5ce0-7870-8d6b-eaf4629ff32d,id=019b859d-5ce0-7870-8d6b-eaf4629ff32d; trace=019b859d-5ce6-7f71-a2f3-6510fcc3ff4a,id=019b859d-5ce6-7f71-a2f3-6510fcc3ff4a
Failed to multipart ingest runs: Connection error caused failure to POST https://api.smith.langchain.com/runs/multipart in LangSmith API. Please confirm your internet connection. ConnectionError(MaxRetryError(&#x27;HTTPSConnectionPool(host=\&#x27;api.smith.langchain.com\&#x27;, port=443): Max retries exceeded with url: /runs/multipart (Caused by NameResolutionError(&quot;HTTPSConnection(host=\&#x27;api.smith.langchain.com\&#x27;, port=443): Failed to resolve \&#x27;api.smith.langchain.com\&#x27; ([Errno -3] Temporary failure in name resolution)&quot;))&#x27;))
Content-Length: 93983
API Key: fooootrace=019b859d-5f37-7e43-9230-d43fc2aad345,id=019b859d-5f37-7e43-9230-d43fc2aad345; trace=019b859d-5f39-71e1-a40e-861abc9559fc,id=019b859d-5f39-71e1-a40e-861abc9559fc; trace=019b859d-5f3b-76d0-88ec-f93ade294c89,id=019b859d-5f3b-76d0-88ec-f93ade294c89; trace=019b859d-5f3d-7e23-b58d-ff45dec3e8f5,id=019b859d-5f3d-7e23-b58d-ff45dec3e8f5; trace=019b859d-5f3f-76c1-8131-dcfc7ffea96c,id=019b859d-5f3f-76c1-8131-dcfc7ffea96c; trace=019b859d-5f41-78b3-bdb4-548ddb8c1229,id=019b859d-5f41-78b3-bdb4-548ddb8c1229; trace=019b859d-5f43-7700-b3a4-173f59adddce,id=019b859d-5f43-7700-b3a4-173f59adddce; trace=019b859d-5f45-7bc3-8372-e939881fc8ab,id=019b859d-5f45-7bc3-8372-e939881fc8ab; trace=019b859d-5f46-7711-a6ba-e87469f2cb08,id=019b859d-5f46-7711-a6ba-e87469f2cb08; trace=019b859d-5f48-7121-91d4-433bdd87a244,id=019b859d-5f48-7121-91d4-433bdd87a244; trace=019b859d-5f4a-75b3-b76b-97976181b9b2,id=019b859d-5f4a-75b3-b76b-97976181b9b2; trace=019b859d-5f4c-75f2-95ef-61982c7ba6c0,id=019b859d-5f4c-75f2-95ef-61982c7ba6c0; trace=019b859d-5f4d-7a31-8e20-b086b4391257,id=019b859d-5f4d-7a31-8e20-b086b4391257; trace=019b859d-5f4f-7f63-9f6b-5a95f3d45eea,id=019b859d-5f4f-7f63-9f6b-5a95f3d45eea; trace=019b859d-5f50-73a1-bf46-09228f88ecd3,id=019b859d-5f50-73a1-bf46-09228f88ecd3; trace=019b859d-5f51-7310-926a-5411a65e8ee5,id=019b859d-5f51-7310-926a-5411a65e8ee5; trace=019b859d-5f5e-7032-a697-cdceeb04b3d4,id=019b859d-5f5e-7032-a697-cdceeb04b3d4; trace=019b859d-5f60-73a0-90e3-ea23482a338f,id=019b859d-5f60-73a0-90e3-ea23482a338f; trace=019b859d-5f62-70f1-b823-f65ed4de5880,id=019b859d-5f62-70f1-b823-f65ed4de5880; trace=019b859d-5f63-73d1-9ad5-0dacb965ba83,id=019b859d-5f63-73d1-9ad5-0dacb965ba83; trace=019b859d-5f66-78b1-bf45-ef8c14cb528f,id=019b859d-5f66-78b1-bf45-ef8c14cb528f; trace=019b859d-5f6b-7811-88cd-215b14d84936,id=019b859d-5f6b-7811-88cd-215b14d84936; trace=019b859d-5f7b-7ec1-8bae-688c8f04004d,id=019b859d-5f7b-7ec1-8bae-688c8f04004d; trace=019b859d-5f7c-7360-9826-cd51297686d8,id=019b859d-5f7c-7360-9826-cd51297686d8; trace=019b859d-5f7d-77b3-a7b1-bda92a4b22da,id=019b859d-5f7d-77b3-a7b1-bda92a4b22da; trace=019b859d-5f7e-73a0-9729-25ea201ea52c,id=019b859d-5f7e-73a0-9729-25ea201ea52c; trace=019b859d-5f7f-7f21-bd2a-8e8d828f49d2,id=019b859d-5f7f-7f21-bd2a-8e8d828f49d2; trace=019b859d-5f80-7023-9221-b7342d93d53d,id=019b859d-5f80-7023-9221-b7342d93d53d; trace=019b859d-5f81-73c1-80c9-2556632c4cbc,id=019b859d-5f81-73c1-80c9-2556632c4cbc; trace=019b859d-5f82-7a41-8841-c889bb131949,id=019b859d-5f82-7a41-8841-c889bb131949; trace=019b859d-5f83-7d51-a21d-19e222f6ab7c,id=019b859d-5f83-7d51-a21d-19e222f6ab7c; trace=019b859d-5f84-7ee2-8d35-483a8ef5fedc,id=019b859d-5f84-7ee2-8d35-483a8ef5fedc; trace=019b859d-5f85-7b30-ba38-cc71ba348f20,id=019b859d-5f85-7b30-ba38-cc71ba348f20; trace=019b859d-5f86-70b0-b55c-461b11042322,id=019b859d-5f86-70b0-b55c-461b11042322; trace=019b859d-5f87-79e3-bb7e-c3eae105e646,id=019b859d-5f87-79e3-bb7e-c3eae105e646; trace=019b859d-5f88-7281-bab2-bf30b8181d10,id=019b859d-5f88-7281-bab2-bf30b8181d10; trace=019b859d-5f89-7b12-b1c8-332ed075614b,id=019b859d-5f89-7b12-b1c8-332ed075614b; trace=019b859d-5f8a-7b63-8363-e7d4dfa2d137,id=019b859d-5f8a-7b63-8363-e7d4dfa2d137; trace=019b859d-5f8b-7f60-8786-00b6bfcce15c,id=019b859d-5f8b-7f60-8786-00b6bfcce15c; trace=019b859d-5f8c-7b30-accb-391edcc30433,id=019b859d-5f8c-7b30-accb-391edcc30433; trace=019b859d-5f8d-70c1-976d-094249ee279b,id=019b859d-5f8d-70c1-976d-094249ee279b; trace=019b859d-5f8e-7460-9c5f-c9662cdd83a5,id=019b859d-5f8e-7460-9c5f-c9662cdd83a5; trace=019b859d-6026-7ef1-8cce-6d205369eb52,id=019b859d-6026-7ef1-8cce-6d205369eb52; trace=019b859d-6028-7981-b5e0-e62fa1f5aba9,id=019b859d-6028-7981-b5e0-e62fa1f5aba9; trace=019b859d-602b-7511-936e-018b17f66fee,id=019b859d-602b-7511-936e-018b17f66fee; trace=019b859d-602d-71b1-a7ad-5629c26be7e7,id=019b859d-602d-71b1-a7ad-5629c26be7e7; trace=019b859d-60a0-7653-a44a-8221221b5fcd,id=019b859d-60a0-7653-a44a-8221221b5fcd; trace=019b859d-60a2-78c0-8b90-0ade1ae8cfcd,id=019b859d-60a2-78c0-8b90-0ade1ae8cfcd; trace=019b859d-60a4-7e83-82bd-e98f557ccdfd,id=019b859d-60a4-7e83-82bd-e98f557ccdfd; trace=019b859d-60a6-7fa1-a3c8-5d90ea875441,id=019b859d-60a6-7fa1-a3c8-5d90ea875441
Failed to multipart ingest runs: Connection error caused failure to POST https://api.smith.langchain.com/runs/multipart in LangSmith API. Please confirm your internet connection. ConnectionError(MaxRetryError(&#x27;HTTPSConnectionPool(host=\&#x27;api.smith.langchain.com\&#x27;, port=443): Max retries exceeded with url: /runs/multipart (Caused by NameResolutionError(&quot;HTTPSConnection(host=\&#x27;api.smith.langchain.com\&#x27;, port=443): Failed to resolve \&#x27;api.smith.langchain.com\&#x27; ([Errno -3] Temporary failure in name resolution)&quot;))&#x27;))
Content-Length: 2602
API Key: fooootrace=019b859d-60a9-7ed1-9092-213462cc5ed4,id=019b859d-60a9-7ed1-9092-213462cc5ed4</pre>

---
### Notes

`langchain-*` build issues fixed in #476504
