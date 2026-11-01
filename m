From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pytest-recording: 0.13.4 -> 0.14.0
Date: Sun, 01 Nov 2026 00:01:39 +0000
Message-ID: <581474.c6550890363@nixpkgs.nixlore.dev>
In-Reply-To: <581474@nixpkgs.nixlore.dev>
References: <581474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581474#issuecomment-6550890363
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 581474`
Commit: `2492f5efc6aa15a914e44da13bdf65261acf2711`

---
### `x86_64-linux`

  ❌ 5 packages failed to build:

- gimme-aws-creds
- python313Packages.planetary-computer
- python313Packages.mmcv
- python314Packages.planetary-computer
- python314Packages.mmcv

  ✅ 182 packages built:

- buku
- apm-cli
- llm
- azure-cli-extensions.rdbms-connect
- home-assistant-custom-components.llm_intents
- mycli
- mopidy-scrobbler (mopidyPackages.mopidy-scrobbler)
- mlflow-server
- lollypop
- beets
- prowler
- python313Packages.async-tiff
- pithos
- python313Packages.databricks-sdk
- python313Packages.geoarrow-rust-io
- python313Packages.langchain
- python313Packages.langchain-anthropic
- python313Packages.langchain-aws
- python313Packages.async-geotiff
- python313Packages.langchain-azure-dynamic-sessions
- python313Packages.langchain-community
- python313Packages.langchain-deepseek
- python313Packages.langchain-classic
- python313Packages.langchain-google-genai
- python313Packages.langchain-groq
- python313Packages.langchain-mistralai
- python313Packages.langchain-mongodb
- python313Packages.langchain-ollama
- python313Packages.langchain-openai
- python313Packages.beets
- python313Packages.langchain-perplexity
- python313Packages.langchain-tests
- python313Packages.langchain-xai
- python313Packages.langgraph-checkpoint-mongodb
- python313Packages.langgraph-store-mongodb
- python313Packages.llm
- python313Packages.llm-anthropic
- python313Packages.llm-cmd
- python313Packages.beetcamp
- python313Packages.llm-command-r
- python313Packages.llm-docs
- python313Packages.llm-echo
- python313Packages.llm-fragments-github
- python313Packages.llm-fragments-pypi
- python313Packages.llm-fragments-reader
- python313Packages.llm-deepseek
- python313Packages.llm-fragments-symbex
- python313Packages.llm-gemini
- python313Packages.llm-git
- python313Packages.llm-gguf
- python313Packages.llm-github-copilot
- python313Packages.llm-grok
- python313Packages.llm-hacker-news
- python313Packages.llm-groq
- python313Packages.llm-jq
- python313Packages.llm-llama-server
- python313Packages.langchain-sail
- python313Packages.llm-lmstudio
- python313Packages.llm-openai-plugin
- python313Packages.llm-openrouter
- python313Packages.llm-ollama
- python313Packages.llm-perplexity
- python313Packages.llm-mistral
- python313Packages.llm-templates-fabric
- python313Packages.llm-templates-github
- python313Packages.llm-tools-datasette
- python313Packages.llm-pdf-to-images
- python313Packages.llm-tools-quickjs
- python313Packages.llm-tools-simpleeval
- python313Packages.llm-tools-sqlite
- python313Packages.llm-venice
- python313Packages.llm-video-frames
- python313Packages.mlflow-skinny
- python313Packages.mlflow-tracing
- python313Packages.mlflow
- python313Packages.langchain-fireworks
- python313Packages.nemo-relay
- python313Packages.llm-sentence-transformers
- python313Packages.obstore
- python313Packages.odc-stac
- python313Packages.mmengine
- python313Packages.okta
- python313Packages.pylast
- python313Packages.pystac
- python313Packages.pystac-client
- python313Packages.pytest-recording
- python313Packages.replicate
- python313Packages.rio-stac
- python313Packages.sagemaker-mlflow
- python313Packages.sphinx-llm
- python313Packages.wikipedia-api
- python313Packages.rio-tiler
- python314Packages.async-tiff
- python314Packages.beetcamp
- python314Packages.beets
- python313Packages.daft
- python314Packages.async-geotiff
- python314Packages.databricks-sdk
- python314Packages.langchain
- python314Packages.langchain-anthropic
- python314Packages.langchain-aws
- python314Packages.langchain-azure-dynamic-sessions
- python314Packages.langchain-classic
- python314Packages.langchain-community
- python314Packages.langchain-deepseek
- python313Packages.nutpie
- python314Packages.langchain-google-genai
- python314Packages.langchain-groq
- python314Packages.langchain-mistralai
- python314Packages.langchain-mongodb
- python314Packages.langchain-ollama
- python314Packages.langchain-openai
- python314Packages.earth2studio
- python314Packages.langchain-perplexity
- python314Packages.langchain-tests
- python314Packages.langchain-xai
- python314Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-store-mongodb
- python314Packages.llm
- python314Packages.llm-anthropic
- python314Packages.llm-cmd
- python314Packages.llm-command-r
- python314Packages.llm-deepseek
- python314Packages.llm-docs
- python314Packages.llm-echo
- python314Packages.llm-fragments-github
- python314Packages.llm-fragments-pypi
- python314Packages.llm-fragments-reader
- python313Packages.earth2studio
- python314Packages.llm-fragments-symbex
- python314Packages.llm-gguf
- python314Packages.llm-gemini
- python314Packages.langchain-sail
- python314Packages.llm-github-copilot
- python314Packages.llm-grok
- python314Packages.llm-git
- python314Packages.llm-hacker-news
- python314Packages.llm-jq
- python314Packages.llm-groq
- python314Packages.llm-llama-server
- python314Packages.llm-lmstudio
- python314Packages.llm-openai-plugin
- python314Packages.llm-ollama
- python314Packages.llm-openrouter
- python314Packages.llm-perplexity
- python314Packages.llm-pdf-to-images
- python314Packages.llm-templates-fabric
- python314Packages.llm-templates-github
- python314Packages.llm-tools-datasette
- python314Packages.llm-tools-quickjs
- python314Packages.llm-tools-simpleeval
- python314Packages.llm-mistral
- python314Packages.llm-tools-sqlite
- python314Packages.llm-venice
- python314Packages.llm-video-frames
- python314Packages.mlflow-skinny
- python314Packages.mlflow-tracing
- python314Packages.langchain-fireworks
- python314Packages.daft
- python314Packages.nemo-relay
- python314Packages.obstore
- python314Packages.odc-stac
- python314Packages.okta
- python314Packages.pylast
- python314Packages.pystac
- python314Packages.pystac-client
- python314Packages.pytest-recording
- python314Packages.rio-stac
- python314Packages.rio-tiler
- python314Packages.geoarrow-rust-io
- python314Packages.sphinx-llm
- python314Packages.wikipedia-api
- python314Packages.llm-sentence-transformers
- python314Packages.mmengine
- python314Packages.sagemaker-mlflow
- spotdl
- redlist
- yewtube
- tauon
- python314Packages.mlflow
- supergee
- tests.home-assistant-components.lastfm

---

Error logs: `x86_64-linux`

gimme-aws-creds
<pre>configfile: pyproject.toml
collected 50 items / 1 error / 1 deselected / 49 selected

==================================== ERRORS ====================================
_____________________ ERROR collecting tests/test_main.py ______________________
ImportError while importing test module &#x27;/build/source/tests/test_main.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/test_main.py:6: in &lt;module&gt;
    from gimme_aws_creds.main import GimmeAWSCreds
gimme_aws_creds/main.py:27: in &lt;module&gt;
    from okta.api_client import APIClient
E   ImportError: cannot import name &#x27;APIClient&#x27; from &#x27;okta.api_client&#x27; (/nix/store/lp0x7lxwdg087gb70dnyp27n3hxr624y-python3.14-okta-3.4.4/lib/python3.14/site-packages/okta/api_client.py)
=========================== short test summary info ============================
ERROR tests/test_main.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
======================== 1 deselected, 1 error in 1.09s ========================</pre>

python313Packages.planetary-computer
<pre>shrinking RPATHs of ELF executables and libraries in /nix/store/c9nmfvmi34nrp23fv665sn2vzwjx5i74-python3.13-planetary-computer-1.0.0.post0
checking for references to /build/ in /nix/store/c9nmfvmi34nrp23fv665sn2vzwjx5i74-python3.13-planetary-computer-1.0.0.post0...
patching script interpreter paths in /nix/store/c9nmfvmi34nrp23fv665sn2vzwjx5i74-python3.13-planetary-computer-1.0.0.post0
stripping (with command strip and flags -S -p) in /nix/store/c9nmfvmi34nrp23fv665sn2vzwjx5i74-python3.13-planetary-computer-1.0.0.post0/lib /nix/store/c9nmfvmi34nrp23fv665sn2vzwjx5i74-python3.13-planetary-computer-1.0.0.post0/bin
Rewriting #!/nix/store/4168xqs4l5jbfc7xyi9zrhdhszx0pnlb-python3-3.13.16/bin/python3.13 to #!/nix/store/4168xqs4l5jbfc7xyi9zrhdhszx0pnlb-python3-3.13.16
wrapping `/nix/store/c9nmfvmi34nrp23fv665sn2vzwjx5i74-python3.13-planetary-computer-1.0.0.post0/bin/planetarycomputer&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: planetary_computer
Running phase: pythonMetadataCheckPhase
Executing pythonMetadataCheckPhase
The &#x27;planetary-computer&#x27; derivation has version &#x27;1.0.0.post0&#x27; but .dist-info/METADATA specifies version &#x27;1.0.0&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>

python313Packages.mmcv
<pre>        with_cuda=with_cuda,
        ^^^^^^^^^^^^^^^^^^^^
        with_sycl=with_sycl)
        ^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/lkq1apmx00ym9svs34n5v358l7zyc55c-python3.13-torch-2.14.1/lib/python3.13/site-packages/torch/utils/cpp_extension.py&quot;, line 2487, in _write_ninja_file_and_compile_objects
    _run_ninja_build(
    ~~~~~~~~~~~~~~~~^
        build_directory,
        ^^^^^^^^^^^^^^^^
    ...&lt;2 lines&gt;...
        # that failed to build but there isn&#x27;t a good way to get it here.
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
        error_prefix=&#x27;Error compiling objects for extension&#x27;)
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/lkq1apmx00ym9svs34n5v358l7zyc55c-python3.13-torch-2.14.1/lib/python3.13/site-packages/torch/utils/cpp_extension.py&quot;, line 2923, in _run_ninja_build
    raise RuntimeError(message) from e
RuntimeError: Error compiling objects for extension

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python314Packages.planetary-computer
<pre>shrinking RPATHs of ELF executables and libraries in /nix/store/glrbxpizms8k9cvbvpbmags46yxyhd24-python3.14-planetary-computer-1.0.0.post0
checking for references to /build/ in /nix/store/glrbxpizms8k9cvbvpbmags46yxyhd24-python3.14-planetary-computer-1.0.0.post0...
patching script interpreter paths in /nix/store/glrbxpizms8k9cvbvpbmags46yxyhd24-python3.14-planetary-computer-1.0.0.post0
stripping (with command strip and flags -S -p) in /nix/store/glrbxpizms8k9cvbvpbmags46yxyhd24-python3.14-planetary-computer-1.0.0.post0/lib /nix/store/glrbxpizms8k9cvbvpbmags46yxyhd24-python3.14-planetary-computer-1.0.0.post0/bin
Rewriting #!/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3.14 to #!/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8
wrapping `/nix/store/glrbxpizms8k9cvbvpbmags46yxyhd24-python3.14-planetary-computer-1.0.0.post0/bin/planetarycomputer&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: planetary_computer
Running phase: pythonMetadataCheckPhase
Executing pythonMetadataCheckPhase
The &#x27;planetary-computer&#x27; derivation has version &#x27;1.0.0.post0&#x27; but .dist-info/METADATA specifies version &#x27;1.0.0&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>

python314Packages.mmcv
<pre>        with_cuda=with_cuda,
        ^^^^^^^^^^^^^^^^^^^^
        with_sycl=with_sycl)
        ^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/106g4zr7d9kh3pzp1q3a5y28wdpj7q4b-python3.14-torch-2.14.1/lib/python3.14/site-packages/torch/utils/cpp_extension.py&quot;, line 2487, in _write_ninja_file_and_compile_objects
    _run_ninja_build(
    ~~~~~~~~~~~~~~~~^
        build_directory,
        ^^^^^^^^^^^^^^^^
    ...&lt;2 lines&gt;...
        # that failed to build but there isn&#x27;t a good way to get it here.
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
        error_prefix=&#x27;Error compiling objects for extension&#x27;)
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/106g4zr7d9kh3pzp1q3a5y28wdpj7q4b-python3.14-torch-2.14.1/lib/python3.14/site-packages/torch/utils/cpp_extension.py&quot;, line 2923, in _run_ninja_build
    raise RuntimeError(message) from e
RuntimeError: Error compiling objects for extension

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
