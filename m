From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: 0.15.4 -> 0.15.5
Date: Fri, 06 Mar 2026 20:29:22 +0000
Message-ID: <497012.c4013972384@nixpkgs.nixlore.dev>
In-Reply-To: <497012@nixpkgs.nixlore.dev>
References: <497012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497012#issuecomment-4013972384
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 497012`
Commit: `426750caaa1725b2cb6ddcae9b515dfaf4bd99d1`

---
### `x86_64-linux`

  :x: 42 packages failed to build:

- atopile (python313Packages.atopile)
- atopile.dist (python313Packages.atopile.dist)
- datamodel-code-generator (python313Packages.datamodel-code-generator)
- datamodel-code-generator.dist (python313Packages.datamodel-code-generator.dist)
- ome_zarr (python313Packages.ome-zarr)
- ome_zarr.dist (python313Packages.ome-zarr.dist)
- openapi-python-client
- openapi-python-client.dist
- python313Packages.compliance-trestle
- python313Packages.compliance-trestle.dist
- python313Packages.gradio
- python313Packages.gradio.dist
- python313Packages.reflex
- python313Packages.reflex-chakra
- python313Packages.reflex-chakra.dist
- python313Packages.reflex.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- spyder (python313Packages.spyder)
- spyder.dist (python313Packages.spyder.dist)
- python313Packages.txtai
- python313Packages.txtai.dist
- python314Packages.atopile
- python314Packages.atopile.dist
- python314Packages.compliance-trestle
- python314Packages.compliance-trestle.dist
- python314Packages.datamodel-code-generator
- python314Packages.datamodel-code-generator.dist
- python314Packages.gradio
- python314Packages.gradio.dist
- python314Packages.reflex
- python314Packages.reflex-chakra
- python314Packages.reflex-chakra.dist
- python314Packages.reflex.dist
- python314Packages.smolagents
- python314Packages.smolagents.dist
- python314Packages.spyder
- python314Packages.spyder.dist
- python314Packages.txtai
- python314Packages.txtai.dist
- rembg
- rembg.dist

  :white_check_mark: 1 test built:

- nixosTests.simple

  :white_check_mark: 157 packages built:

- babeldoc
- babeldoc.dist
- crewai (python313Packages.crewai)
- crewai.dist (python313Packages.crewai.dist)
- dmarc-metrics-exporter
- dmarc-metrics-exporter.dist
- freecad
- ha-mcp
- ha-mcp.dist
- litellm
- litellm.dist
- luarocks-packages-updater
- luarocks-packages-updater.dist
- maigret
- maigret.dist
- marimo (python313Packages.marimo)
- marimo.dist (python313Packages.marimo.dist)
- markitdown-mcp
- markitdown-mcp.dist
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
- oterm
- oterm.dist
- pentestgpt
- pentestgpt.dist
- powerview
- powerview.dist
- py3dtiles (python313Packages.py3dtiles)
- py3dtiles.dist (python313Packages.py3dtiles.dist)
- pyhanko-cli
- pyhanko-cli.dist
- python313Packages.claude-agent-sdk
- python313Packages.claude-agent-sdk.dist
- python313Packages.django-mcp-server
- python313Packages.django-mcp-server.dist
- python313Packages.entsoe-apy
- python313Packages.entsoe-apy.dist
- python313Packages.fastapi-mcp
- python313Packages.fastapi-mcp.dist
- python313Packages.fastmcp
- python313Packages.fastmcp.dist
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
- python313Packages.ome-zarr-models
- python313Packages.ome-zarr-models.dist
- python313Packages.openai-agents
- python313Packages.openai-agents.dist
- python313Packages.pydantic-zarr
- python313Packages.pydantic-zarr.dist
- python313Packages.pyhanko
- python313Packages.pyhanko.dist
- python313Packages.pytest-examples
- python313Packages.pytest-examples.dist
- python313Packages.pytest-ruff
- python313Packages.pytest-ruff.dist
- python313Packages.python-lsp-ruff
- python313Packages.python-lsp-ruff.dist
- python313Packages.ruff
- python313Packages.ruff.dist
- semgrep (python313Packages.semgrep)
- semgrep.dist (python313Packages.semgrep.dist)
- python313Packages.torchrl
- python313Packages.torchrl.dist
- vllm (python313Packages.vllm)
- vllm.dist (python313Packages.vllm.dist)
- whispers (python313Packages.whispers)
- whispers.dist (python313Packages.whispers.dist)
- python313Packages.xhtml2pdf
- python313Packages.xhtml2pdf.dist
- python313Packages.xsdata
- python313Packages.xsdata-pydantic
- python313Packages.xsdata-pydantic.dist
- python313Packages.xsdata.dist
- python314Packages.claude-agent-sdk
- python314Packages.claude-agent-sdk.dist
- python314Packages.django-mcp-server
- python314Packages.django-mcp-server.dist
- python314Packages.fastapi-mcp
- python314Packages.fastapi-mcp.dist
- python314Packages.ifcopenshell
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
- python314Packages.ome-zarr-models
- python314Packages.ome-zarr-models.dist
- python314Packages.openai-agents
- python314Packages.openai-agents.dist
- python314Packages.py3dtiles
- python314Packages.py3dtiles.dist
- python314Packages.pydantic-zarr
- python314Packages.pydantic-zarr.dist
- python314Packages.pyhanko
- python314Packages.pyhanko.dist
- python314Packages.pytest-examples
- python314Packages.pytest-examples.dist
- python314Packages.pytest-ruff
- python314Packages.pytest-ruff.dist
- python314Packages.python-lsp-ruff
- python314Packages.python-lsp-ruff.dist
- python314Packages.ruff
- python314Packages.ruff.dist
- python314Packages.semgrep
- python314Packages.semgrep.dist
- python314Packages.whispers
- python314Packages.whispers.dist
- python314Packages.xhtml2pdf
- python314Packages.xhtml2pdf.dist
- python314Packages.xsdata
- python314Packages.xsdata.dist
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
- vscode-extensions.charliermarsh.ruff
- vunnel
- vunnel.dist

---

Error logs: `x86_64-linux`

datamodel-code-generator
<pre>Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: datamodel_code_generator
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest -k not\ \(test_openapi_parser_parse_remote_ref\)
ImportError while loading conftest &#x27;/build/source/tests/conftest.py&#x27;.
tests/conftest.py:15: in &lt;module&gt;
    import time_machine
E   ModuleNotFoundError: No module named &#x27;time_machine&#x27;</pre>

ome_zarr
<pre>FAILED tests/test_writer.py::TestLabelWriter::test_write_multiscale_labels[3D-scale-from_array-V04] - TypeError: Group.create_array() got an unexpected keyword argument &#x27;zarr_fo...
FAILED tests/test_writer.py::TestLabelWriter::test_write_multiscale_labels[3D-scale-from_array-V05] - TypeError: Group.create_array() got an unexpected keyword argument &#x27;zarr_fo...
FAILED tests/test_writer.py::TestLabelWriter::test_write_multiscale_labels[3D-noop-from_array-V01] - TypeError: Group.create_array() got an unexpected keyword argument &#x27;zarr_fo...
FAILED tests/test_writer.py::TestLabelWriter::test_write_multiscale_labels[3D-noop-from_array-V02] - TypeError: Group.create_array() got an unexpected keyword argument &#x27;zarr_fo...
FAILED tests/test_writer.py::TestLabelWriter::test_write_multiscale_labels[3D-noop-from_array-V03] - TypeError: Group.create_array() got an unexpected keyword argument &#x27;zarr_fo...
FAILED tests/test_writer.py::TestLabelWriter::test_write_multiscale_labels[3D-noop-from_array-V04] - TypeError: Group.create_array() got an unexpected keyword argument &#x27;zarr_fo...
FAILED tests/test_writer.py::TestLabelWriter::test_write_multiscale_labels[3D-noop-from_array-V05] - TypeError: Group.create_array() got an unexpected keyword argument &#x27;zarr_fo...
FAILED tests/test_writer.py::TestLabelWriter::test_write_multiscale_labels[2D-scale-from_array-V01] - TypeError: Group.create_array() got an unexpected keyword argument &#x27;zarr_fo...
FAILED tests/test_writer.py::TestLabelWriter::test_write_multiscale_labels[2D-scale-from_array-V02] - TypeError: Group.create_array() got an unexpected keyword argument &#x27;zarr_fo...
FAILED tests/test_writer.py::TestLabelWriter::test_write_multiscale_labels[2D-scale-from_array-V03] - TypeError: Group.create_array() got an unexpected keyword argument &#x27;zarr_fo...
FAILED tests/test_writer.py::TestLabelWriter::test_write_multiscale_labels[2D-scale-from_array-V04] - TypeError: Group.create_array() got an unexpected keyword argument &#x27;zarr_fo...
FAILED tests/test_writer.py::TestLabelWriter::test_write_multiscale_labels[2D-scale-from_array-V05] - TypeError: Group.create_array() got an unexpected keyword argument &#x27;zarr_fo...
FAILED tests/test_writer.py::TestLabelWriter::test_write_multiscale_labels[2D-noop-from_array-V01] - TypeError: Group.create_array() got an unexpected keyword argument &#x27;zarr_fo...
FAILED tests/test_writer.py::TestLabelWriter::test_write_multiscale_labels[2D-noop-from_array-V02] - TypeError: Group.create_array() got an unexpected keyword argument &#x27;zarr_fo...
FAILED tests/test_writer.py::TestLabelWriter::test_write_multiscale_labels[2D-noop-from_array-V03] - TypeError: Group.create_array() got an unexpected keyword argument &#x27;zarr_fo...
FAILED tests/test_writer.py::TestLabelWriter::test_write_multiscale_labels[2D-noop-from_array-V04] - TypeError: Group.create_array() got an unexpected keyword argument &#x27;zarr_fo...
FAILED tests/test_writer.py::TestLabelWriter::test_write_multiscale_labels[2D-noop-from_array-V05] - TypeError: Group.create_array() got an unexpected keyword argument &#x27;zarr_fo...
FAILED tests/test_writer.py::TestLabelWriter::test_two_label_images[from_array-V04] - TypeError: Group.create_array() got an unexpected keyword argument &#x27;zarr_fo...
FAILED tests/test_writer.py::TestLabelWriter::test_two_label_images[from_array-V05] - TypeError: Group.create_array() got an unexpected keyword argument &#x27;zarr_fo...
=== 147 failed, 333 passed, 3 skipped, 29 deselected, 34 warnings in 36.58s ====</pre>

openapi-python-client
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built openapi_python_client-0.28.2-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/openapi_python_client-0.28.2...OK
Repacking wheel as ./openapi_python_client-0.28.2-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for openapi_python_client-0.28.2-py3-none-any.whl
  - typer&lt;0.24,&gt;0.16 not satisfied by version 0.24.0</pre>

python313Packages.gradio
<pre>js/multimodaltextbox -&gt; dist
js/core -&gt; dist
js/navbar -&gt; dist
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built gradio-6.5.1-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/gradio-6.5.1...OK
Repacking wheel as ./gradio-6.5.1-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
buildPhase completed in 3 minutes 15 seconds
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for gradio-6.5.1-py3-none-any.whl
  - tomlkit&lt;0.14.0,&gt;=0.12.0 not satisfied by version 0.14.0</pre>

python314Packages.gradio
<pre>js/multimodaltextbox -&gt; dist
js/core -&gt; dist
js/navbar -&gt; dist
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built gradio-6.5.1-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/gradio-6.5.1...OK
Repacking wheel as ./gradio-6.5.1-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
buildPhase completed in 3 minutes 16 seconds
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for gradio-6.5.1-py3-none-any.whl
  - tomlkit&lt;0.14.0,&gt;=0.12.0 not satisfied by version 0.14.0</pre>
