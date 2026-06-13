From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.types-urllib3: migrate to pyproject, enable __structuredAttrs, use finalAttrs
Date: Sat, 13 Jun 2026 17:07:19 +0000
Message-ID: <530727.r4491739626@nixpkgs.nixlore.dev>
In-Reply-To: <530727@nixpkgs.nixlore.dev>
References: <530727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530727#pullrequestreview-4491739626
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 530727`
Commit: `7d9c064e5ef036d49f6f3f46d7484addcffc331c`

---
### `x86_64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- local-ai
- python313Packages.fairseq
- python314Packages.fairseq

  :x: 1 package failed to build:

- python314Packages.swh-export

  :white_check_mark: 174 packages built:

- adscan
- aider-chat-full
- aider-chat-with-help
- alpaca
- apache-airflow
- calibre
- capa (python313Packages.capa)
- cgt-calc
- convertx
- cwltool
- echidna
- gpt-cli
- lacus
- markitdown-mcp
- newelle
- open-webui
- pacu
- piper-tts
- python-matter-server
- python313Packages.cohere
- python313Packages.cwl-upgrader
- python313Packages.cwl-utils
- python313Packages.daft
- python313Packages.djangorestframework-stubs
- python313Packages.encodec
- python313Packages.executorch
- python313Packages.fastmri
- python313Packages.finetuning-scheduler
- python313Packages.gluonts
- python313Packages.home-assistant-chip-clusters
- python313Packages.home-assistant-chip-core
- python313Packages.home-assistant-chip-wheels
- python313Packages.jsonargparse
- python313Packages.lacuscore
- python313Packages.langchain-huggingface
- python313Packages.lida
- python313Packages.lightning
- python313Packages.lightning-utilities
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llm-command-r
- python313Packages.llm-sentence-transformers
- python313Packages.llmx
- python313Packages.manifest-ml
- python313Packages.markitdown
- python313Packages.matter-python-client
- python313Packages.openai-agents
- python313Packages.pyannote-audio
- python313Packages.pyarr
- python313Packages.pypasser
- python313Packages.pytest-docker
- python313Packages.python-matter-server
- python313Packages.pytorch-lightning
- python313Packages.retryhttp
- python313Packages.schema-salad
- python313Packages.sentence-transformers
- slither-analyzer (python313Packages.slither-analyzer)
- python313Packages.speechbrain
- python313Packages.speechrecognition
- python313Packages.swh-auth
- python313Packages.swh-core
- python313Packages.swh-export
- python313Packages.swh-journal
- python313Packages.swh-objstorage
- python313Packages.swh-scanner
- python313Packages.swh-scheduler
- python313Packages.swh-storage
- python313Packages.swh-web-client
- python313Packages.tabcmd
- python313Packages.tami4edgeapi
- python313Packages.torch-audiomentations
- python313Packages.torch-pitch-shift
- python313Packages.torchaudio
- python313Packages.torchcrepe
- python313Packages.torchmd-net
- python313Packages.torchmetrics
- python313Packages.txtai
- python313Packages.types-requests
- python313Packages.types-tqdm
- python313Packages.types-urllib3
- python313Packages.unstructured-api-tools
- python313Packages.web3
- whisperx (python313Packages.whisperx)
- python314Packages.capa
- python314Packages.cohere
- python314Packages.cwl-upgrader
- python314Packages.cwl-utils
- python314Packages.djangorestframework-stubs
- python314Packages.encodec
- python314Packages.fastmri
- python314Packages.finetuning-scheduler
- python314Packages.home-assistant-chip-clusters
- python314Packages.home-assistant-chip-core
- python314Packages.home-assistant-chip-wheels
- python314Packages.jsonargparse
- python314Packages.lacuscore
- python314Packages.langchain-huggingface
- python314Packages.lida
- python314Packages.lightning
- python314Packages.lightning-utilities
- python314Packages.llm-command-r
- python314Packages.llm-sentence-transformers
- python314Packages.llmx
- python314Packages.manifest-ml
- python314Packages.markitdown
- python314Packages.matter-python-client
- python314Packages.openai-agents
- python314Packages.pyannote-audio
- python314Packages.pyarr
- python314Packages.pypasser
- python314Packages.pytest-docker
- python314Packages.python-matter-server
- python314Packages.pytorch-lightning
- python314Packages.retryhttp
- python314Packages.schema-salad
- python314Packages.sentence-transformers
- python314Packages.speechbrain
- python314Packages.speechrecognition
- python314Packages.swh-auth
- python314Packages.swh-core
- python314Packages.swh-journal
- python314Packages.swh-objstorage
- python314Packages.swh-scanner
- python314Packages.swh-scheduler
- python314Packages.swh-storage
- python314Packages.swh-web-client
- python314Packages.tabcmd
- python314Packages.tami4edgeapi
- python314Packages.torch-audiomentations
- python314Packages.torch-pitch-shift
- python314Packages.torchaudio
- python314Packages.torchcrepe
- python314Packages.torchmd-net
- python314Packages.torchmetrics
- python314Packages.txtai
- python314Packages.types-requests
- python314Packages.types-tqdm
- python314Packages.types-urllib3
- python314Packages.unstructured-api-tools
- python314Packages.whisperx
- runoff
- swh
- tests.home-assistant-components.alexa
- tests.home-assistant-components.august
- tests.home-assistant-components.automation
- tests.home-assistant-components.cast
- tests.home-assistant-components.cloud
- tests.home-assistant-components.default_config
- tests.home-assistant-components.google_assistant
- tests.home-assistant-components.http
- tests.home-assistant-components.loqed
- tests.home-assistant-components.matter
- tests.home-assistant-components.miele
- tests.home-assistant-components.mobile_app
- tests.home-assistant-components.netatmo
- tests.home-assistant-components.onedrive
- tests.home-assistant-components.onedrive_for_business
- tests.home-assistant-components.overseerr
- tests.home-assistant-components.owntracks
- tests.home-assistant-components.plaato
- tests.home-assistant-components.rachio
- tests.home-assistant-components.script
- tests.home-assistant-components.tami4
- tests.home-assistant-components.toon
- tests.home-assistant-components.watts
- tests.home-assistant-components.withings
- tests.home-assistant-components.yale
- tests.home-assistant-components.yolink
- trezorctl
- tts
- unbook
- vectorcode
- vimPlugins.vectorcode-nvim
- whisper-ctranslate2
- wyoming-piper

---

python314Packages.swh-export
<pre>Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Setting SETUPTOOLS_SCM_PRETEND_VERSION to 1.11.7
Including all tracked files automatically
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...

Traceback (most recent call last):
  File &quot;/nix/store/91insdcxgjldd15qhiahnkkddn4ahzvd-python3.14-pyproject-hooks-1.2.0/lib/python3.14/site-packages/pyproject_hooks/_impl.py&quot;, line 402, in _call_hook
    raise BackendUnavailable(
    ...&lt;4 lines&gt;...
    )
pyproject_hooks._impl.BackendUnavailable: Cannot import &#x27;setuptools.build_meta&#x27;

ERROR Backend &#x27;setuptools.build_meta&#x27; is not available.</pre>

Reviewed-by: MiniHarinn <MiniHarinn@users.noreply.github.com>
