From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.{langgraph,langchain,anthropic}*: update
Date: Fri, 27 Mar 2026 19:31:04 +0000
Message-ID: <504182.c4144789092@nixpkgs.nixlore.dev>
In-Reply-To: <504182@nixpkgs.nixlore.dev>
References: <504182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504182#issuecomment-4144789092
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 504182`
Commit: `6d81c002f2fee18efbb2cf625b776aaacb7d08f8`

---
### `aarch64-darwin`

  :x: 12 packages failed to build:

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

  :white_check_mark: 225 packages built:

- gpt-cli
- gpt-cli.dist
- ha-mcp
- ha-mcp.dist
- langgraph-cli (python313Packages.langgraph-cli)
- langgraph-cli.dist (python313Packages.langgraph-cli.dist)
- mcp-nixos
- mcp-nixos.dist
- mlflow-server
- mlflow-server.dist
- oterm
- oterm.dist
- pentestgpt
- pentestgpt.dist
- python313Packages.anthropic
- python313Packages.anthropic.dist
- python313Packages.chatlas
- python313Packages.chatlas.dist
- python313Packages.chromadb
- python313Packages.chromadb.dist
- python313Packages.databricks-sdk
- python313Packages.databricks-sdk.dist
- python313Packages.fastmcp
- python313Packages.fastmcp.dist
- python313Packages.great-tables
- python313Packages.great-tables.dist
- python313Packages.instructor
- python313Packages.instructor.dist
- python313Packages.jupysql
- python313Packages.jupysql-plugin
- python313Packages.jupysql-plugin.dist
- python313Packages.jupysql.dist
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
- python313Packages.langchain-community
- python313Packages.langchain-community.dist
- python313Packages.langchain-core
- python313Packages.langchain-core.dist
- python313Packages.langchain-deepseek
- python313Packages.langchain-deepseek.dist
- python313Packages.langchain-experimental
- python313Packages.langchain-experimental.dist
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
- python313Packages.langchain-mongodb
- python313Packages.langchain-mongodb.dist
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
- python313Packages.langgraph-checkpoint-mongodb
- python313Packages.langgraph-checkpoint-mongodb.dist
- python313Packages.langgraph-checkpoint-postgres
- python313Packages.langgraph-checkpoint-postgres.dist
- python313Packages.langgraph-checkpoint-sqlite
- python313Packages.langgraph-checkpoint-sqlite.dist
- python313Packages.langgraph-checkpoint.dist
- python313Packages.langgraph-prebuilt
- python313Packages.langgraph-prebuilt.dist
- python313Packages.langgraph-runtime-inmem
- python313Packages.langgraph-runtime-inmem.dist
- python313Packages.langgraph-sdk
- python313Packages.langgraph-sdk.dist
- python313Packages.langgraph-store-mongodb
- python313Packages.langgraph-store-mongodb.dist
- python313Packages.langgraph.dist
- python313Packages.langsmith
- python313Packages.langsmith.dist
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-vector-stores-chroma.dist
- python313Packages.llm-anthropic
- python313Packages.llm-anthropic.dist
- python313Packages.mlflow
- python313Packages.mlflow.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.outlines
- python313Packages.outlines.dist
- python313Packages.ploomber-core
- python313Packages.ploomber-core.dist
- python313Packages.posthog
- python313Packages.posthog.dist
- python313Packages.sagemaker-mlflow
- python313Packages.sagemaker-mlflow.dist
- python313Packages.shiny
- python313Packages.shiny.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist
- python314Packages.anthropic
- python314Packages.anthropic.dist
- python314Packages.chatlas
- python314Packages.chatlas.dist
- python314Packages.chromadb
- python314Packages.chromadb.dist
- python314Packages.databricks-sdk
- python314Packages.databricks-sdk.dist
- python314Packages.great-tables
- python314Packages.great-tables.dist
- python314Packages.instructor
- python314Packages.instructor.dist
- python314Packages.jupysql
- python314Packages.jupysql-plugin
- python314Packages.jupysql-plugin.dist
- python314Packages.jupysql.dist
- python314Packages.langchain
- python314Packages.langchain-anthropic
- python314Packages.langchain-anthropic.dist
- python314Packages.langchain-aws
- python314Packages.langchain-aws.dist
- python314Packages.langchain-azure-dynamic-sessions
- python314Packages.langchain-azure-dynamic-sessions.dist
- python314Packages.langchain-chroma
- python314Packages.langchain-chroma.dist
- python314Packages.langchain-classic
- python314Packages.langchain-classic.dist
- python314Packages.langchain-community
- python314Packages.langchain-community.dist
- python314Packages.langchain-core
- python314Packages.langchain-core.dist
- python314Packages.langchain-deepseek
- python314Packages.langchain-deepseek.dist
- python314Packages.langchain-experimental
- python314Packages.langchain-experimental.dist
- python314Packages.langchain-fireworks
- python314Packages.langchain-fireworks.dist
- python314Packages.langchain-google-genai
- python314Packages.langchain-google-genai.dist
- python314Packages.langchain-groq
- python314Packages.langchain-groq.dist
- python314Packages.langchain-huggingface
- python314Packages.langchain-huggingface.dist
- python314Packages.langchain-mistralai
- python314Packages.langchain-mistralai.dist
- python314Packages.langchain-mongodb
- python314Packages.langchain-mongodb.dist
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
- python314Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-checkpoint-mongodb.dist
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
- python314Packages.langgraph-sdk
- python314Packages.langgraph-sdk.dist
- python314Packages.langgraph-store-mongodb
- python314Packages.langgraph-store-mongodb.dist
- python314Packages.langgraph.dist
- python314Packages.langsmith
- python314Packages.langsmith.dist
- python314Packages.llm-anthropic
- python314Packages.llm-anthropic.dist
- python314Packages.mlflow
- python314Packages.mlflow.dist
- python314Packages.mmcv
- python314Packages.mmcv.dist
- python314Packages.mmengine
- python314Packages.mmengine.dist
- python314Packages.ploomber-core
- python314Packages.ploomber-core.dist
- python314Packages.posthog
- python314Packages.posthog.dist
- python314Packages.sagemaker-mlflow
- python314Packages.sagemaker-mlflow.dist
- python314Packages.shiny
- python314Packages.shiny.dist
- seagoat
- seagoat.dist
- shell-gpt
- shell-gpt.dist
- tftui
- tftui.dist
- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim

---

Error logs: `aarch64-darwin`

aider-chat
<pre>        model = Model(&quot;gpt-3.5-turbo-16k&quot;)
        self.assertEqual(model.info[&quot;max_input_tokens&quot;], 16385)

        model = Model(&quot;gpt-3.5-turbo-1106&quot;)
        self.assertEqual(model.info[&quot;max_input_tokens&quot;], 16385)

        model = Model(&quot;gpt-4&quot;)
        self.assertEqual(model.info[&quot;max_input_tokens&quot;], 8 * 1024)

        model = Model(&quot;gpt-4-32k&quot;)
&gt;       self.assertEqual(model.info[&quot;max_input_tokens&quot;], 32 * 1024)
                         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       KeyError: &#x27;max_input_tokens&#x27;

tests/basic/test_models.py:47: KeyError
=========================== short test summary info ============================
FAILED tests/basic/test_commands.py::TestCommands::test_cmd_read_only_with_image_file - AssertionError: 0 != 1
FAILED tests/basic/test_commands.py::TestCommands::test_cmd_tokens_output - AssertionError: False is not true
FAILED tests/basic/test_models.py::TestModels::test_max_context_tokens - KeyError: &#x27;max_input_tokens&#x27;
===== 3 failed, 456 passed, 1 skipped, 15 deselected in 117.18s (0:01:57) ======</pre>

aider-chat-full
<pre>        model = Model(&quot;gpt-3.5-turbo-16k&quot;)
        self.assertEqual(model.info[&quot;max_input_tokens&quot;], 16385)

        model = Model(&quot;gpt-3.5-turbo-1106&quot;)
        self.assertEqual(model.info[&quot;max_input_tokens&quot;], 16385)

        model = Model(&quot;gpt-4&quot;)
        self.assertEqual(model.info[&quot;max_input_tokens&quot;], 8 * 1024)

        model = Model(&quot;gpt-4-32k&quot;)
&gt;       self.assertEqual(model.info[&quot;max_input_tokens&quot;], 32 * 1024)
                         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       KeyError: &#x27;max_input_tokens&#x27;

tests/basic/test_models.py:47: KeyError
=========================== short test summary info ============================
FAILED tests/basic/test_commands.py::TestCommands::test_cmd_read_only_with_image_file - AssertionError: 0 != 1
FAILED tests/basic/test_commands.py::TestCommands::test_cmd_tokens_output - AssertionError: False is not true
FAILED tests/basic/test_models.py::TestModels::test_max_context_tokens - KeyError: &#x27;max_input_tokens&#x27;
=========== 3 failed, 456 passed, 1 skipped, 15 deselected in 55.96s ===========</pre>

aider-chat-with-bedrock
<pre>        model = Model(&quot;gpt-3.5-turbo-16k&quot;)
        self.assertEqual(model.info[&quot;max_input_tokens&quot;], 16385)

        model = Model(&quot;gpt-3.5-turbo-1106&quot;)
        self.assertEqual(model.info[&quot;max_input_tokens&quot;], 16385)

        model = Model(&quot;gpt-4&quot;)
        self.assertEqual(model.info[&quot;max_input_tokens&quot;], 8 * 1024)

        model = Model(&quot;gpt-4-32k&quot;)
&gt;       self.assertEqual(model.info[&quot;max_input_tokens&quot;], 32 * 1024)
                         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       KeyError: &#x27;max_input_tokens&#x27;

tests/basic/test_models.py:47: KeyError
=========================== short test summary info ============================
FAILED tests/basic/test_commands.py::TestCommands::test_cmd_read_only_with_image_file - AssertionError: 0 != 1
FAILED tests/basic/test_commands.py::TestCommands::test_cmd_tokens_output - AssertionError: False is not true
FAILED tests/basic/test_models.py::TestModels::test_max_context_tokens - KeyError: &#x27;max_input_tokens&#x27;
=========== 3 failed, 456 passed, 1 skipped, 15 deselected in 52.47s ===========</pre>

aider-chat-with-browser
<pre>        model = Model(&quot;gpt-3.5-turbo-16k&quot;)
        self.assertEqual(model.info[&quot;max_input_tokens&quot;], 16385)

        model = Model(&quot;gpt-3.5-turbo-1106&quot;)
        self.assertEqual(model.info[&quot;max_input_tokens&quot;], 16385)

        model = Model(&quot;gpt-4&quot;)
        self.assertEqual(model.info[&quot;max_input_tokens&quot;], 8 * 1024)

        model = Model(&quot;gpt-4-32k&quot;)
&gt;       self.assertEqual(model.info[&quot;max_input_tokens&quot;], 32 * 1024)
                         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       KeyError: &#x27;max_input_tokens&#x27;

tests/basic/test_models.py:47: KeyError
=========================== short test summary info ============================
FAILED tests/basic/test_commands.py::TestCommands::test_cmd_read_only_with_image_file - AssertionError: 0 != 1
FAILED tests/basic/test_commands.py::TestCommands::test_cmd_tokens_output - AssertionError: False is not true
FAILED tests/basic/test_models.py::TestModels::test_max_context_tokens - KeyError: &#x27;max_input_tokens&#x27;
===== 3 failed, 456 passed, 1 skipped, 15 deselected in 115.30s (0:01:55) ======</pre>

aider-chat-with-help
<pre>        model = Model(&quot;gpt-3.5-turbo-16k&quot;)
        self.assertEqual(model.info[&quot;max_input_tokens&quot;], 16385)

        model = Model(&quot;gpt-3.5-turbo-1106&quot;)
        self.assertEqual(model.info[&quot;max_input_tokens&quot;], 16385)

        model = Model(&quot;gpt-4&quot;)
        self.assertEqual(model.info[&quot;max_input_tokens&quot;], 8 * 1024)

        model = Model(&quot;gpt-4-32k&quot;)
&gt;       self.assertEqual(model.info[&quot;max_input_tokens&quot;], 32 * 1024)
                         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       KeyError: &#x27;max_input_tokens&#x27;

tests/basic/test_models.py:47: KeyError
=========================== short test summary info ============================
FAILED tests/basic/test_commands.py::TestCommands::test_cmd_read_only_with_image_file - AssertionError: 0 != 1
FAILED tests/basic/test_commands.py::TestCommands::test_cmd_tokens_output - AssertionError: False is not true
FAILED tests/basic/test_models.py::TestModels::test_max_context_tokens - KeyError: &#x27;max_input_tokens&#x27;
===== 3 failed, 456 passed, 1 skipped, 15 deselected in 124.72s (0:02:04) ======</pre>

aider-chat-with-playwright
<pre>        model = Model(&quot;gpt-3.5-turbo-16k&quot;)
        self.assertEqual(model.info[&quot;max_input_tokens&quot;], 16385)

        model = Model(&quot;gpt-3.5-turbo-1106&quot;)
        self.assertEqual(model.info[&quot;max_input_tokens&quot;], 16385)

        model = Model(&quot;gpt-4&quot;)
        self.assertEqual(model.info[&quot;max_input_tokens&quot;], 8 * 1024)

        model = Model(&quot;gpt-4-32k&quot;)
&gt;       self.assertEqual(model.info[&quot;max_input_tokens&quot;], 32 * 1024)
                         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       KeyError: &#x27;max_input_tokens&#x27;

tests/basic/test_models.py:47: KeyError
=========================== short test summary info ============================
FAILED tests/basic/test_commands.py::TestCommands::test_cmd_read_only_with_image_file - AssertionError: 0 != 1
FAILED tests/basic/test_commands.py::TestCommands::test_cmd_tokens_output - AssertionError: False is not true
FAILED tests/basic/test_models.py::TestModels::test_max_context_tokens - KeyError: &#x27;max_input_tokens&#x27;
===== 3 failed, 456 passed, 1 skipped, 15 deselected in 123.88s (0:02:03) ======</pre>
