From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.testcontainers: 4.13.1 -> 4.13.2
Date: Wed, 08 Oct 2025 09:19:42 +0000
Message-ID: <449683.c3380615635@nixpkgs.nixlore.dev>
In-Reply-To: <449683@nixpkgs.nixlore.dev>
References: <449683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449683#issuecomment-3380615635
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 449683`
Commit: `886843fb849ae2507b25be1589d161754d684ffe`

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- docling-serve (python313Packages.docling-serve)
- docling-serve.dist (python313Packages.docling-serve.dist)
- python312Packages.docling-mcp
- python312Packages.docling-mcp.dist
- python312Packages.docling-serve
- python312Packages.docling-serve.dist
- python313Packages.docling-mcp
- python313Packages.docling-mcp.dist

  :white_check_mark: 168 packages built:

- atopile (python313Packages.atopile)
- atopile.dist (python313Packages.atopile.dist)
- gpt-cli
- gpt-cli.dist
- home-assistant-component-tests.home_connect
- home-assistant-component-tests.mcp
- home-assistant-component-tests.mcp_server
- langgraph-cli (python313Packages.langgraph-cli)
- langgraph-cli.dist (python313Packages.langgraph-cli.dist)
- litellm
- litellm.dist
- litestar (python313Packages.litestar)
- litestar.dist (python313Packages.litestar.dist)
- mcp-nixos
- mcp-nixos.dist
- mcp-proxy
- mcp-proxy.dist
- open-webui
- open-webui.dist
- oterm
- oterm.dist
- powerview
- powerview.dist
- python312Packages.aio-pika
- python312Packages.aio-pika.dist
- python312Packages.aiohomeconnect
- python312Packages.aiohomeconnect.dist
- python312Packages.apache-beam
- python312Packages.apache-beam.dist
- python312Packages.cohere
- python312Packages.cohere.dist
- python312Packages.django-mcp-server
- python312Packages.django-mcp-server.dist
- python312Packages.dm-sonnet
- python312Packages.dm-sonnet.dist
- python312Packages.fastapi-mcp
- python312Packages.fastapi-mcp.dist
- python312Packages.fastmcp
- python312Packages.fastmcp.dist
- python312Packages.fireworks-ai
- python312Packages.fireworks-ai.dist
- python312Packages.gradio
- python312Packages.gradio.dist
- python312Packages.httpx-sse
- python312Packages.httpx-sse.dist
- python312Packages.langchain-community
- python312Packages.langchain-community.dist
- python312Packages.langchain-experimental
- python312Packages.langchain-experimental.dist
- python312Packages.langchain-fireworks
- python312Packages.langchain-fireworks.dist
- python312Packages.langchain-mistralai
- python312Packages.langchain-mistralai.dist
- python312Packages.langgraph
- python312Packages.langgraph-cli
- python312Packages.langgraph-cli.dist
- python312Packages.langgraph-runtime-inmem
- python312Packages.langgraph-runtime-inmem.dist
- python312Packages.langgraph-sdk
- python312Packages.langgraph-sdk.dist
- python312Packages.langgraph.dist
- python312Packages.lida
- python312Packages.lida.dist
- python312Packages.litestar
- python312Packages.litestar.dist
- python312Packages.llm-command-r
- python312Packages.llm-command-r.dist
- python312Packages.llm-grok
- python312Packages.llm-grok.dist
- python312Packages.llm-mistral
- python312Packages.llm-mistral.dist
- python312Packages.llmx
- python312Packages.llmx.dist
- python312Packages.mcp
- python312Packages.mcp.dist
- python312Packages.mcpadapt
- python312Packages.mcpadapt.dist
- python312Packages.mlcroissant
- python312Packages.mlcroissant.dist
- python312Packages.openai-agents
- python312Packages.openai-agents.dist
- python312Packages.smolagents
- python312Packages.smolagents.dist
- python312Packages.sse-starlette
- python312Packages.sse-starlette.dist
- python312Packages.tensorflow-datasets
- python312Packages.tensorflow-datasets.dist
- python312Packages.testcontainers
- python312Packages.testcontainers.dist
- python312Packages.trino-python-client
- python312Packages.trino-python-client.dist
- python312Packages.txtai
- python312Packages.txtai.dist
- python312Packages.weaviate-client
- python312Packages.weaviate-client.dist
- python313Packages.aio-pika
- python313Packages.aio-pika.dist
- python313Packages.aiohomeconnect
- python313Packages.aiohomeconnect.dist
- python313Packages.apache-beam
- python313Packages.apache-beam.dist
- python313Packages.cohere
- python313Packages.cohere.dist
- python313Packages.django-mcp-server
- python313Packages.django-mcp-server.dist
- python313Packages.dm-sonnet
- python313Packages.dm-sonnet.dist
- python313Packages.fastapi-mcp
- python313Packages.fastapi-mcp.dist
- python313Packages.fastmcp
- python313Packages.fastmcp.dist
- python313Packages.fireworks-ai
- python313Packages.fireworks-ai.dist
- python313Packages.gradio
- python313Packages.gradio.dist
- python313Packages.httpx-sse
- python313Packages.httpx-sse.dist
- python313Packages.langchain-community
- python313Packages.langchain-community.dist
- python313Packages.langchain-experimental
- python313Packages.langchain-experimental.dist
- python313Packages.langchain-fireworks
- python313Packages.langchain-fireworks.dist
- python313Packages.langchain-mistralai
- python313Packages.langchain-mistralai.dist
- python313Packages.langgraph
- python313Packages.langgraph-runtime-inmem
- python313Packages.langgraph-runtime-inmem.dist
- python313Packages.langgraph-sdk
- python313Packages.langgraph-sdk.dist
- python313Packages.langgraph.dist
- python313Packages.lida
- python313Packages.lida.dist
- python313Packages.llm-command-r
- python313Packages.llm-command-r.dist
- python313Packages.llm-grok
- python313Packages.llm-grok.dist
- python313Packages.llm-mistral
- python313Packages.llm-mistral.dist
- python313Packages.llmx
- python313Packages.llmx.dist
- python313Packages.mcp
- python313Packages.mcp.dist
- python313Packages.mcpadapt
- python313Packages.mcpadapt.dist
- python313Packages.mlcroissant
- python313Packages.mlcroissant.dist
- python313Packages.openai-agents
- python313Packages.openai-agents.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- python313Packages.sse-starlette
- python313Packages.sse-starlette.dist
- python313Packages.tensorflow-datasets
- python313Packages.tensorflow-datasets.dist
- python313Packages.testcontainers
- python313Packages.testcontainers.dist
- python313Packages.trino-python-client
- python313Packages.trino-python-client.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python313Packages.weaviate-client
- python313Packages.weaviate-client.dist
- rembg
- rembg.dist
- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim
