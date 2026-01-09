From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: 0.14.10 -> 0.14.11
Date: Fri, 09 Jan 2026 10:47:26 +0000
Message-ID: <478235.c3728388273@nixpkgs.nixlore.dev>
In-Reply-To: <478235@nixpkgs.nixlore.dev>
References: <478235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478235#issuecomment-3728388273
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 478235`
Commit: `6f801cf400374ebc1e0fdfad6b3b636c47621881`

---
### `x86_64-linux`

  :fast_forward: 6 packages marked as broken and skipped:

- python313Packages.spyder
- python313Packages.spyder.dist
- python314Packages.spyder
- python314Packages.spyder.dist
- spyder
- spyder.dist

  :x: 29 packages failed to build:

- mcp-nixos
- mcp-nixos.dist
- oterm
- oterm.dist
- python313Packages.fastmcp
- python313Packages.fastmcp.dist
- python314Packages.compliance-trestle
- python314Packages.compliance-trestle.dist
- python314Packages.entsoe-apy
- python314Packages.entsoe-apy.dist
- python314Packages.fastmcp
- python314Packages.fastmcp.dist
- python314Packages.gradio
- python314Packages.gradio.dist
- python314Packages.ifcopenshell
- python314Packages.pyhanko
- python314Packages.pyhanko.dist
- python314Packages.smolagents
- python314Packages.smolagents.dist
- python314Packages.txtai
- python314Packages.txtai.dist
- python314Packages.xhtml2pdf
- python314Packages.xhtml2pdf.dist
- python314Packages.xsdata
- python314Packages.xsdata-pydantic
- python314Packages.xsdata-pydantic.dist
- python314Packages.xsdata.dist
- vunnel
- vunnel.dist

  :white_check_mark: 1 test built:

- nixosTests.simple

  :white_check_mark: 150 packages built:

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
- home-assistant-component-tests.mcp
- home-assistant-component-tests.mcp_server
- litellm
- litellm.dist
- luarocks-packages-updater
- luarocks-packages-updater.dist
- maigret
- maigret.dist
- marimo (python313Packages.marimo)
- marimo.dist (python313Packages.marimo.dist)
- masklint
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
- python314Packages.datamodel-code-generator
- python314Packages.datamodel-code-generator.dist
- python314Packages.django-mcp-server
- python314Packages.django-mcp-server.dist
- python314Packages.fastapi-mcp
- python314Packages.fastapi-mcp.dist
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

---
### `aarch64-linux`

  :fast_forward: 6 packages marked as broken and skipped:

- python313Packages.spyder
- python313Packages.spyder.dist
- python314Packages.spyder
- python314Packages.spyder.dist
- spyder
- spyder.dist

  :x: 29 packages failed to build:

- mcp-nixos
- mcp-nixos.dist
- oterm
- oterm.dist
- python313Packages.fastmcp
- python313Packages.fastmcp.dist
- python314Packages.compliance-trestle
- python314Packages.compliance-trestle.dist
- python314Packages.entsoe-apy
- python314Packages.entsoe-apy.dist
- python314Packages.fastmcp
- python314Packages.fastmcp.dist
- python314Packages.gradio
- python314Packages.gradio.dist
- python314Packages.ifcopenshell
- python314Packages.pyhanko
- python314Packages.pyhanko.dist
- python314Packages.smolagents
- python314Packages.smolagents.dist
- python314Packages.txtai
- python314Packages.txtai.dist
- python314Packages.xhtml2pdf
- python314Packages.xhtml2pdf.dist
- python314Packages.xsdata
- python314Packages.xsdata-pydantic
- python314Packages.xsdata-pydantic.dist
- python314Packages.xsdata.dist
- vunnel
- vunnel.dist

  :white_check_mark: 1 test built:

- nixosTests.simple

  :white_check_mark: 137 packages built:

- atopile (python313Packages.atopile)
- atopile.dist (python313Packages.atopile.dist)
- crewai (python313Packages.crewai)
- crewai.dist (python313Packages.crewai.dist)
- datamodel-code-generator (python313Packages.datamodel-code-generator)
- datamodel-code-generator.dist (python313Packages.datamodel-code-generator.dist)
- dmarc-metrics-exporter
- dmarc-metrics-exporter.dist
- freecad
- home-assistant-component-tests.mcp
- home-assistant-component-tests.mcp_server
- litellm
- litellm.dist
- luarocks-packages-updater
- luarocks-packages-updater.dist
- maigret
- maigret.dist
- marimo (python313Packages.marimo)
- marimo.dist (python313Packages.marimo.dist)
- masklint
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
- python313Packages.gradio
- python313Packages.gradio.dist
- python313Packages.ifcopenshell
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
- python313Packages.txtai
- python313Packages.txtai.dist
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
- python314Packages.datamodel-code-generator
- python314Packages.datamodel-code-generator.dist
- python314Packages.django-mcp-server
- python314Packages.django-mcp-server.dist
- python314Packages.fastapi-mcp
- python314Packages.fastapi-mcp.dist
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
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references
- vimPluginsUpdater
- vscode-extensions.charliermarsh.ruff

---
### `aarch64-darwin`

  :x: 34 packages failed to build:

- mcp-nixos
- mcp-nixos.dist
- oterm
- oterm.dist
- pyhanko-cli
- pyhanko-cli.dist
- python313Packages.fastmcp
- python313Packages.fastmcp.dist
- python313Packages.pyhanko
- python313Packages.pyhanko.dist
- python313Packages.xhtml2pdf
- python313Packages.xhtml2pdf.dist
- python314Packages.compliance-trestle
- python314Packages.compliance-trestle.dist
- python314Packages.entsoe-apy
- python314Packages.entsoe-apy.dist
- python314Packages.fastmcp
- python314Packages.fastmcp.dist
- python314Packages.gradio
- python314Packages.gradio.dist
- python314Packages.pyhanko
- python314Packages.pyhanko.dist
- python314Packages.smolagents
- python314Packages.smolagents.dist
- python314Packages.xhtml2pdf
- python314Packages.xhtml2pdf.dist
- python314Packages.xsdata
- python314Packages.xsdata-pydantic
- python314Packages.xsdata-pydantic.dist
- python314Packages.xsdata.dist
- rembg
- rembg.dist
- vunnel
- vunnel.dist

  :white_check_mark: 1 test built:

- nixosTests.simple

  :white_check_mark: 113 packages built:

- datamodel-code-generator (python313Packages.datamodel-code-generator)
- datamodel-code-generator.dist (python313Packages.datamodel-code-generator.dist)
- dmarc-metrics-exporter
- dmarc-metrics-exporter.dist
- litellm
- litellm.dist
- luarocks-packages-updater
- luarocks-packages-updater.dist
- marimo (python313Packages.marimo)
- marimo.dist (python313Packages.marimo.dist)
- masklint
- mcp-proxy
- mcp-proxy.dist
- mistral-vibe
- mistral-vibe.dist
- nbqa
- nbqa.dist
- nixpkgs-openjdk-updater
- nixpkgs-openjdk-updater.dist
- openapi-python-client
- openapi-python-client.dist
- powerview
- powerview.dist
- python313Packages.compliance-trestle
- python313Packages.compliance-trestle.dist
- python313Packages.django-mcp-server
- python313Packages.django-mcp-server.dist
- python313Packages.entsoe-apy
- python313Packages.entsoe-apy.dist
- python313Packages.fastapi-mcp
- python313Packages.fastapi-mcp.dist
- python313Packages.gradio
- python313Packages.gradio.dist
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
- python313Packages.wgpu-py
- python313Packages.wgpu-py.dist
- whispers (python313Packages.whispers)
- whispers.dist (python313Packages.whispers.dist)
- python313Packages.xsdata
- python313Packages.xsdata-pydantic
- python313Packages.xsdata-pydantic.dist
- python313Packages.xsdata.dist
- python314Packages.datamodel-code-generator
- python314Packages.datamodel-code-generator.dist
- python314Packages.django-mcp-server
- python314Packages.django-mcp-server.dist
- python314Packages.fastapi-mcp
- python314Packages.fastapi-mcp.dist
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
- python314Packages.wgpu-py
- python314Packages.wgpu-py.dist
- python314Packages.whispers
- python314Packages.whispers.dist
- route-detect
- route-detect.dist
- ruff
- swaggerhole
- swaggerhole.dist
- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim
- vimPluginsUpdater
- vscode-extensions.charliermarsh.ruff

---

Error logs: `x86_64-linux`

python313Packages.fastmcp
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Setting UV_DYNAMIC_VERSIONING_BYPASS to 2.12.5
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built fastmcp-2.12.5-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for fastmcp-2.12.5-py3-none-any.whl
  - mcp&lt;1.17.0,&gt;=1.12.4 not satisfied by version 1.25.0</pre>

python314Packages.compliance-trestle
<pre>    # control_d1 - \[\] this is control d1

tests/trestle/core/commands/author/catalog_test.py:682
  /build/source/tests/trestle/core/commands/author/catalog_test.py:682: SyntaxWarning: &quot;\[&quot; is an invalid escape sequence. Such sequences will not work in the future. Did you mean &quot;\\[&quot;? A raw string is also an option.
    - \[a\] Part A

tests/trestle/core/commands/author/catalog_test.py:716
  /build/source/tests/trestle/core/commands/author/catalog_test.py:716: SyntaxWarning: &quot;\[&quot; is an invalid escape sequence. Such sequences will not work in the future. Did you mean &quot;\\[&quot;? A raw string is also an option.
    - \[m\] Part M

tests/trestle/core/commands/author/prof_test.py:870
  /build/source/tests/trestle/core/commands/author/prof_test.py:870: SyntaxWarning: &quot;\[&quot; is an invalid escape sequence. Such sequences will not work in the future. Did you mean &quot;\\[&quot;? A raw string is also an option.
    bad_text = &#x27;  - \[3.\] Count kangaroos.&#x27;

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/trestle/core/models/interfaces_test.py - pydantic.v1.errors.ConfigError: unable to infer type for attribute &quot;poam&quot;
ERROR tests/trestle/tasks/ocp4_cis_profile_to_oscal_catalog_test.py - pydantic.v1.errors.ConfigError: unable to infer type for attribute &quot;name&quot;
!!!!!!!!!!!!!!!!!!! Interrupted: 2 errors during collection !!!!!!!!!!!!!!!!!!!!
=========== 1 skipped, 7 deselected, 26 warnings, 2 errors in 1.23s ============</pre>

---

Error logs: `aarch64-linux`

python313Packages.fastmcp
<pre>source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/uv.lock&quot;
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Setting UV_DYNAMIC_VERSIONING_BYPASS to 2.12.5
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built fastmcp-2.12.5-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for fastmcp-2.12.5-py3-none-any.whl
  - mcp&lt;1.17.0,&gt;=1.12.4 not satisfied by version 1.25.0</pre>

python314Packages.compliance-trestle
<pre>    # control_d1 - \[\] this is control d1

tests/trestle/core/commands/author/catalog_test.py:682
  /build/source/tests/trestle/core/commands/author/catalog_test.py:682: SyntaxWarning: &quot;\[&quot; is an invalid escape sequence. Such sequences will not work in the future. Did you mean &quot;\\[&quot;? A raw string is also an option.
    - \[a\] Part A

tests/trestle/core/commands/author/catalog_test.py:716
  /build/source/tests/trestle/core/commands/author/catalog_test.py:716: SyntaxWarning: &quot;\[&quot; is an invalid escape sequence. Such sequences will not work in the future. Did you mean &quot;\\[&quot;? A raw string is also an option.
    - \[m\] Part M

tests/trestle/core/commands/author/prof_test.py:870
  /build/source/tests/trestle/core/commands/author/prof_test.py:870: SyntaxWarning: &quot;\[&quot; is an invalid escape sequence. Such sequences will not work in the future. Did you mean &quot;\\[&quot;? A raw string is also an option.
    bad_text = &#x27;  - \[3.\] Count kangaroos.&#x27;

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/trestle/core/models/interfaces_test.py - pydantic.v1.errors.ConfigError: unable to infer type for attribute &quot;poam&quot;
ERROR tests/trestle/tasks/ocp4_cis_profile_to_oscal_catalog_test.py - pydantic.v1.errors.ConfigError: unable to infer type for attribute &quot;name&quot;
!!!!!!!!!!!!!!!!!!! Interrupted: 2 errors during collection !!!!!!!!!!!!!!!!!!!!
=========== 1 skipped, 7 deselected, 26 warnings, 2 errors in 3.56s ============</pre>

---

Error logs: `aarch64-darwin`

python313Packages.fastmcp
<pre>source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/uv.lock&quot;
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Setting UV_DYNAMIC_VERSIONING_BYPASS to 2.12.5
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built fastmcp-2.12.5-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for fastmcp-2.12.5-py3-none-any.whl
  - mcp&lt;1.17.0,&gt;=1.12.4 not satisfied by version 1.25.0</pre>

python313Packages.pyhanko
<pre>copying src/pyhanko/sign/validation/pdf_embedded.py -&gt; build/lib/pyhanko/sign/validation
copying src/pyhanko/sign/validation/generic_cms.py -&gt; build/lib/pyhanko/sign/validation
copying src/pyhanko/sign/validation/ades.py -&gt; build/lib/pyhanko/sign/validation
copying src/pyhanko/sign/validation/ltv.py -&gt; build/lib/pyhanko/sign/validation
copying src/pyhanko/sign/validation/__init__.py -&gt; build/lib/pyhanko/sign/validation
copying src/pyhanko/sign/validation/utils.py -&gt; build/lib/pyhanko/sign/validation
copying src/pyhanko/sign/validation/policy_decl.py -&gt; build/lib/pyhanko/sign/validation
copying src/pyhanko/sign/validation/settings.py -&gt; build/lib/pyhanko/sign/validation
copying src/pyhanko/sign/validation/errors.py -&gt; build/lib/pyhanko/sign/validation
copying src/pyhanko/sign/validation/dss.py -&gt; build/lib/pyhanko/sign/validation
copying src/pyhanko/sign/validation/status.py -&gt; build/lib/pyhanko/sign/validation
creating build/lib/pyhanko/sign/diff_analysis/rules
copying src/pyhanko/sign/diff_analysis/rules/file_structure_rules.py -&gt; build/lib/pyhanko/sign/diff_analysis/rules
copying src/pyhanko/sign/diff_analysis/rules/form_field_rules.py -&gt; build/lib/pyhanko/sign/diff_analysis/rules
copying src/pyhanko/sign/diff_analysis/rules/__init__.py -&gt; build/lib/pyhanko/sign/diff_analysis/rules
copying src/pyhanko/sign/diff_analysis/rules/metadata_rules.py -&gt; build/lib/pyhanko/sign/diff_analysis/rules
creating build/lib/pyhanko/sign/validation/report
copying src/pyhanko/sign/validation/report/tools.py -&gt; build/lib/pyhanko/sign/validation/report
copying src/pyhanko/sign/validation/report/__init__.py -&gt; build/lib/pyhanko/sign/validation/report
cre</pre>

python314Packages.compliance-trestle
<pre>    # control_d1 - \[\] this is control d1

tests/trestle/core/commands/author/catalog_test.py:682
  /nix/var/nix/builds/nix-81863-1133625531/source/tests/trestle/core/commands/author/catalog_test.py:682: SyntaxWarning: &quot;\[&quot; is an invalid escape sequence. Such sequences will not work in the future. Did you mean &quot;\\[&quot;? A raw string is also an option.
    - \[a\] Part A

tests/trestle/core/commands/author/catalog_test.py:716
  /nix/var/nix/builds/nix-81863-1133625531/source/tests/trestle/core/commands/author/catalog_test.py:716: SyntaxWarning: &quot;\[&quot; is an invalid escape sequence. Such sequences will not work in the future. Did you mean &quot;\\[&quot;? A raw string is also an option.
    - \[m\] Part M

tests/trestle/core/commands/author/prof_test.py:870
  /nix/var/nix/builds/nix-81863-1133625531/source/tests/trestle/core/commands/author/prof_test.py:870: SyntaxWarning: &quot;\[&quot; is an invalid escape sequence. Such sequences will not work in the future. Did you mean &quot;\\[&quot;? A raw string is also an option.
    bad_text = &#x27;  - \[3.\] Count kangaroos.&#x27;

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/trestle/core/models/interfaces_test.py - pydantic.v1.errors.ConfigError: unable to infer type for attribute &quot;poam&quot;
ERROR tests/trestle/tasks/ocp4_cis_profile_to_oscal_catalog_test.py - pydantic.v1.errors.ConfigError: unable to infer type for attribute &quot;name&quot;
!!!!!!!!!!!!!!!!!!! Interrupted: 2 errors during collection !!!!!!!!!!!!!!!!!!!!
=========== 1 skipped, 7 deselected, 26 warnings, 2 errors in 1.15s ============</pre>

rembg
<pre>  File &quot;{{storeDir}}/lib/python3.13/site-packages/pymatting/__init__.py&quot;, line 2, in &lt;module&gt;
    from pymatting.util import *
  File &quot;{{storeDir}}/lib/python3.13/site-packages/pymatting/util/__init__.py&quot;, line 2, in &lt;module&gt;
    from pymatting.util.kdtree import KDTree, knn
  File &quot;{{storeDir}}/lib/python3.13/site-packages/pymatting/util/kdtree.py&quot;, line 7, in &lt;module&gt;
    @njit(&quot;i8(i8[:], i8[:], i8[:], i8[:], i8[:], f4[:, :, :], f4[:], f4[:, :], i8[:], i8)&quot;, cache=True, nogil=True)
     ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;{{storeDir}}/lib/python3.13/site-packages/numba/core/decorators.py&quot;, line 227, in wrapper
    disp.enable_caching()
    ~~~~~~~~~~~~~~~~~~~^^
  File &quot;{{storeDir}}/lib/python3.13/site-packages/numba/core/dispatcher.py&quot;, line 811, in enable_caching
    self._cache = FunctionCache(self.py_func)
                  ~~~~~~~~~~~~~^^^^^^^^^^^^^^
  File &quot;{{storeDir}}/lib/python3.13/site-packages/numba/core/caching.py&quot;, line 687, in __init__
    self._impl = self._impl_class(py_func)
                 ~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;{{storeDir}}/lib/python3.13/site-packages/numba/core/caching.py&quot;, line 423, in __init__
    raise RuntimeError(&quot;cannot cache function %r: no locator available &quot;
                       &quot;for file %r&quot; % (qualname, source_path))
RuntimeError: cannot cache function &#x27;_make_tree&#x27;: no locator available for file &#x27;{{storeDir}}/lib/python3.13/site-packages/pymatting/util/kdtree.py&#x27;</pre>
