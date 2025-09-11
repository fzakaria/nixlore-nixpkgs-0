From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.gitpython: 3.1.44 -> 3.1.45
Date: Thu, 11 Sep 2025 19:52:24 +0000
Message-ID: <429023.c3282423998@nixpkgs.nixlore.dev>
In-Reply-To: <429023@nixpkgs.nixlore.dev>
References: <429023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429023#issuecomment-3282423998
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 429023`
Commit: `c26fd1288c8f1ddda5dc5d52ccd5a7c05022c8e1`

---
### `aarch64-darwin`

  :fast_forward: 25 packages marked as broken and skipped:

- apache-airflow
- apache-airflow.dist
- archivebox
- mathlibtools
- open-webui
- open-webui.dist
- private-gpt
- python312Packages.atopile
- python312Packages.atopile.dist
- python312Packages.llama-index-agent-openai
- python312Packages.llama-index-program-openai
- python312Packages.llama-index-question-gen-openai
- python312Packages.llama-index-vector-stores-postgres
- python312Packages.llama-index-vector-stores-postgres.dist
- python312Packages.mathlibtools
- python312Packages.private-gpt
- python313Packages.llama-index-agent-openai
- python313Packages.llama-index-program-openai
- python313Packages.llama-index-question-gen-openai
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.llama-index-vector-stores-postgres.dist
- python313Packages.mathlibtools
- python313Packages.private-gpt
- webmacs
- webmacs.dist

  :x: 24 packages failed to build:

- checkov
- checkov.dist
- dbx
- dbx.dist
- nbqa
- nbqa.dist
- python312Packages.binsync
- python312Packages.binsync.dist
- python312Packages.gdsfactory
- python312Packages.gdsfactory.dist
- python312Packages.git-dummy
- python312Packages.git-dummy.dist
- python312Packages.python-binance
- python312Packages.python-binance.dist
- python313Packages.binsync
- python313Packages.binsync.dist
- python313Packages.gdsfactory
- python313Packages.gdsfactory.dist
- python313Packages.git-dummy
- python313Packages.git-dummy.dist
- python313Packages.python-binance
- python313Packages.python-binance.dist
- snowflake-cli
- snowflake-cli.dist

  :white_check_mark: 676 packages built:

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
- ansible-doctor
- ansible-doctor.dist
- aws-sam-cli
- aws-sam-cli.dist
- awslimitchecker
- awslimitchecker.dist
- bandit (python313Packages.bandit)
- bandit.dist (python313Packages.bandit.dist)
- buku
- buku.dist
- cmake-format
- cmake-format.dist
- cmake-language-server
- cmake-language-server.dist
- codechecker
- codechecker.dist
- conan
- conan.dist
- cruft
- cruft.dist
- csvs-to-sqlite
- csvs-to-sqlite.dist
- devpi-client
- devpi-client.dist
- duplicity
- duplicity.dist
- duply
- dvc (python313Packages.dvc)
- dvc-with-remotes
- dvc-with-remotes.dist
- dvc.dist (python313Packages.dvc.dist)
- exegol
- exegol.dist
- fdroidserver
- fdroidserver.dist
- font-v (python313Packages.font-v)
- font-v.dist (python313Packages.font-v.dist)
- fontbakery (python313Packages.fontbakery)
- fontbakery.dist (python313Packages.fontbakery.dist)
- git-annex-remote-googledrive
- git-annex-remote-googledrive.dist
- git-privacy
- git-privacy.dist
- git-repo-updater
- git-repo-updater.dist
- git-up
- git-up.dist
- gruut (python313Packages.gruut)
- gruut.dist (python313Packages.gruut.dist)
- gup
- harlequin
- harlequin.dist
- home-assistant-cli
- home-assistant-cli.dist
- hydrus
- hydrus.doc
- invoice2data
- invoice2data.dist
- jetbrains-mono
- kas
- kas.dist
- kb
- kb.dist
- kolla
- kolla.dist
- lacus
- lacus.dist
- leanblueprint (python313Packages.leanblueprint)
- leanblueprint.dist (python313Packages.leanblueprint.dist)
- legit
- legit.dist
- luarocks-packages-updater
- luarocks-packages-updater.dist
- marge-bot
- marge-bot.dist
- mlflow-server
- mlflow-server.dist
- open-adventure
- opentimestamps-client
- opentimestamps-client.dist
- packj
- packj.dist
- parsedmarc
- parsedmarc.dist
- prefect
- prefect.dist
- pylint (python313Packages.pylint)
- pylint.dist (python313Packages.pylint.dist)
- python312Packages.aio-georss-client
- python312Packages.aio-georss-client.dist
- python312Packages.aio-georss-gdacs
- python312Packages.aio-georss-gdacs.dist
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
- python312Packages.canonical-sphinx-extensions
- python312Packages.canonical-sphinx-extensions.dist
- python312Packages.cccolutils
- python312Packages.cccolutils.dist
- python312Packages.cmake-build-extension
- python312Packages.cmake-build-extension.dist
- python312Packages.colbert-ai
- python312Packages.colbert-ai.dist
- python312Packages.dalle-mini
- python312Packages.dalle-mini.dist
- python312Packages.dateparser
- python312Packages.dateparser.dist
- python312Packages.diff-cover
- python312Packages.diff-cover.dist
- python312Packages.dvc
- python312Packages.dvc-hdfs
- python312Packages.dvc-hdfs.dist
- python312Packages.dvc-studio-client
- python312Packages.dvc-studio-client.dist
- python312Packages.dvc.dist
- python312Packages.dvclive
- python312Packages.dvclive.dist
- python312Packages.fastai
- python312Packages.fastai.dist
- python312Packages.font-v
- python312Packages.font-v.dist
- python312Packages.fontbakery
- python312Packages.fontbakery.dist
- python312Packages.georss-client
- python312Packages.georss-client.dist
- python312Packages.georss-generic-client
- python312Packages.georss-generic-client.dist
- python312Packages.georss-ign-sismologia-client
- python312Packages.georss-ign-sismologia-client.dist
- python312Packages.georss-ingv-centro-nazionale-terremoti-client
- python312Packages.georss-ingv-centro-nazionale-terremoti-client.dist
- python312Packages.georss-nrcan-earthquakes-client
- python312Packages.georss-nrcan-earthquakes-client.dist
- python312Packages.georss-qld-bushfire-alert-client
- python312Packages.georss-qld-bushfire-alert-client.dist
- python312Packages.georss-tfs-incidents-client
- python312Packages.georss-tfs-incidents-client.dist
- python312Packages.georss-wa-dfes-client
- python312Packages.georss-wa-dfes-client.dist
- python312Packages.getjump
- python312Packages.getjump.dist
- python312Packages.gftools
- python312Packages.gftools.dist
- python312Packages.git-sweep
- python312Packages.git-sweep.dist
- python312Packages.gitpython
- python312Packages.gitpython.dist
- python312Packages.gruut
- python312Packages.gruut.dist
- python312Packages.gto
- python312Packages.gto.dist
- python312Packages.htmldate
- python312Packages.htmldate.dist
- python312Packages.iplotx
- python312Packages.iplotx.dist
- python312Packages.jupyterlab-git
- python312Packages.jupyterlab-git.dist
- python312Packages.k-diffusion
- python312Packages.k-diffusion.dist
- python312Packages.kfactory
- python312Packages.kfactory.dist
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
- python312Packages.llama-index-vector-stores-qdrant
- python312Packages.llama-index-vector-stores-qdrant.dist
- python312Packages.llama-index.dist
- python312Packages.llama-parse
- python312Packages.llama-parse.dist
- python312Packages.maya
- python312Packages.maya.dist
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
- python312Packages.nbdime
- python312Packages.nbdime.dist
- python312Packages.notobuilder
- python312Packages.notobuilder.dist
- python312Packages.oca-port
- python312Packages.oca-port.dist
- python312Packages.opentimestamps
- python312Packages.opentimestamps.dist
- python312Packages.pipdeptree
- python312Packages.pipdeptree.dist
- python312Packages.playwrightcapture
- python312Packages.playwrightcapture.dist
- python312Packages.prometheus-api-client
- python312Packages.prometheus-api-client.dist
- python312Packages.pyexploitdb
- python312Packages.pyexploitdb.dist
- python312Packages.pygount
- python312Packages.pygount.dist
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
- python312Packages.pypitoken
- python312Packages.pypitoken.dist
- python312Packages.pyside6-qtads
- python312Packages.pyside6-qtads.dist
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
- python312Packages.setuptools-lint
- python312Packages.setuptools-lint.dist
- python312Packages.skops
- python312Packages.skops.dist
- python312Packages.skrl
- python312Packages.skrl.dist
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
- python312Packages.sphinx-markdown-builder
- python312Packages.sphinx-markdown-builder.dist
- python312Packages.spsdk
- python312Packages.spsdk.dist
- python312Packages.sqlfmt
- python312Packages.sqlfmt.dist
- python312Packages.streamlit
- python312Packages.streamlit.dist
- python312Packages.stytra
- python312Packages.stytra.dist
- python312Packages.tern
- python312Packages.tern.dist
- python312Packages.textacy
- python312Packages.textacy.dist
- python312Packages.textnets
- python312Packages.textnets.dist
- python312Packages.trafilatura
- python312Packages.trafilatura.dist
- python312Packages.uiprotect
- python312Packages.uiprotect.dist
- python312Packages.uv-dynamic-versioning
- python312Packages.uv-dynamic-versioning.dist
- python312Packages.versionfinder
- python312Packages.versionfinder.dist
- python312Packages.wandb
- python312Packages.wandb.dist
- python312Packages.wktutils
- python312Packages.wktutils.dist
- python313Packages.aio-georss-client
- python313Packages.aio-georss-client.dist
- python313Packages.aio-georss-gdacs
- python313Packages.aio-georss-gdacs.dist
- python313Packages.asf-search
- python313Packages.asf-search.dist
- python313Packages.canonical-sphinx-extensions
- python313Packages.canonical-sphinx-extensions.dist
- python313Packages.cccolutils
- python313Packages.cccolutils.dist
- python313Packages.cmake-build-extension
- python313Packages.cmake-build-extension.dist
- python313Packages.colbert-ai
- python313Packages.colbert-ai.dist
- python313Packages.dateparser
- python313Packages.dateparser.dist
- python313Packages.diff-cover
- python313Packages.diff-cover.dist
- python313Packages.dvc-hdfs
- python313Packages.dvc-hdfs.dist
- python313Packages.dvc-studio-client
- python313Packages.dvc-studio-client.dist
- python313Packages.dvclive
- python313Packages.dvclive.dist
- python313Packages.fastai
- python313Packages.fastai.dist
- python313Packages.georss-client
- python313Packages.georss-client.dist
- python313Packages.georss-generic-client
- python313Packages.georss-generic-client.dist
- python313Packages.georss-ign-sismologia-client
- python313Packages.georss-ign-sismologia-client.dist
- python313Packages.georss-ingv-centro-nazionale-terremoti-client
- python313Packages.georss-ingv-centro-nazionale-terremoti-client.dist
- python313Packages.georss-nrcan-earthquakes-client
- python313Packages.georss-nrcan-earthquakes-client.dist
- python313Packages.georss-qld-bushfire-alert-client
- python313Packages.georss-qld-bushfire-alert-client.dist
- python313Packages.georss-tfs-incidents-client
- python313Packages.georss-tfs-incidents-client.dist
- python313Packages.georss-wa-dfes-client
- python313Packages.georss-wa-dfes-client.dist
- python313Packages.getjump
- python313Packages.getjump.dist
- python313Packages.gftools
- python313Packages.gftools.dist
- python313Packages.git-sweep
- python313Packages.git-sweep.dist
- python313Packages.gitpython
- python313Packages.gitpython.dist
- python313Packages.gto
- python313Packages.gto.dist
- python313Packages.htmldate
- python313Packages.htmldate.dist
- python313Packages.iplotx
- python313Packages.iplotx.dist
- python313Packages.jupyterlab-git
- python313Packages.jupyterlab-git.dist
- python313Packages.k-diffusion
- python313Packages.k-diffusion.dist
- python313Packages.kfactory
- python313Packages.kfactory.dist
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
- python313Packages.llama-index-vector-stores-qdrant
- python313Packages.llama-index-vector-stores-qdrant.dist
- python313Packages.llama-index.dist
- python313Packages.llama-parse
- python313Packages.llama-parse.dist
- python313Packages.maya
- python313Packages.maya.dist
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
- python313Packages.nbdime
- python313Packages.nbdime.dist
- python313Packages.notobuilder
- python313Packages.notobuilder.dist
- python313Packages.oca-port
- python313Packages.oca-port.dist
- python313Packages.opentimestamps
- python313Packages.opentimestamps.dist
- python313Packages.pipdeptree
- python313Packages.pipdeptree.dist
- python313Packages.playwrightcapture
- python313Packages.playwrightcapture.dist
- python313Packages.prometheus-api-client
- python313Packages.prometheus-api-client.dist
- python313Packages.pyexploitdb
- python313Packages.pyexploitdb.dist
- python313Packages.pygount
- python313Packages.pygount.dist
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
- python313Packages.pypitoken
- python313Packages.pypitoken.dist
- python313Packages.pyside6-qtads
- python313Packages.pyside6-qtads.dist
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
- python313Packages.setuptools-lint
- python313Packages.setuptools-lint.dist
- python313Packages.skops
- python313Packages.skops.dist
- python313Packages.skrl
- python313Packages.skrl.dist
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
- python313Packages.sphinx-markdown-builder
- python313Packages.sphinx-markdown-builder.dist
- python313Packages.spsdk
- python313Packages.spsdk.dist
- python313Packages.sqlfmt
- python313Packages.sqlfmt.dist
- streamlit (python313Packages.streamlit)
- streamlit.dist (python313Packages.streamlit.dist)
- python313Packages.stytra
- python313Packages.stytra.dist
- python313Packages.tern
- python313Packages.tern.dist
- python313Packages.textacy
- python313Packages.textacy.dist
- python313Packages.trafilatura
- python313Packages.trafilatura.dist
- python313Packages.uiprotect
- python313Packages.uiprotect.dist
- python313Packages.uv-dynamic-versioning
- python313Packages.uv-dynamic-versioning.dist
- python313Packages.versionfinder
- python313Packages.versionfinder.dist
- python313Packages.wandb
- python313Packages.wandb.dist
- python313Packages.wktutils
- python313Packages.wktutils.dist
- ranger
- ranger.dist
- seagoat
- seagoat.dist
- sqlfluff
- sqlfluff.dist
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
- tuir
- tuir.dist
- undertime
- undertime.dist
- unifi-protect-backup
- unifi-protect-backup.dist
- uv-sort
- uv-sort.dist
- vimPluginsUpdater
- vunnel
- vunnel.dist
- zeek

---

Error logs: `aarch64-darwin`

dbx
<pre>
            res = invoke_cli_runner(
                [&quot;workspace&quot;, &quot;-s&quot;, tempdir, &quot;-d&quot;, &quot;the-repo&quot;, &quot;-u&quot;, &quot;me&quot;, &quot;-i&quot;, &quot;foo&quot;], expected_error=True
            )

            assert mock_main_loop.call_count == 0
            assert mock_get_config.call_count == 1
            assert mock_get_user_name.call_count == 0

&gt;           assert &quot;does not exist&quot; in res.output
E           assert &#x27;does not exist&#x27; in &quot;[dbx][2025-09-11 19:05:56.859] Syncing from /nix/var/nix/builds/nix-build-dbx-0.8.19.drv-0/b/tmp76i2hc3f\nUsage: root workspace [OPTIONS]\nTry &#x27;root workspace --help&#x27; for help.\n╭─ Error ──────────────────────────────────────────────────────────────────────╮\n│ Path /nix/var/nix/builds/nix-build-dbx-0.8.19.drv-0/b/tmp76i2hc3f/foo does   │\n│ not exist                                                                    │\n╰──────────────────────────────────────────────────────────────────────────────╯\n&quot;
E            +  where &quot;[dbx][2025-09-11 19:05:56.859] Syncing from /nix/var/nix/builds/nix-build-dbx-0.8.19.drv-0/b/tmp76i2hc3f\nUsage: root workspace [OPTIONS]\nTry &#x27;root workspace --help&#x27; for help.\n╭─ Error ──────────────────────────────────────────────────────────────────────╮\n│ Path /nix/var/nix/builds/nix-build-dbx-0.8.19.drv-0/b/tmp76i2hc3f/foo does   │\n│ not exist                                                                    │\n╰──────────────────────────────────────────────────────────────────────────────╯\n&quot; = &lt;Result SystemExit(2)&gt;.output

tests/unit/sync/test_commands.py:870: AssertionError
------------------------------ Captured log call -------------------------------
INFO     root:conftest.py:20 Expected exception in the cli runner: 2
=========================== short test summary info ============================
FAILED tests/unit/sync/test_commands.py::test_repo_include_dir_not_exists - assert &#x27;does not exist&#x27; in &quot;[dbx][2025-09-11 19:05:56.458] Syncing from /ni...
FAILED tests/unit/sync/test_commands.py::test_workspace_include_dir_not_exists - assert &#x27;does not exist&#x27; in &quot;[dbx][2025-09-11 19:05:56.859] Syncing from /ni...
=================== 2 failed, 408 passed in 73.41s (0:01:13) ===================</pre>

nbqa
<pre>            f&quot;{expected_path_2}:cell_1:5:8: F401 [*] `nbqa` imported but unused\n&quot;
        )
&gt;       assert &quot;\n&quot;.join(sorted(out.replace(&quot;\r\n&quot;, &quot;\n&quot;).splitlines())) == &quot;\n&quot;.join(
            sorted(expected_out.splitlines())
        )
E       AssertionError: assert &#x27;&#x27; == &#x27;tests/data/n...ed but unused&#x27;
E
E         - tests/data/notebook_for_testing.ipynb:cell_1:1:8: F401 [*] `os` imported but unused
E         - tests/data/notebook_for_testing.ipynb:cell_1:3:8: F401 [*] `glob` imported but unused
E         - tests/data/notebook_for_testing.ipynb:cell_1:5:8: F401 [*] `nbqa` imported but unused
E         - tests/data/notebook_for_testing.ipynb:cell_4:1:1: E402 Module level import not at top of file
E         - tests/data/notebook_for_testing.ipynb:cell_4:1:20: F401 [*] `random.randint` imported but unused[90...
E
E         ...Full output truncated (9 lines hidden), use &#x27;-vv&#x27; to show

tests/tools/test_ruff_works.py:73: AssertionError
=========================== short test summary info ============================
FAILED tests/tools/test_ruff_works.py::test_ruff_works[/nix/var/nix/builds/nix-build-nbqa-1.9.1.drv-0/b/source/tests/data/notebook_for_testing.ipynb-/nix/var/nix/builds/nix-build-nbqa-1.9.1.drv-0/b/source/tests/data/notebook_for_testing_copy.ipynb-/nix/var/nix/builds/nix-build-nbqa-1.9.1.drv-0/b/source/tests/data/notebook_starting_with_md.ipynb] - AssertionError: assert &#x27;&#x27; == &#x27;tests/data/n...ed but unused&#x27;
FAILED tests/tools/test_ruff_works.py::test_ruff_works[tests/data/notebook_for_testing.ipynb-tests/data/notebook_for_testing_copy.ipynb-tests/data/notebook_starting_with_md.ipynb] - AssertionError: assert &#x27;&#x27; == &#x27;tests/data/n...ed but unused&#x27;
=========== 2 failed, 99 passed, 3 skipped, 14 deselected in 34.11s ============</pre>

python312Packages.gdsfactory
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built gdsfactory-9.12.0-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/builds/nix-build-python3.12-gdsfactory-9.12.0.drv-0/b/source/dist /nix/var/nix/builds/nix-build-python3.12-gdsfactory-9.12.0.drv-0/b/source
Unpacking to: unpacked/gdsfactory-9.12.0...OK
Repacking wheel as ./gdsfactory-9.12.0-py3-none-any.whl...OK
/nix/var/nix/builds/nix-build-python3.12-gdsfactory-9.12.0.drv-0/b/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for gdsfactory-9.12.0-py3-none-any.whl
  - kfactory&lt;1.11,&gt;=1.10.1 not satisfied by version 1.12.1</pre>

python312Packages.git-dummy
<pre>│                                                                              │
│ /nix/store/pq5dqc76prwbm0v2vz49976d5k7knc8v-python3.12-shellingham-1.5.4/lib │
│ /python3.12/site-packages/shellingham/posix/ps.py:20 in iter_process_parents │
│                                                                              │
│   17 │   except OSError as e:  # Python 2-compatible FileNotFoundError.      │
│   18 │   │   if e.errno != errno.ENOENT:                                     │
│   19 │   │   │   raise                                                       │
│ ❱ 20 │   │   raise PsNotAvailable(&quot;ps not found&quot;)                            │
│   21 │   except subprocess.CalledProcessError as e:                          │
│   22 │   │   # `ps` can return 1 if the process list is completely empty.    │
│   23 │   │   # (sarugaku/shellingham#15)                                     │
│                                                                              │
│ ╭─────────────────────────────── locals ────────────────────────────────╮    │
│ │       cmd = [&#x27;ps&#x27;, &#x27;-ww&#x27;, &#x27;-o&#x27;, &#x27;pid=&#x27;, &#x27;-o&#x27;, &#x27;ppid=&#x27;, &#x27;-o&#x27;, &#x27;args=&#x27;] │    │
│ │ max_depth = 10                                                        │    │
│ │       pid = &#x27;79703&#x27;                                                   │    │
│ ╰───────────────────────────────────────────────────────────────────────╯    │
╰──────────────────────────────────────────────────────────────────────────────╯
PsNotAvailable: ps not found
ERROR: installShellCompletion: installShellCompletion: installed shell completion file `/nix/store/vf4ybmnnnq1vdb1qfsb8cqssnvv6q2r0-python3.12-git-dummy-0.1.2/share/bash-completion/completions/git-dummy.bash&#x27; does not exist or has zero size</pre>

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
======== 9 failed, 42 passed, 4 skipped, 4 warnings, 51 errors in 3.60s ========</pre>

python313Packages.gdsfactory
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built gdsfactory-9.12.0-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/builds/nix-build-python3.13-gdsfactory-9.12.0.drv-0/b/source/dist /nix/var/nix/builds/nix-build-python3.13-gdsfactory-9.12.0.drv-0/b/source
Unpacking to: unpacked/gdsfactory-9.12.0...OK
Repacking wheel as ./gdsfactory-9.12.0-py3-none-any.whl...OK
/nix/var/nix/builds/nix-build-python3.13-gdsfactory-9.12.0.drv-0/b/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for gdsfactory-9.12.0-py3-none-any.whl
  - kfactory&lt;1.11,&gt;=1.10.1 not satisfied by version 1.12.1</pre>

python313Packages.git-dummy
<pre>│                                                                              │
│ /nix/store/xjx9kmpd1j6mn1qb3nrqfbjswzxc1r4q-python3.13-shellingham-1.5.4/lib │
│ /python3.13/site-packages/shellingham/posix/ps.py:20 in iter_process_parents │
│                                                                              │
│   17 │   except OSError as e:  # Python 2-compatible FileNotFoundError.      │
│   18 │   │   if e.errno != errno.ENOENT:                                     │
│   19 │   │   │   raise                                                       │
│ ❱ 20 │   │   raise PsNotAvailable(&quot;ps not found&quot;)                            │
│   21 │   except subprocess.CalledProcessError as e:                          │
│   22 │   │   # `ps` can return 1 if the process list is completely empty.    │
│   23 │   │   # (sarugaku/shellingham#15)                                     │
│                                                                              │
│ ╭─────────────────────────────── locals ────────────────────────────────╮    │
│ │       cmd = [&#x27;ps&#x27;, &#x27;-ww&#x27;, &#x27;-o&#x27;, &#x27;pid=&#x27;, &#x27;-o&#x27;, &#x27;ppid=&#x27;, &#x27;-o&#x27;, &#x27;args=&#x27;] │    │
│ │ max_depth = 10                                                        │    │
│ │       pid = &#x27;78503&#x27;                                                   │    │
│ ╰───────────────────────────────────────────────────────────────────────╯    │
╰──────────────────────────────────────────────────────────────────────────────╯
PsNotAvailable: ps not found
ERROR: installShellCompletion: installShellCompletion: installed shell completion file `/nix/store/48dz0dhj12dmf64lsllacjayn5p8phg1-python3.13-git-dummy-0.1.2/share/bash-completion/completions/git-dummy.bash&#x27; does not exist or has zero size</pre>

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
======== 9 failed, 42 passed, 4 skipped, 7 warnings, 51 errors in 4.72s ========</pre>

snowflake-cli
<pre>tests/project/test_project_schemas.py::test_project_schema_is_updated_correctly_from_dict
tests/project/test_project_schemas.py::test_if_model_is_updated_correctly_from_dict
tests/project/test_project_schemas.py::test_if_model_is_updated_correctly_from_dict
tests/project/test_project_schemas.py::test_nested_fields_update
  /nix/store/76qwh5px26qbh41sfx0v0dixd0vi63kv-snowflake-cli-3.11.0/lib/python3.13/site-packages/snowflake/cli/api/project/schemas/updatable_model.py:178: PydanticDeprecatedSince211: Accessing the &#x27;model_fields&#x27; attribute on the instance is deprecated. Instead, you should access this attribute from the model class. Deprecated in Pydantic V2.11 to be removed in V3.0.
    if field in self.model_fields.keys():

tests/snowpark/test_artifacts.py::test_build_and_deploy_with_artifacts[artifacts5-local_path5-/source/]
  /nix/store/i8r431v9g2hwh9g0kkp2lrgd426szgnq-python3-3.13.7/lib/python3.13/zipfile/__init__.py:1642: UserWarning: Duplicate name: &#x27;dir/dir_app.py&#x27;
    return self._open_to_write(zinfo, force_zip64=force_zip64)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/sql/test_statement_reader.py::test_source_missing_url - SystemExit: 1
ERROR tests/sql/test_statement_reader.py::test_parse_source_invalid_url - SystemExit: 1
ERROR tests/sql/test_statement_reader.py::test_mixed_recursion - SystemExit: 1
ERROR tests/sql/test_statement_reader.py::test_parse_source_url - SystemExit: 1
ERROR tests/sql/test_statement_reader.py::test_recursion_from_url - SystemExit: 1
!!!!!!!!!!!! xdist.dsession.Interrupted: stopping after 10 failures !!!!!!!!!!!!
==== 3960 passed, 3 skipped, 100572 warnings, 5 errors in 110.00s (0:01:49) ====</pre>
