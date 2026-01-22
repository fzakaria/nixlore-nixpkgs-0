From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: 0.14.13 -> 0.14.14
Date: Thu, 22 Jan 2026 23:58:48 +0000
Message-ID: <482829.c3787442881@nixpkgs.nixlore.dev>
In-Reply-To: <482829@nixpkgs.nixlore.dev>
References: <482829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482829#issuecomment-3787442881
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 482829`
Commit: `d968dd7b9cddc6597a20c357516171fc750cf35c`

---
### `x86_64-linux`

  :fast_forward: 6 packages marked as broken and skipped:

- python313Packages.spyder
- python313Packages.spyder.dist
- python314Packages.spyder
- python314Packages.spyder.dist
- spyder
- spyder.dist

  :white_check_mark: 1 test built:

- nixosTests.simple

  :white_check_mark: 166 packages built:

- atopile (python313Packages.atopile)
- atopile.dist (python313Packages.atopile.dist)
- babeldoc
- babeldoc.dist
- crewai (python313Packages.crewai)
- crewai.dist (python313Packages.crewai.dist)
- datamodel-code-generator (python313Packages.datamodel-code-generator)
- datamodel-code-generator.dist (python313Packages.datamodel-code-generator.dist)
- dmarc-metrics-exporter
- dmarc-metrics-exporter.dist
- freecad
- litellm
- litellm.dist
- luarocks-packages-updater
- luarocks-packages-updater.dist
- maigret
- maigret.dist
- marimo (python313Packages.marimo)
- marimo.dist (python313Packages.marimo.dist)
- masklint
- mcp-nixos
- mcp-nixos.dist
- mcp-proxy
- mcp-proxy.dist
- mistral-vibe
- mistral-vibe.dist
- nbqa
- nbqa.dist
- nixpkgs-openjdk-updater
- nixpkgs-openjdk-updater.dist
- open-webui
- open-webui.dist
- openapi-python-client
- openapi-python-client.dist
- oterm
- oterm.dist
- powerview
- powerview.dist
- pyhanko-cli
- pyhanko-cli.dist
- python313Packages.compliance-trestle
- python313Packages.compliance-trestle.dist
- python313Packages.django-mcp-server
- python313Packages.django-mcp-server.dist
- python313Packages.entsoe-apy
- python313Packages.entsoe-apy.dist
- python313Packages.fastapi-mcp
- python313Packages.fastapi-mcp.dist
- python313Packages.fastmcp
- python313Packages.fastmcp.dist
- python313Packages.gradio
- python313Packages.gradio.dist
- python313Packages.ifcopenshell
- python313Packages.kserve
- python313Packages.kserve.dist
- python313Packages.mcp
- python313Packages.mcp.dist
- python313Packages.mcpadapt
- python313Packages.mcpadapt.dist
- python313Packages.mypy-boto3-builder
- python313Packages.mypy-boto3-builder.dist
- python313Packages.nixpkgs-plugin-update
- python313Packages.nixpkgs-plugin-update.dist
- python313Packages.openai-agents
- python313Packages.openai-agents.dist
- python313Packages.pyhanko
- python313Packages.pyhanko.dist
- python313Packages.pytest-examples
- python313Packages.pytest-examples.dist
- python313Packages.pytest-ruff
- python313Packages.pytest-ruff.dist
- python313Packages.python-lsp-ruff
- python313Packages.python-lsp-ruff.dist
- python313Packages.reflex
- python313Packages.reflex-chakra
- python313Packages.reflex-chakra.dist
- python313Packages.reflex.dist
- python313Packages.ruff
- python313Packages.ruff.dist
- semgrep (python313Packages.semgrep)
- semgrep.dist (python313Packages.semgrep.dist)
- python313Packages.smolagents
- python313Packages.smolagents.dist
- python313Packages.torchrl
- python313Packages.torchrl.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python313Packages.vllm
- python313Packages.vllm.dist
- whispers (python313Packages.whispers)
- whispers.dist (python313Packages.whispers.dist)
- python313Packages.xhtml2pdf
- python313Packages.xhtml2pdf.dist
- python313Packages.xsdata
- python313Packages.xsdata-pydantic
- python313Packages.xsdata-pydantic.dist
- python313Packages.xsdata.dist
- python314Packages.atopile
- python314Packages.atopile.dist
- python314Packages.compliance-trestle
- python314Packages.compliance-trestle.dist
- python314Packages.datamodel-code-generator
- python314Packages.datamodel-code-generator.dist
- python314Packages.django-mcp-server
- python314Packages.django-mcp-server.dist
- python314Packages.fastapi-mcp
- python314Packages.fastapi-mcp.dist
- python314Packages.gradio
- python314Packages.gradio.dist
- python314Packages.marimo
- python314Packages.marimo.dist
- python314Packages.mcp
- python314Packages.mcp.dist
- python314Packages.mcpadapt
- python314Packages.mcpadapt.dist
- python314Packages.mypy-boto3-builder
- python314Packages.mypy-boto3-builder.dist
- python314Packages.nixpkgs-plugin-update
- python314Packages.nixpkgs-plugin-update.dist
- python314Packages.openai-agents
- python314Packages.openai-agents.dist
- python314Packages.pytest-examples
- python314Packages.pytest-examples.dist
- python314Packages.pytest-ruff
- python314Packages.pytest-ruff.dist
- python314Packages.python-lsp-ruff
- python314Packages.python-lsp-ruff.dist
- python314Packages.reflex
- python314Packages.reflex-chakra
- python314Packages.reflex-chakra.dist
- python314Packages.reflex.dist
- python314Packages.ruff
- python314Packages.ruff.dist
- python314Packages.semgrep
- python314Packages.semgrep.dist
- python314Packages.smolagents
- python314Packages.smolagents.dist
- python314Packages.txtai
- python314Packages.txtai.dist
- python314Packages.whispers
- python314Packages.whispers.dist
- rembg
- rembg.dist
- route-detect
- route-detect.dist
- ruff
- sasview
- sasview.dist
- swaggerhole
- swaggerhole.dist
- tests.devShellTools.nixos
- tests.home-assistant-component-tests.mcp
- tests.home-assistant-component-tests.mcp_server
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references
- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim
- vimPluginsUpdater
- vllm
- vllm.dist
- vscode-extensions.charliermarsh.ruff
- vunnel
- vunnel.dist
