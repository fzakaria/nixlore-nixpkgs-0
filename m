From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [25.11] python3Packages.gitpython: 3.1.45 -> 3.1.50
Date: Mon, 11 May 2026 12:55:13 +0000
Message-ID: <518862.c4420872876@nixpkgs.nixlore.dev>
In-Reply-To: <518862@nixpkgs.nixlore.dev>
References: <518862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518862#issuecomment-4420872876
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 518862`
Commit: `18f6d80ecbc34031a0e9279f5b177843cd05ca41`

---
### `x86_64-linux`

  :fast_forward: 7 packages marked as broken and skipped:

- apache-airflow
- apache-airflow.dist
- weblate
- weblate.dist
- weblate.static
- webmacs
- webmacs.dist

  :x: 24 packages failed to build:

- aws-sam-cli
- aws-sam-cli.dist
- conan
- conan.dist
- dbx
- dbx.dist
- exegol
- exegol.dist
- exegol4
- exegol4.dist
- openfreebuds
- openfreebuds.dist
- portmod
- portmod.dist
- python312Packages.lerobot
- python312Packages.lerobot.dist
- python312Packages.python-binance
- python312Packages.python-binance.dist
- python313Packages.lerobot
- python313Packages.lerobot.dist
- python313Packages.python-binance
- python313Packages.python-binance.dist
- snowflake-cli
- snowflake-cli.dist

  :white_check_mark: 886 packages built:

- activitywatch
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
- alpaca
- ansible-doctor
- ansible-doctor.dist
- atopile (python313Packages.atopile)
- atopile.dist (python313Packages.atopile.dist)
- aw-watcher-afk
- aw-watcher-afk.dist
- awslimitchecker
- awslimitchecker.dist
- bandit (python313Packages.bandit)
- bandit.dist (python313Packages.bandit.dist)
- bitwarden-menu
- bitwarden-menu.dist
- buku
- buku.dist
- changedetection-io
- changedetection-io.dist
- checkov
- checkov.dist
- cmake-format
- cmake-format.dist
- cmake-language-server
- cmake-language-server.dist
- codechecker
- codechecker.dist
- cruft
- cruft.dist
- csvs-to-sqlite
- csvs-to-sqlite.dist
- deja-dup
- devpi-client
- devpi-client.dist
- duplicity
- duplicity.dist
- duply
- dvc (python313Packages.dvc)
- dvc-with-remotes
- dvc-with-remotes.dist
- dvc.dist (python313Packages.dvc.dist)
- fdroidserver
- fdroidserver.dist
- font-v (python313Packages.font-v)
- font-v.dist (python313Packages.font-v.dist)
- fontbakery (python313Packages.fontbakery)
- fontbakery.dist (python313Packages.fontbakery.dist)
- freecad
- gamma-launcher
- gamma-launcher.dist
- git-annex-remote-googledrive
- git-annex-remote-googledrive.dist
- git-privacy
- git-privacy.dist
- git-repo-updater
- git-repo-updater.dist
- git-sim
- git-sim.dist
- git-up
- git-up.dist
- gruut (python313Packages.gruut)
- gruut.dist (python313Packages.gruut.dist)
- gup
- harlequin
- harlequin.dist
- home-assistant-cli
- home-assistant-cli.dist
- home-assistant-component-tests.mcp
- home-assistant-component-tests.mcp_server
- home-assistant-component-tests.minecraft_server
- home-assistant-component-tests.renault
- home-assistant-component-tests.togrill
- home-assistant-component-tests.unifiprotect
- hydrus
- hydrus.doc
- incus
- incus-lts
- incus-lts.agent_loader
- incus-lts.doc
- incus.agent_loader
- incus.doc
- invoice2data
- invoice2data.dist
- jetbrains-mono
- jiratui
- jiratui.dist
- kas
- kas.dist
- kb
- kb.dist
- keepmenu
- keepmenu.dist
- ki
- ki.dist
- kolla
- kolla.dist
- komikku
- lacus
- lacus.dist
- leanblueprint (python313Packages.leanblueprint)
- leanblueprint.dist (python313Packages.leanblueprint.dist)
- legit
- legit.dist
- litellm
- litellm.dist
- luarocks-packages-updater
- luarocks-packages-updater.dist
- marge-bot
- marge-bot.dist
- mcp-nixos
- mcp-nixos.dist
- mcp-proxy
- mcp-proxy.dist
- mcstatus (python313Packages.mcstatus)
- mcstatus.dist (python313Packages.mcstatus.dist)
- mlflow-server
- mlflow-server.dist
- nagstamon
- nagstamon.dist
- nbqa
- nbqa.dist
- newelle
- open-adventure
- open-webui
- open-webui.dist
- opentimestamps-client
- opentimestamps-client.dist
- oterm
- oterm.dist
- owocr
- owocr.dist
- packj
- packj.dist
- paperless-ngx
- paperless-ngx.dist
- parsedmarc
- parsedmarc.dist
- pinnwand
- pinnwand.dist
- pokete
- powerview
- powerview.dist
- prefect (python312Packages.prefect, python313Packages.prefect)
- prefect.dist (python312Packages.prefect.dist, python313Packages.prefect.dist)
- pylint (python313Packages.pylint)
- pylint.dist (python313Packages.pylint.dist)
- python312Packages.angr
- python312Packages.angr.dist
- python312Packages.angrcli
- python312Packages.angrcli.dist
- python312Packages.angrop
- python312Packages.angrop.dist
- python312Packages.asf-search
- python312Packages.asf-search.dist
- python312Packages.bandit
- python312Packages.bandit.dist
- python312Packages.binsync
- python312Packages.binsync.dist
- python312Packages.canonical-sphinx-extensions
- python312Packages.canonical-sphinx-extensions.dist
- python312Packages.cccolutils
- python312Packages.cccolutils.dist
- python312Packages.cmake-build-extension
- python312Packages.cmake-build-extension.dist
- python312Packages.colbert-ai
- python312Packages.colbert-ai.dist
- python312Packages.colcon-library-path
- python312Packages.colcon-library-path.dist
- python312Packages.dalle-mini
- python312Packages.dalle-mini.dist
- python312Packages.dateparser
- python312Packages.dateparser.dist
- python312Packages.dicomweb-client
- python312Packages.dicomweb-client.dist
- python312Packages.diff-cover
- python312Packages.diff-cover.dist
- python312Packages.django-mcp-server
- python312Packages.django-mcp-server.dist
- python312Packages.dm-sonnet
- python312Packages.dm-sonnet.dist
- python312Packages.dragonfly
- python312Packages.dragonfly.dist
- python312Packages.dvc
- python312Packages.dvc-hdfs
- python312Packages.dvc-hdfs.dist
- python312Packages.dvc-studio-client
- python312Packages.dvc-studio-client.dist
- python312Packages.dvc.dist
- python312Packages.dvclive
- python312Packages.dvclive.dist
- python312Packages.edk2-pytool-library
- python312Packages.edk2-pytool-library.dist
- python312Packages.fastai
- python312Packages.fastai.dist
- python312Packages.fastapi-mcp
- python312Packages.fastapi-mcp.dist
- python312Packages.fastmcp
- python312Packages.fastmcp.dist
- python312Packages.fnllm
- python312Packages.fnllm.dist
- python312Packages.font-v
- python312Packages.font-v.dist
- python312Packages.fontbakery
- python312Packages.fontbakery.dist
- python312Packages.getjump
- python312Packages.getjump.dist
- python312Packages.gftools
- python312Packages.gftools.dist
- python312Packages.git-dummy
- python312Packages.git-dummy.dist
- python312Packages.git-sweep
- python312Packages.git-sweep.dist
- python312Packages.gitpython
- python312Packages.gitpython.dist
- python312Packages.gradio
- python312Packages.gradio.dist
- python312Packages.gruut
- python312Packages.gruut.dist
- python312Packages.gto
- python312Packages.gto.dist
- python312Packages.htmldate
- python312Packages.htmldate.dist
- python312Packages.iplotx
- python312Packages.iplotx.dist
- python312Packages.ipsw-parser
- python312Packages.ipsw-parser.dist
- python312Packages.jupyterlab-git
- python312Packages.jupyterlab-git.dist
- python312Packages.k-diffusion
- python312Packages.k-diffusion.dist
- python312Packages.kokoro
- python312Packages.kokoro.dist
- python312Packages.lacuscore
- python312Packages.lacuscore.dist
- python312Packages.leanblueprint
- python312Packages.leanblueprint.dist
- python312Packages.llama-cloud-services
- python312Packages.llama-cloud-services.dist
- python312Packages.llama-index
- python312Packages.llama-index-cli
- python312Packages.llama-index-cli.dist
- python312Packages.llama-index-core
- python312Packages.llama-index-core.dist
- python312Packages.llama-index-embeddings-gemini
- python312Packages.llama-index-embeddings-gemini.dist
- python312Packages.llama-index-embeddings-google
- python312Packages.llama-index-embeddings-google.dist
- python312Packages.llama-index-embeddings-huggingface
- python312Packages.llama-index-embeddings-huggingface.dist
- python312Packages.llama-index-embeddings-ollama
- python312Packages.llama-index-embeddings-ollama.dist
- python312Packages.llama-index-embeddings-openai
- python312Packages.llama-index-embeddings-openai.dist
- python312Packages.llama-index-graph-stores-nebula
- python312Packages.llama-index-graph-stores-nebula.dist
- python312Packages.llama-index-graph-stores-neo4j
- python312Packages.llama-index-graph-stores-neo4j.dist
- python312Packages.llama-index-graph-stores-neptune
- python312Packages.llama-index-graph-stores-neptune.dist
- python312Packages.llama-index-indices-managed-llama-cloud
- python312Packages.llama-index-indices-managed-llama-cloud.dist
- python312Packages.llama-index-legacy
- python312Packages.llama-index-legacy.dist
- python312Packages.llama-index-llms-ollama
- python312Packages.llama-index-llms-ollama.dist
- python312Packages.llama-index-llms-openai
- python312Packages.llama-index-llms-openai-like
- python312Packages.llama-index-llms-openai-like.dist
- python312Packages.llama-index-llms-openai.dist
- python312Packages.llama-index-multi-modal-llms-openai
- python312Packages.llama-index-multi-modal-llms-openai.dist
- python312Packages.llama-index-node-parser-docling
- python312Packages.llama-index-node-parser-docling.dist
- python312Packages.llama-index-readers-database
- python312Packages.llama-index-readers-database.dist
- python312Packages.llama-index-readers-file
- python312Packages.llama-index-readers-file.dist
- python312Packages.llama-index-readers-json
- python312Packages.llama-index-readers-json.dist
- python312Packages.llama-index-readers-llama-parse
- python312Packages.llama-index-readers-llama-parse.dist
- python312Packages.llama-index-readers-s3
- python312Packages.llama-index-readers-s3.dist
- python312Packages.llama-index-readers-twitter
- python312Packages.llama-index-readers-twitter.dist
- python312Packages.llama-index-readers-txtai
- python312Packages.llama-index-readers-txtai.dist
- python312Packages.llama-index-readers-weather
- python312Packages.llama-index-readers-weather.dist
- python312Packages.llama-index-vector-stores-chroma
- python312Packages.llama-index-vector-stores-chroma.dist
- python312Packages.llama-index-vector-stores-google
- python312Packages.llama-index-vector-stores-google.dist
- python312Packages.llama-index-vector-stores-milvus
- python312Packages.llama-index-vector-stores-milvus.dist
- python312Packages.llama-index-vector-stores-postgres
- python312Packages.llama-index-vector-stores-postgres.dist
- python312Packages.llama-index-vector-stores-qdrant
- python312Packages.llama-index-vector-stores-qdrant.dist
- python312Packages.llama-index.dist
- python312Packages.llama-parse
- python312Packages.llama-parse.dist
- python312Packages.maya
- python312Packages.maya.dist
- python312Packages.mcp
- python312Packages.mcp.dist
- python312Packages.mcpadapt
- python312Packages.mcpadapt.dist
- python312Packages.mcstatus
- python312Packages.mcstatus.dist
- python312Packages.mkdocs-git-committers-plugin-2
- python312Packages.mkdocs-git-committers-plugin-2.dist
- python312Packages.mkdocs-git-revision-date-localized-plugin
- python312Packages.mkdocs-git-revision-date-localized-plugin.dist
- python312Packages.mkdocs-rss-plugin
- python312Packages.mkdocs-rss-plugin.dist
- python312Packages.mlcroissant
- python312Packages.mlcroissant.dist
- python312Packages.mlflow
- python312Packages.mlflow.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mmengine
- python312Packages.mmengine.dist
- python312Packages.nbdime
- python312Packages.nbdime.dist
- python312Packages.nixpkgs-plugin-update
- python312Packages.nixpkgs-plugin-update.dist
- python312Packages.notobuilder
- python312Packages.notobuilder.dist
- python312Packages.oca-port
- python312Packages.oca-port.dist
- python312Packages.openai-agents
- python312Packages.openai-agents.dist
- python312Packages.opentimestamps
- python312Packages.opentimestamps.dist
- python312Packages.optuna-dashboard
- python312Packages.optuna-dashboard.dist
- python312Packages.pipdeptree
- python312Packages.pipdeptree.dist
- python312Packages.playwrightcapture
- python312Packages.playwrightcapture.dist
- python312Packages.prometheus-api-client
- python312Packages.prometheus-api-client.dist
- python312Packages.py-desmume
- python312Packages.py-desmume.dist
- python312Packages.pyexploitdb
- python312Packages.pyexploitdb.dist
- python312Packages.pygount
- python312Packages.pygount.dist
- python312Packages.pyimg4
- python312Packages.pyimg4.dist
- python312Packages.pylint
- python312Packages.pylint-celery
- python312Packages.pylint-celery.dist
- python312Packages.pylint-django
- python312Packages.pylint-django.dist
- python312Packages.pylint-flask
- python312Packages.pylint-flask.dist
- python312Packages.pylint-odoo
- python312Packages.pylint-odoo.dist
- python312Packages.pylint-plugin-utils
- python312Packages.pylint-plugin-utils.dist
- python312Packages.pylint.dist
- python312Packages.pyls-flake8
- python312Packages.pyls-flake8.dist
- python312Packages.pyls-isort
- python312Packages.pyls-isort.dist
- python312Packages.pyls-memestra
- python312Packages.pyls-memestra.dist
- python312Packages.pyls-spyder
- python312Packages.pyls-spyder.dist
- python312Packages.pylsp-mypy
- python312Packages.pylsp-mypy.dist
- python312Packages.pylsp-rope
- python312Packages.pylsp-rope.dist
- python312Packages.pymilvus
- python312Packages.pymilvus.dist
- python312Packages.pymobiledevice3
- python312Packages.pymobiledevice3.dist
- python312Packages.pynput
- python312Packages.pynput.dist
- python312Packages.pypitoken
- python312Packages.pypitoken.dist
- python312Packages.pyppeteer-ng
- python312Packages.pyppeteer-ng.dist
- python312Packages.pyside6-qtads
- python312Packages.pyside6-qtads.dist
- python312Packages.pytest-docker
- python312Packages.pytest-docker.dist
- python312Packages.pytest-notebook
- python312Packages.pytest-notebook.dist
- python312Packages.pytest-pylint
- python312Packages.pytest-pylint.dist
- python312Packages.python-lsp-black
- python312Packages.python-lsp-black.dist
- python312Packages.python-lsp-ruff
- python312Packages.python-lsp-ruff.dist
- python312Packages.python-lsp-server
- python312Packages.python-lsp-server.dist
- python312Packages.reflex
- python312Packages.reflex-chakra
- python312Packages.reflex-chakra.dist
- python312Packages.reflex-hosting-cli
- python312Packages.reflex-hosting-cli.dist
- python312Packages.reflex.dist
- python312Packages.renault-api
- python312Packages.renault-api.dist
- python312Packages.riscof
- python312Packages.riscof.dist
- python312Packages.riscv-isac
- python312Packages.riscv-isac.dist
- python312Packages.robot-descriptions
- python312Packages.robot-descriptions.dist
- python312Packages.sagemaker
- python312Packages.sagemaker-core
- python312Packages.sagemaker-core.dist
- python312Packages.sagemaker-mlflow
- python312Packages.sagemaker-mlflow.dist
- python312Packages.sagemaker.dist
- python312Packages.scmrepo
- python312Packages.scmrepo.dist
- python312Packages.secure
- python312Packages.secure.dist
- python312Packages.semgrep
- python312Packages.semgrep.dist
- python312Packages.setuptools-lint
- python312Packages.setuptools-lint.dist
- python312Packages.skops
- python312Packages.skops.dist
- python312Packages.skrl
- python312Packages.skrl.dist
- python312Packages.smolagents
- python312Packages.smolagents.dist
- python312Packages.snakemake
- python312Packages.snakemake-storage-plugin-s3
- python312Packages.snakemake-storage-plugin-s3.dist
- python312Packages.snakemake-storage-plugin-xrootd
- python312Packages.snakemake-storage-plugin-xrootd.dist
- python312Packages.snakemake.dist
- python312Packages.spacy
- python312Packages.spacy-curated-transformers
- python312Packages.spacy-curated-transformers.dist
- python312Packages.spacy-loggers
- python312Packages.spacy-loggers.dist
- python312Packages.spacy-lookups-data
- python312Packages.spacy-lookups-data.dist
- python312Packages.spacy-transformers
- python312Packages.spacy-transformers.dist
- python312Packages.spacy.dist
- python312Packages.sphinx-last-updated-by-git
- python312Packages.sphinx-last-updated-by-git.dist
- python312Packages.sphinx-markdown-builder
- python312Packages.sphinx-markdown-builder.dist
- python312Packages.sphinx-sitemap
- python312Packages.sphinx-sitemap.dist
- python312Packages.spsdk
- python312Packages.spsdk.dist
- python312Packages.spyder
- python312Packages.spyder.dist
- python312Packages.sqlfmt
- python312Packages.sqlfmt.dist
- python312Packages.st-pages
- python312Packages.st-pages.dist
- python312Packages.streamlit
- python312Packages.streamlit.dist
- python312Packages.stytra
- python312Packages.stytra.dist
- python312Packages.tensorflow-datasets
- python312Packages.tensorflow-datasets.dist
- python312Packages.tern
- python312Packages.tern.dist
- python312Packages.textacy
- python312Packages.textacy.dist
- python312Packages.textnets
- python312Packages.textnets.dist
- python312Packages.togrill-bluetooth
- python312Packages.togrill-bluetooth.dist
- python312Packages.torchtune
- python312Packages.torchtune.dist
- python312Packages.trafilatura
- python312Packages.trafilatura.dist
- python312Packages.txtai
- python312Packages.txtai.dist
- python312Packages.uiprotect
- python312Packages.uiprotect.dist
- python312Packages.uv-dynamic-versioning
- python312Packages.uv-dynamic-versioning.dist
- python312Packages.versionfinder
- python312Packages.versionfinder.dist
- python312Packages.wandb
- python312Packages.wandb.dist
- python312Packages.whispers
- python312Packages.whispers.dist
- python312Packages.wktutils
- python312Packages.wktutils.dist
- python313Packages.angr
- python313Packages.angr.dist
- python313Packages.angrcli
- python313Packages.angrcli.dist
- python313Packages.angrop
- python313Packages.angrop.dist
- python313Packages.asf-search
- python313Packages.asf-search.dist
- python313Packages.binsync
- python313Packages.binsync.dist
- python313Packages.canonical-sphinx-extensions
- python313Packages.canonical-sphinx-extensions.dist
- python313Packages.cccolutils
- python313Packages.cccolutils.dist
- python313Packages.cmake-build-extension
- python313Packages.cmake-build-extension.dist
- python313Packages.colbert-ai
- python313Packages.colbert-ai.dist
- python313Packages.colcon-library-path
- python313Packages.colcon-library-path.dist
- python313Packages.dalle-mini
- python313Packages.dalle-mini.dist
- python313Packages.dateparser
- python313Packages.dateparser.dist
- python313Packages.dicomweb-client
- python313Packages.dicomweb-client.dist
- python313Packages.diff-cover
- python313Packages.diff-cover.dist
- python313Packages.django-mcp-server
- python313Packages.django-mcp-server.dist
- python313Packages.dm-sonnet
- python313Packages.dm-sonnet.dist
- python313Packages.dragonfly
- python313Packages.dragonfly.dist
- python313Packages.dvc-hdfs
- python313Packages.dvc-hdfs.dist
- python313Packages.dvc-studio-client
- python313Packages.dvc-studio-client.dist
- python313Packages.dvclive
- python313Packages.dvclive.dist
- python313Packages.edk2-pytool-library
- python313Packages.edk2-pytool-library.dist
- python313Packages.fastai
- python313Packages.fastai.dist
- python313Packages.fastapi-mcp
- python313Packages.fastapi-mcp.dist
- python313Packages.fastmcp
- python313Packages.fastmcp.dist
- python313Packages.fnllm
- python313Packages.fnllm.dist
- python313Packages.getjump
- python313Packages.getjump.dist
- python313Packages.gftools
- python313Packages.gftools.dist
- python313Packages.git-dummy
- python313Packages.git-dummy.dist
- python313Packages.git-sweep
- python313Packages.git-sweep.dist
- python313Packages.gitpython
- python313Packages.gitpython.dist
- python313Packages.gradio
- python313Packages.gradio.dist
- python313Packages.gto
- python313Packages.gto.dist
- python313Packages.htmldate
- python313Packages.htmldate.dist
- python313Packages.iplotx
- python313Packages.iplotx.dist
- python313Packages.ipsw-parser
- python313Packages.ipsw-parser.dist
- python313Packages.jupyterlab-git
- python313Packages.jupyterlab-git.dist
- python313Packages.k-diffusion
- python313Packages.k-diffusion.dist
- python313Packages.kokoro
- python313Packages.kokoro.dist
- python313Packages.lacuscore
- python313Packages.lacuscore.dist
- python313Packages.llama-cloud-services
- python313Packages.llama-cloud-services.dist
- python313Packages.llama-index
- python313Packages.llama-index-cli
- python313Packages.llama-index-cli.dist
- python313Packages.llama-index-core
- python313Packages.llama-index-core.dist
- python313Packages.llama-index-embeddings-gemini
- python313Packages.llama-index-embeddings-gemini.dist
- python313Packages.llama-index-embeddings-google
- python313Packages.llama-index-embeddings-google.dist
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-embeddings-huggingface.dist
- python313Packages.llama-index-embeddings-ollama
- python313Packages.llama-index-embeddings-ollama.dist
- python313Packages.llama-index-embeddings-openai
- python313Packages.llama-index-embeddings-openai.dist
- python313Packages.llama-index-graph-stores-neo4j
- python313Packages.llama-index-graph-stores-neo4j.dist
- python313Packages.llama-index-graph-stores-neptune
- python313Packages.llama-index-graph-stores-neptune.dist
- python313Packages.llama-index-indices-managed-llama-cloud
- python313Packages.llama-index-indices-managed-llama-cloud.dist
- python313Packages.llama-index-legacy
- python313Packages.llama-index-legacy.dist
- python313Packages.llama-index-llms-ollama
- python313Packages.llama-index-llms-ollama.dist
- python313Packages.llama-index-llms-openai
- python313Packages.llama-index-llms-openai-like
- python313Packages.llama-index-llms-openai-like.dist
- python313Packages.llama-index-llms-openai.dist
- python313Packages.llama-index-multi-modal-llms-openai
- python313Packages.llama-index-multi-modal-llms-openai.dist
- python313Packages.llama-index-node-parser-docling
- python313Packages.llama-index-node-parser-docling.dist
- python313Packages.llama-index-readers-database
- python313Packages.llama-index-readers-database.dist
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-file.dist
- python313Packages.llama-index-readers-json
- python313Packages.llama-index-readers-json.dist
- python313Packages.llama-index-readers-llama-parse
- python313Packages.llama-index-readers-llama-parse.dist
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-s3.dist
- python313Packages.llama-index-readers-twitter
- python313Packages.llama-index-readers-twitter.dist
- python313Packages.llama-index-readers-txtai
- python313Packages.llama-index-readers-txtai.dist
- python313Packages.llama-index-readers-weather
- python313Packages.llama-index-readers-weather.dist
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-vector-stores-chroma.dist
- python313Packages.llama-index-vector-stores-google
- python313Packages.llama-index-vector-stores-google.dist
- python313Packages.llama-index-vector-stores-milvus
- python313Packages.llama-index-vector-stores-milvus.dist
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.llama-index-vector-stores-postgres.dist
- python313Packages.llama-index-vector-stores-qdrant
- python313Packages.llama-index-vector-stores-qdrant.dist
- python313Packages.llama-index.dist
- python313Packages.llama-parse
- python313Packages.llama-parse.dist
- python313Packages.maya
- python313Packages.maya.dist
- python313Packages.mcp
- python313Packages.mcp.dist
- python313Packages.mcpadapt
- python313Packages.mcpadapt.dist
- python313Packages.mkdocs-git-committers-plugin-2
- python313Packages.mkdocs-git-committers-plugin-2.dist
- python313Packages.mkdocs-git-revision-date-localized-plugin
- python313Packages.mkdocs-git-revision-date-localized-plugin.dist
- python313Packages.mkdocs-rss-plugin
- python313Packages.mkdocs-rss-plugin.dist
- python313Packages.mlcroissant
- python313Packages.mlcroissant.dist
- python313Packages.mlflow
- python313Packages.mlflow.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.nbdime
- python313Packages.nbdime.dist
- python313Packages.nixpkgs-plugin-update
- python313Packages.nixpkgs-plugin-update.dist
- python313Packages.notobuilder
- python313Packages.notobuilder.dist
- python313Packages.oca-port
- python313Packages.oca-port.dist
- python313Packages.openai-agents
- python313Packages.openai-agents.dist
- python313Packages.opentimestamps
- python313Packages.opentimestamps.dist
- python313Packages.optuna-dashboard
- python313Packages.optuna-dashboard.dist
- python313Packages.pipdeptree
- python313Packages.pipdeptree.dist
- python313Packages.playwrightcapture
- python313Packages.playwrightcapture.dist
- python313Packages.prometheus-api-client
- python313Packages.prometheus-api-client.dist
- python313Packages.py-desmume
- python313Packages.py-desmume.dist
- python313Packages.pyexploitdb
- python313Packages.pyexploitdb.dist
- python313Packages.pygount
- python313Packages.pygount.dist
- python313Packages.pyimg4
- python313Packages.pyimg4.dist
- python313Packages.pylint-celery
- python313Packages.pylint-celery.dist
- python313Packages.pylint-django
- python313Packages.pylint-django.dist
- python313Packages.pylint-flask
- python313Packages.pylint-flask.dist
- python313Packages.pylint-odoo
- python313Packages.pylint-odoo.dist
- python313Packages.pylint-plugin-utils
- python313Packages.pylint-plugin-utils.dist
- python313Packages.pyls-flake8
- python313Packages.pyls-flake8.dist
- python313Packages.pyls-isort
- python313Packages.pyls-isort.dist
- python313Packages.pyls-memestra
- python313Packages.pyls-memestra.dist
- python313Packages.pyls-spyder
- python313Packages.pyls-spyder.dist
- python313Packages.pylsp-mypy
- python313Packages.pylsp-mypy.dist
- python313Packages.pylsp-rope
- python313Packages.pylsp-rope.dist
- python313Packages.pymilvus
- python313Packages.pymilvus.dist
- python313Packages.pymobiledevice3
- python313Packages.pymobiledevice3.dist
- python313Packages.pynput
- python313Packages.pynput.dist
- python313Packages.pypitoken
- python313Packages.pypitoken.dist
- python313Packages.pyppeteer-ng
- python313Packages.pyppeteer-ng.dist
- python313Packages.pyside6-qtads
- python313Packages.pyside6-qtads.dist
- python313Packages.pytest-docker
- python313Packages.pytest-docker.dist
- python313Packages.pytest-notebook
- python313Packages.pytest-notebook.dist
- python313Packages.pytest-pylint
- python313Packages.pytest-pylint.dist
- python313Packages.python-lsp-black
- python313Packages.python-lsp-black.dist
- python313Packages.python-lsp-ruff
- python313Packages.python-lsp-ruff.dist
- python313Packages.python-lsp-server
- python313Packages.python-lsp-server.dist
- python313Packages.reflex
- python313Packages.reflex-chakra
- python313Packages.reflex-chakra.dist
- python313Packages.reflex-hosting-cli
- python313Packages.reflex-hosting-cli.dist
- python313Packages.reflex.dist
- python313Packages.renault-api
- python313Packages.renault-api.dist
- python313Packages.riscof
- python313Packages.riscof.dist
- python313Packages.riscv-isac
- python313Packages.riscv-isac.dist
- python313Packages.robot-descriptions
- python313Packages.robot-descriptions.dist
- python313Packages.sagemaker
- python313Packages.sagemaker-core
- python313Packages.sagemaker-core.dist
- python313Packages.sagemaker-mlflow
- python313Packages.sagemaker-mlflow.dist
- python313Packages.sagemaker.dist
- python313Packages.scmrepo
- python313Packages.scmrepo.dist
- python313Packages.secure
- python313Packages.secure.dist
- semgrep (python313Packages.semgrep)
- semgrep.dist (python313Packages.semgrep.dist)
- python313Packages.setuptools-lint
- python313Packages.setuptools-lint.dist
- python313Packages.skops
- python313Packages.skops.dist
- python313Packages.skrl
- python313Packages.skrl.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- snakemake (python313Packages.snakemake)
- python313Packages.snakemake-storage-plugin-s3
- python313Packages.snakemake-storage-plugin-s3.dist
- python313Packages.snakemake-storage-plugin-xrootd
- python313Packages.snakemake-storage-plugin-xrootd.dist
- snakemake.dist (python313Packages.snakemake.dist)
- python313Packages.spacy
- python313Packages.spacy-curated-transformers
- python313Packages.spacy-curated-transformers.dist
- python313Packages.spacy-loggers
- python313Packages.spacy-loggers.dist
- python313Packages.spacy-lookups-data
- python313Packages.spacy-lookups-data.dist
- python313Packages.spacy-transformers
- python313Packages.spacy-transformers.dist
- python313Packages.spacy.dist
- python313Packages.sphinx-last-updated-by-git
- python313Packages.sphinx-last-updated-by-git.dist
- python313Packages.sphinx-markdown-builder
- python313Packages.sphinx-markdown-builder.dist
- python313Packages.sphinx-sitemap
- python313Packages.sphinx-sitemap.dist
- python313Packages.spsdk
- python313Packages.spsdk.dist
- spyder (python313Packages.spyder)
- spyder.dist (python313Packages.spyder.dist)
- python313Packages.sqlfmt
- python313Packages.sqlfmt.dist
- python313Packages.st-pages
- python313Packages.st-pages.dist
- streamlit (python313Packages.streamlit)
- streamlit.dist (python313Packages.streamlit.dist)
- python313Packages.stytra
- python313Packages.stytra.dist
- python313Packages.tensorflow-datasets
- python313Packages.tensorflow-datasets.dist
- python313Packages.tern
- python313Packages.tern.dist
- python313Packages.textacy
- python313Packages.textacy.dist
- python313Packages.textnets
- python313Packages.textnets.dist
- python313Packages.togrill-bluetooth
- python313Packages.togrill-bluetooth.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist
- python313Packages.trafilatura
- python313Packages.trafilatura.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python313Packages.uiprotect
- python313Packages.uiprotect.dist
- python313Packages.uv-dynamic-versioning
- python313Packages.uv-dynamic-versioning.dist
- python313Packages.versionfinder
- python313Packages.versionfinder.dist
- python313Packages.wandb
- python313Packages.wandb.dist
- whispers (python313Packages.whispers)
- whispers.dist (python313Packages.whispers.dist)
- python313Packages.wktutils
- python313Packages.wktutils.dist
- ranger
- ranger.dist
- remarkable-mouse
- remarkable-mouse.dist
- rembg
- rembg.dist
- rocmPackages.rocm-docs-core
- rocmPackages.rocm-docs-core.dist
- route-detect
- route-detect.dist
- seagoat
- seagoat.dist
- sqlfluff
- sqlfluff.dist
- streamdeck-ui
- streamdeck-ui.dist
- swaggerhole
- swaggerhole.dist
- tartufo
- tartufo.dist
- terraform-compliance
- terraform-compliance.dist
- textlsp
- textlsp.dist
- thonny
- thonny.dist
- timetagger_cli
- timetagger_cli.dist
- troubadix
- troubadix.dist
- tts
- tts.dist
- tuir
- tuir.dist
- undertime
- undertime.dist
- unifi-protect-backup
- unifi-protect-backup.dist
- uv-sort
- uv-sort.dist
- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim
- vimPluginsUpdater
- vunnel
- vunnel.dist
- zeek

---

Error logs: `x86_64-linux`

aws-sam-cli
<pre>adding &#x27;samcli/vendor/serverlessrepo/parser.py&#x27;
adding &#x27;samcli/vendor/serverlessrepo/publish.py&#x27;
adding &#x27;aws_sam_cli-1.143.0.dist-info/METADATA&#x27;
adding &#x27;aws_sam_cli-1.143.0.dist-info/WHEEL&#x27;
adding &#x27;aws_sam_cli-1.143.0.dist-info/entry_points.txt&#x27;
adding &#x27;aws_sam_cli-1.143.0.dist-info/top_level.txt&#x27;
adding &#x27;aws_sam_cli-1.143.0.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built aws_sam_cli-1.143.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/aws_sam_cli-1.143.0...OK
Repacking wheel as ./aws_sam_cli-1.143.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for aws_sam_cli-1.143.0-py3-none-any.whl
  - click==8.1.8 not satisfied by version 8.2.1
  - aws-lambda-builders==1.57.0 not satisfied by version 1.58.0</pre>

conan
<pre>    self._handle_package(package, install_reference, handled_count, package_count)
    ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/build/source/conan/internal/graph/installer.py&quot;, line 344, in _handle_package
    self._call_finalize_method(conanfile, package_layout.finalize())
    ~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/build/source/conan/internal/graph/installer.py&quot;, line 474, in _call_finalize_method
    with conanfile_exception_formatter(conanfile, &quot;finalize&quot;):
         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/sdfysgb89zdysrknjavcr0crs4qxpk8r-python3-3.13.12/lib/python3.13/contextlib.py&quot;, line 162, in __exit__
    self.gen.throw(value)
    ~~~~~~~~~~~~~~^^^^^^^
  File &quot;/build/source/conan/internal/errors.py&quot;, line 45, in conanfile_exception_formatter
    raise ConanException(m)
conan.errors.ConanException: pip_hello_test/0.1: Error in finalize() method, line 19
        PipEnv(self, self.package_folder).install([&quot;/build/tmp0t7yfajbconans/path with spaces&quot;])
        ConanException: Error 1 while executing

=========================== short test summary info ============================
FAILED test/functional/tools/system/pip_manager_test.py::test_create_pip_manager - Failed: /build/source/test/functional/tools/system/pip_manager_test.py:111
====== 1 failed, 4520 passed, 123 skipped, 1 xpassed in 278.10s (0:04:38) ======</pre>

exegol
<pre> - Adding exegol/utils/WebRegistryUtils.py -&gt; exegol/utils/WebRegistryUtils.py
 - Adding exegol/utils/__init__.py -&gt; exegol/utils/__init__.py
 - Adding exegol/utils/argParse.py -&gt; exegol/utils/argParse.py
 - Adding exegol/utils/docs/eula.md -&gt; exegol/utils/docs/eula.md
 - Adding exegol/utils/imgsync/ImageScriptSync.py -&gt; exegol/utils/imgsync/ImageScriptSync.py
 - Adding exegol/utils/imgsync/__init__.py -&gt; exegol/utils/imgsync/__init__.py
 - Adding exegol/utils/imgsync/entrypoint.sh -&gt; exegol/utils/imgsync/entrypoint.sh
 - Adding exegol/utils/imgsync/spawn.sh -&gt; exegol/utils/imgsync/spawn.sh
 - Adding exegol-5.1.2.dist-info/RECORD -&gt; exegol-5.1.2.dist-info/RECORD
Successfully built exegol-5.1.2-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/exegol-5.1.2...OK
Repacking wheel as ./exegol-5.1.2-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for exegol-5.1.2-py3-none-any.whl
  - requests~=2.32.3 not satisfied by version 2.33.1</pre>

exegol4
<pre> - Adding exegol/utils/MetaSingleton.py -&gt; exegol/utils/MetaSingleton.py
 - Adding exegol/utils/WebUtils.py -&gt; exegol/utils/WebUtils.py
 - Adding exegol/utils/__init__.py -&gt; exegol/utils/__init__.py
 - Adding exegol/utils/argParse.py -&gt; exegol/utils/argParse.py
 - Adding exegol/utils/imgsync/ImageScriptSync.py -&gt; exegol/utils/imgsync/ImageScriptSync.py
 - Adding exegol/utils/imgsync/__init__.py -&gt; exegol/utils/imgsync/__init__.py
 - Adding exegol/utils/imgsync/entrypoint.sh -&gt; exegol/utils/imgsync/entrypoint.sh
 - Adding exegol/utils/imgsync/spawn.sh -&gt; exegol/utils/imgsync/spawn.sh
 - Adding exegol-4.3.11.dist-info/RECORD -&gt; exegol-4.3.11.dist-info/RECORD
Successfully built exegol-4.3.11-py3-none-any.whl
Finished creating a wheel...
/build/exegol-4.3.11/dist /build/exegol-4.3.11
Unpacking to: unpacked/exegol-4.3.11...OK
Repacking wheel as ./exegol-4.3.11-py3-none-any.whl...OK
/build/exegol-4.3.11
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for exegol-4.3.11-py3-none-any.whl
  - requests~=2.32.3 not satisfied by version 2.33.1</pre>

openfreebuds
<pre> - Adding openfreebuds_qt/utils/icon/tray_factory.py -&gt; openfreebuds_qt/utils/icon/tray_factory.py
 - Adding openfreebuds_qt/utils/mpris/__init__.py -&gt; openfreebuds_qt/utils/mpris/__init__.py
 - Adding openfreebuds_qt/utils/mpris/service.py -&gt; openfreebuds_qt/utils/mpris/service.py
 - Adding openfreebuds_qt/utils/qt_utils.py -&gt; openfreebuds_qt/utils/qt_utils.py
 - Adding openfreebuds_qt/utils/report_tool.py -&gt; openfreebuds_qt/utils/report_tool.py
 - Adding openfreebuds_qt/utils/updater/__init__.py -&gt; openfreebuds_qt/utils/updater/__init__.py
 - Adding openfreebuds_qt/utils/updater/service.py -&gt; openfreebuds_qt/utils/updater/service.py
 - Adding openfreebuds_qt/version_info.py -&gt; openfreebuds_qt/version_info.py
 - Adding openfreebuds-0.17.1.dist-info/RECORD -&gt; openfreebuds-0.17.1.dist-info/RECORD
Successfully built openfreebuds-0.17.1-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/openfreebuds-0.17.1...OK
Repacking wheel as ./openfreebuds-0.17.1-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for openfreebuds-0.17.1-py3-none-any.whl
  - pillow&lt;12.0.0,&gt;=11.0.0 not satisfied by version 12.1.1</pre>

python312Packages.lerobot
<pre>adding &#x27;lerobot/utils/utils.py&#x27;
adding &#x27;lerobot/utils/visualization_utils.py&#x27;
adding &#x27;lerobot-0.4.0.dist-info/licenses/LICENSE&#x27;
adding &#x27;lerobot-0.4.0.dist-info/METADATA&#x27;
adding &#x27;lerobot-0.4.0.dist-info/WHEEL&#x27;
adding &#x27;lerobot-0.4.0.dist-info/entry_points.txt&#x27;
adding &#x27;lerobot-0.4.0.dist-info/top_level.txt&#x27;
adding &#x27;lerobot-0.4.0.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built lerobot-0.4.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/lerobot-0.4.0...OK
Repacking wheel as ./lerobot-0.4.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for lerobot-0.4.0-py3-none-any.whl
  - wandb&lt;0.22.0,&gt;=0.20.0 not satisfied by version 0.25.0</pre>

python312Packages.python-binance
<pre>ERROR tests/test_ids.py::test_coin_id_async - ValueError: The future belongs to a different loop than the one specified a...
ERROR tests/test_ids.py::test_spot_oco_id - ValueError: The future belongs to a different loop than the one specified a...
ERROR tests/test_ids.py::test_swap_batch_id_async - ValueError: The future belongs to a different loop than the one specified a...
ERROR tests/test_ids.py::test_coin_batch_id_async - ValueError: The future belongs to a different loop than the one specified a...
ERROR tests/test_init.py::test_version - ValueError: The future belongs to a different loop than the one specified a...
ERROR tests/test_init.py::test_client_import - ValueError: The future belongs to a different loop than the one specified a...
ERROR tests/test_init.py::test_async_client_import - ValueError: The future belongs to a different loop than the one specified a...
ERROR tests/test_init.py::test_depth_cache_imports - ValueError: The future belongs to a different loop than the one specified a...
ERROR tests/test_init.py::test_websocket_imports - ValueError: The future belongs to a different loop than the one specified a...
ERROR tests/test_init.py::test_websocket_utility_imports - ValueError: The future belongs to a different loop than the one specified a...
ERROR tests/test_streams_options.py::test_options_ticker - ValueError: The future belongs to a different loop than the one specified a...
ERROR tests/test_streams_options.py::test_options_ticker_by_expiration - ValueError: The future belongs to a different loop than the one specified a...
ERROR tests/test_streams_options.py::test_options_recent_trades - ValueError: The future belongs to a different loop than the one specified a...
ERROR tests/test_streams_options.py::test_options_kline - ValueError: The future belongs to a different loop than the one specified a...
ERROR tests/test_streams_options.py::test_options_depth - ValueError: The future belongs to a different loop than the one specified a...
ERROR tests/test_streams_options.py::test_options_multiplex - ValueError: The future belongs to a different loop than the one specified a...
ERROR tests/test_streams_options.py::test_options_open_interest - ValueError: The future belongs to a different loop than the one specified a...
ERROR tests/test_streams_options.py::test_options_mark_price - ValueError: The future belongs to a different loop than the one specified a...
ERROR tests/test_streams_options.py::test_options_index_price - ValueError: The future belongs to a different loop than the one specified a...
======== 9 failed, 42 passed, 4 skipped, 4 warnings, 51 errors in 2.69s ========</pre>

python313Packages.python-binance
<pre>ERROR tests/test_ids.py::test_coin_id_async - ValueError: The future belongs to a different loop than the one specified a...
ERROR tests/test_ids.py::test_spot_oco_id - ValueError: The future belongs to a different loop than the one specified a...
ERROR tests/test_ids.py::test_swap_batch_id_async - ValueError: The future belongs to a different loop than the one specified a...
ERROR tests/test_ids.py::test_coin_batch_id_async - ValueError: The future belongs to a different loop than the one specified a...
ERROR tests/test_init.py::test_version - ValueError: The future belongs to a different loop than the one specified a...
ERROR tests/test_init.py::test_client_import - ValueError: The future belongs to a different loop than the one specified a...
ERROR tests/test_init.py::test_async_client_import - ValueError: The future belongs to a different loop than the one specified a...
ERROR tests/test_init.py::test_depth_cache_imports - ValueError: The future belongs to a different loop than the one specified a...
ERROR tests/test_init.py::test_websocket_imports - ValueError: The future belongs to a different loop than the one specified a...
ERROR tests/test_init.py::test_websocket_utility_imports - ValueError: The future belongs to a different loop than the one specified a...
ERROR tests/test_streams_options.py::test_options_ticker - ValueError: The future belongs to a different loop than the one specified a...
ERROR tests/test_streams_options.py::test_options_ticker_by_expiration - ValueError: The future belongs to a different loop than the one specified a...
ERROR tests/test_streams_options.py::test_options_recent_trades - ValueError: The future belongs to a different loop than the one specified a...
ERROR tests/test_streams_options.py::test_options_kline - ValueError: The future belongs to a different loop than the one specified a...
ERROR tests/test_streams_options.py::test_options_depth - ValueError: The future belongs to a different loop than the one specified a...
ERROR tests/test_streams_options.py::test_options_multiplex - ValueError: The future belongs to a different loop than the one specified a...
ERROR tests/test_streams_options.py::test_options_open_interest - ValueError: The future belongs to a different loop than the one specified a...
ERROR tests/test_streams_options.py::test_options_mark_price - ValueError: The future belongs to a different loop than the one specified a...
ERROR tests/test_streams_options.py::test_options_index_price - ValueError: The future belongs to a different loop than the one specified a...
======== 9 failed, 42 passed, 4 skipped, 4 warnings, 51 errors in 4.55s ========</pre>

snowflake-cli
<pre>    Enter key length [2048]: 4096
    Enter output path [~/.ssh]: /build/tmp6s68duuv
  - Enter private key passphrase []:
  ?                             ---
  + Enter private key passphrase:
    {
        &quot;message&quot;: &quot;Setup completed.&quot;
    }
FAILED tests/auth/test_auth.py::test_setup_create_output_directory_with_proper_privileges - AssertionError: assert [+ received] == [- snapshot]
    &#x27;&#x27;&#x27;
    ...
    Enter key length [2048]: 4096
  - Enter private key passphrase []:
  + Enter private key passphrase:
    Setup completed.
    ...
    &#x27;&#x27;&#x27;
!!!!!!!!!!!!!!!!!!!!!!!!!! stopping after 24 failures !!!!!!!!!!!!!!!!!!!!!!!!!!
!!!!!!!!!!!! xdist.dsession.Interrupted: stopping after 10 failures !!!!!!!!!!!!
= 24 failed, 2114 passed, 19 skipped, 1 xfailed, 81568 warnings in 114.82s (0:01:54) =</pre>
