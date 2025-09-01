From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.httplib2: 0.22.0 -> 0.31.0
Date: Mon, 01 Sep 2025 19:00:18 +0000
Message-ID: <438950.c3243107848@nixpkgs.nixlore.dev>
In-Reply-To: <438950@nixpkgs.nixlore.dev>
References: <438950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438950#issuecomment-3243107848
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 438950`
Commit: `d93614642a075a5bd62a65d393a5af676e86f98f`

---
### `aarch64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- openshot-qt
- openshot-qt.dist

  :x: 72 packages failed to build:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- authentik
- charmcraft
- charmcraft.dist
- frigate
- mlflow-server
- mlflow-server.dist
- open-interpreter (python313Packages.open-interpreter)
- open-interpreter.dist (python313Packages.open-interpreter.dist)
- prowler
- prowler.dist
- python312Packages.apache-beam
- python312Packages.apache-beam.dist
- python312Packages.flyingsquid
- python312Packages.flyingsquid.dist
- python312Packages.langchain-huggingface
- python312Packages.langchain-huggingface.dist
- python312Packages.llama-index-embeddings-gemini
- python312Packages.llama-index-embeddings-gemini.dist
- python312Packages.llama-index-embeddings-google
- python312Packages.llama-index-embeddings-google.dist
- python312Packages.llama-index-graph-stores-nebula
- python312Packages.llama-index-graph-stores-nebula.dist
- python312Packages.llama-index-vector-stores-google
- python312Packages.llama-index-vector-stores-google.dist
- python312Packages.mlcroissant
- python312Packages.mlcroissant.dist
- python312Packages.mlflow
- python312Packages.mlflow.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mmengine
- python312Packages.mmengine.dist
- python312Packages.open-interpreter
- python312Packages.open-interpreter.dist
- python312Packages.pgmpy
- python312Packages.pgmpy.dist
- python312Packages.sagemaker-mlflow
- python312Packages.sagemaker-mlflow.dist
- python313Packages.apache-beam
- python313Packages.apache-beam.dist
- python313Packages.craft-application
- python313Packages.craft-application.dist
- python313Packages.flyingsquid
- python313Packages.flyingsquid.dist
- python313Packages.langchain-huggingface
- python313Packages.langchain-huggingface.dist
- python313Packages.llama-index-embeddings-gemini
- python313Packages.llama-index-embeddings-gemini.dist
- python313Packages.llama-index-embeddings-google
- python313Packages.llama-index-embeddings-google.dist
- python313Packages.llama-index-vector-stores-google
- python313Packages.llama-index-vector-stores-google.dist
- python313Packages.mlcroissant
- python313Packages.mlcroissant.dist
- python313Packages.mlflow
- python313Packages.mlflow.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.pgmpy
- python313Packages.pgmpy.dist
- python313Packages.sagemaker-mlflow
- python313Packages.sagemaker-mlflow.dist
- rockcraft
- rockcraft.dist
- snapcraft
- snapcraft.dist

  :white_check_mark: 312 packages built:

- aider-chat
- aider-chat-with-bedrock
- aider-chat-with-bedrock.dist
- aider-chat-with-browser
- aider-chat-with-browser.dist
- aider-chat-with-playwright
- aider-chat-with-playwright.dist
- aider-chat.dist
- beancount_2 (python313Packages.beancount_2)
- beancount_2.dist (python313Packages.beancount_2.dist)
- blink-qt
- blink-qt.dist
- breezy (python313Packages.breezy)
- breezy.dist (python313Packages.breezy.dist)
- cabal2nix
- calcurse
- calibre-web
- calibre-web.dist
- certbot-full
- devpi-client
- devpi-client.dist
- flatpak-builder
- flatpak-builder.doc
- flatpak-builder.installedTests
- flatpak-builder.man
- gam
- gcalcli
- gcalcli.dist
- gcp-scanner
- gcp-scanner.dist
- git-annex-remote-googledrive
- git-annex-remote-googledrive.dist
- goobook
- goobook.dist
- gpt-cli
- gpt-cli.dist
- gyb
- haskellPackages.cabal2nix-unstable
- home-assistant-component-tests.google
- home-assistant-component-tests.google_mail
- home-assistant-component-tests.google_photos
- home-assistant-component-tests.google_tasks
- home-assistant-component-tests.remember_the_milk
- hydra
- hydra.doc
- langgraph-cli (python313Packages.langgraph-cli)
- langgraph-cli.dist (python313Packages.langgraph-cli.dist)
- lbdb
- lieer
- lieer.dist
- luarocks-packages-updater
- luarocks-packages-updater.dist
- nix-prefetch-bzr
- nix-prefetch-scripts
- nix-update-source
- nix-update-source.dist
- parsedmarc
- parsedmarc.dist
- pentestgpt
- pentestgpt.dist
- pgadmin4
- pgadmin4-desktopmode
- pgadmin4-desktopmode.dist
- pgadmin4.dist
- pixelflasher
- py-wacz (python313Packages.wacz)
- py-wacz.dist (python313Packages.wacz.dist)
- python312Packages.beancount_2
- python312Packages.beancount_2.dist
- python312Packages.breezy
- python312Packages.breezy.dist
- python312Packages.certbot-dns-google
- python312Packages.certbot-dns-google.dist
- python312Packages.check-manifest
- python312Packages.check-manifest.dist
- python312Packages.craft-application
- python312Packages.craft-application.dist
- python312Packages.craft-archives
- python312Packages.craft-archives.dist
- python312Packages.databricks-sdk
- python312Packages.databricks-sdk.dist
- python312Packages.drivelib
- python312Packages.drivelib.dist
- python312Packages.firebase-admin
- python312Packages.firebase-admin.dist
- python312Packages.frictionless
- python312Packages.frictionless.dist
- python312Packages.gcsa
- python312Packages.gcsa.dist
- python312Packages.google-api-python-client
- python312Packages.google-api-python-client.dist
- python312Packages.google-auth-httplib2
- python312Packages.google-auth-httplib2.dist
- python312Packages.google-generativeai
- python312Packages.google-generativeai.dist
- python312Packages.google-photos-library-api
- python312Packages.google-photos-library-api.dist
- python312Packages.great-tables
- python312Packages.great-tables.dist
- python312Packages.httplib2
- python312Packages.httplib2.dist
- python312Packages.instructor
- python312Packages.instructor.dist
- python312Packages.langchain
- python312Packages.langchain-anthropic
- python312Packages.langchain-anthropic.dist
- python312Packages.langchain-aws
- python312Packages.langchain-aws.dist
- python312Packages.langchain-azure-dynamic-sessions
- python312Packages.langchain-azure-dynamic-sessions.dist
- python312Packages.langchain-chroma
- python312Packages.langchain-chroma.dist
- python312Packages.langchain-community
- python312Packages.langchain-community.dist
- python312Packages.langchain-core
- python312Packages.langchain-core.dist
- python312Packages.langchain-deepseek
- python312Packages.langchain-deepseek.dist
- python312Packages.langchain-experimental
- python312Packages.langchain-experimental.dist
- python312Packages.langchain-fireworks
- python312Packages.langchain-fireworks.dist
- python312Packages.langchain-google-genai
- python312Packages.langchain-google-genai.dist
- python312Packages.langchain-groq
- python312Packages.langchain-groq.dist
- python312Packages.langchain-mistralai
- python312Packages.langchain-mistralai.dist
- python312Packages.langchain-mongodb
- python312Packages.langchain-mongodb.dist
- python312Packages.langchain-ollama
- python312Packages.langchain-ollama.dist
- python312Packages.langchain-openai
- python312Packages.langchain-openai.dist
- python312Packages.langchain-perplexity
- python312Packages.langchain-perplexity.dist
- python312Packages.langchain-tests
- python312Packages.langchain-tests.dist
- python312Packages.langchain-text-splitters
- python312Packages.langchain-text-splitters.dist
- python312Packages.langchain-xai
- python312Packages.langchain-xai.dist
- python312Packages.langchain.dist
- python312Packages.langgraph
- python312Packages.langgraph-checkpoint
- python312Packages.langgraph-checkpoint-postgres
- python312Packages.langgraph-checkpoint-postgres.dist
- python312Packages.langgraph-checkpoint-sqlite
- python312Packages.langgraph-checkpoint-sqlite.dist
- python312Packages.langgraph-checkpoint.dist
- python312Packages.langgraph-cli
- python312Packages.langgraph-cli.dist
- python312Packages.langgraph-prebuilt
- python312Packages.langgraph-prebuilt.dist
- python312Packages.langgraph-runtime-inmem
- python312Packages.langgraph-runtime-inmem.dist
- python312Packages.langgraph.dist
- python312Packages.langsmith
- python312Packages.langsmith.dist
- python312Packages.launchpadlib
- python312Packages.launchpadlib.dist
- python312Packages.lazr-restfulclient
- python312Packages.lazr-restfulclient.dist
- python312Packages.mkdocs-build-plantuml
- python312Packages.mkdocs-build-plantuml.dist
- python312Packages.nebula3-python
- python312Packages.nebula3-python.dist
- python312Packages.oauth2client
- python312Packages.oauth2client.dist
- python312Packages.oauthenticator
- python312Packages.oauthenticator.dist
- python312Packages.plantuml
- python312Packages.plantuml.dist
- python312Packages.python-pipedrive
- python312Packages.python-pipedrive.dist
- python312Packages.python-troveclient
- python312Packages.python-troveclient.dist
- python312Packages.pytm
- python312Packages.pytm.dist
- python312Packages.pytouchline-extended
- python312Packages.pytouchline-extended.dist
- python312Packages.rtmapi
- python312Packages.rtmapi.dist
- python312Packages.shiny
- python312Packages.shiny.dist
- python312Packages.svgdigitizer
- python312Packages.svgdigitizer.dist
- python312Packages.wacz
- python312Packages.wacz.dist
- python312Packages.wsgi-intercept
- python312Packages.wsgi-intercept.dist
- python313Packages.certbot-dns-google
- python313Packages.certbot-dns-google.dist
- python313Packages.check-manifest
- python313Packages.check-manifest.dist
- python313Packages.craft-archives
- python313Packages.craft-archives.dist
- python313Packages.databricks-sdk
- python313Packages.databricks-sdk.dist
- python313Packages.drivelib
- python313Packages.drivelib.dist
- python313Packages.firebase-admin
- python313Packages.firebase-admin.dist
- python313Packages.frictionless
- python313Packages.frictionless.dist
- python313Packages.gcsa
- python313Packages.gcsa.dist
- python313Packages.google-api-python-client
- python313Packages.google-api-python-client.dist
- python313Packages.google-auth-httplib2
- python313Packages.google-auth-httplib2.dist
- python313Packages.google-generativeai
- python313Packages.google-generativeai.dist
- python313Packages.google-photos-library-api
- python313Packages.google-photos-library-api.dist
- python313Packages.great-tables
- python313Packages.great-tables.dist
- python313Packages.httplib2
- python313Packages.httplib2.dist
- python313Packages.instructor
- python313Packages.instructor.dist
- python313Packages.langchain
- python313Packages.langchain-anthropic
- python313Packages.langchain-anthropic.dist
- python313Packages.langchain-aws
- python313Packages.langchain-aws.dist
- python313Packages.langchain-azure-dynamic-sessions
- python313Packages.langchain-azure-dynamic-sessions.dist
- python313Packages.langchain-chroma
- python313Packages.langchain-chroma.dist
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
- python313Packages.launchpadlib
- python313Packages.launchpadlib.dist
- python313Packages.lazr-restfulclient
- python313Packages.lazr-restfulclient.dist
- python313Packages.mkdocs-build-plantuml
- python313Packages.mkdocs-build-plantuml.dist
- python313Packages.oauth2client
- python313Packages.oauth2client.dist
- python313Packages.oauthenticator
- python313Packages.oauthenticator.dist
- python313Packages.plantuml
- python313Packages.plantuml.dist
- python313Packages.python-pipedrive
- python313Packages.python-pipedrive.dist
- troveclient (python313Packages.python-troveclient)
- troveclient.dist (python313Packages.python-troveclient.dist)
- python313Packages.pytm
- python313Packages.pytm.dist
- python313Packages.pytouchline-extended
- python313Packages.pytouchline-extended.dist
- python313Packages.rtmapi
- python313Packages.rtmapi.dist
- python313Packages.shiny
- python313Packages.shiny.dist
- python313Packages.svgdigitizer
- python313Packages.svgdigitizer.dist
- python313Packages.wsgi-intercept
- python313Packages.wsgi-intercept.dist
- shell-gpt
- shell-gpt.dist
- silver-platter
- silver-platter.dist
- sonota
- variety
- variety.dist
- vcstool
- vcstool.dist

---

Error logs: `aarch64-linux`

open-interpreter
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built open_interpreter-0.4.2-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/open_interpreter-0.4.2...OK
Repacking wheel as ./open_interpreter-0.4.2-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for open_interpreter-0.4.2-py3-none-any.whl
  - html2text<2025.0.0,>=2024.2.26 not satisfied by version 2025.4.15</pre>

python312Packages.apache-beam
<pre>adding 'apache_beam/yaml/examples/testing/examples_test.py'
adding 'apache_beam/yaml/examples/testing/input_data.py'
adding 'apache_beam-2.67.0.dist-info/METADATA'
adding 'apache_beam-2.67.0.dist-info/WHEEL'
adding 'apache_beam-2.67.0.dist-info/top_level.txt'
adding 'apache_beam-2.67.0.dist-info/RECORD'
removing build/bdist.linux-aarch64/wheel
Successfully built apache_beam-2.67.0-cp312-cp312-linux_aarch64.whl
Finished creating a wheel...
/build/source/sdks/python/dist /build/source/sdks/python
Unpacking to: unpacked/apache_beam-2.67.0...OK
Repacking wheel as ./apache_beam-2.67.0-cp312-cp312-linux_aarch64.whl...OK
/build/source/sdks/python
Finished executing pypaBuildPhase
buildPhase completed in 7 minutes 12 seconds
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for apache_beam-2.67.0-cp312-cp312-linux_aarch64.whl
  - httplib2<0.23.0,>=0.8 not satisfied by version 0.30.0</pre>

python313Packages.apache-beam
<pre>adding 'apache_beam/yaml/examples/testing/examples_test.py'
adding 'apache_beam/yaml/examples/testing/input_data.py'
adding 'apache_beam-2.67.0.dist-info/METADATA'
adding 'apache_beam-2.67.0.dist-info/WHEEL'
adding 'apache_beam-2.67.0.dist-info/top_level.txt'
adding 'apache_beam-2.67.0.dist-info/RECORD'
removing build/bdist.linux-aarch64/wheel
Successfully built apache_beam-2.67.0-cp313-cp313-linux_aarch64.whl
Finished creating a wheel...
/build/source/sdks/python/dist /build/source/sdks/python
Unpacking to: unpacked/apache_beam-2.67.0...OK
Repacking wheel as ./apache_beam-2.67.0-cp313-cp313-linux_aarch64.whl...OK
/build/source/sdks/python
Finished executing pypaBuildPhase
buildPhase completed in 7 minutes 8 seconds
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for apache_beam-2.67.0-cp313-cp313-linux_aarch64.whl
  - httplib2<0.23.0,>=0.8 not satisfied by version 0.30.0</pre>

snapcraft
<pre>adding 'snapcraft_legacy/yaml_utils/__init__.py'
adding 'snapcraft_legacy/yaml_utils/errors.py'
adding 'snapcraft-8.10.2.dist-info/METADATA'
adding 'snapcraft-8.10.2.dist-info/WHEEL'
adding 'snapcraft-8.10.2.dist-info/entry_points.txt'
adding 'snapcraft-8.10.2.dist-info/top_level.txt'
adding 'snapcraft-8.10.2.dist-info/RECORD'
removing build/bdist.linux-aarch64/wheel
Successfully built snapcraft-8.10.2-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/snapcraft-8.10.2...OK
Repacking wheel as ./snapcraft-8.10.2-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for snapcraft-8.10.2-py3-none-any.whl
  - setuptools<80.9.0,>=69.0 not satisfied by version 80.9.0.post0</pre>
