From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_27: 1.27.1 -> 1.27.2
Date: Thu, 08 Oct 2026 19:23:31 +0000
Message-ID: <571792.c6067381548@nixpkgs.nixlore.dev>
In-Reply-To: <571792@nixpkgs.nixlore.dev>
References: <571792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571792#issuecomment-6067381548
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Authelia failure is preexisting
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 571792 --skip-package go-mockery`
Commit: `4b4931b2f5d285574aa1fbdbbf58e6aab595d31c`

---
### `x86_64-linux`

  ❌ 5 packages failed to build:

- beszel
- authelia
- python313Packages.textacy
- python314Packages.textacy
- sesh

  ✅ 203 packages built:

- atlantis
- blowfish-tools
- circleci-cli
- coder
- croc
- crush
- dnscontrol
- ddev
- autobrr
- d2
- entire
- gh-dash
- evcc
- gh-enhance
- gh-f
- gh-contribs
- gh-signoff
- gh (github-cli)
- gh-gonest
- gitea-mcp-server
- ghui
- gh-notify
- gitea
- glance
- go-arch-lint
- go-hass-agent
- go_1_27 (go_latest)
- glab-tui
- gocron
- gogcli
- golangci-lint
- golangci-lint-langserver
- gopls
- gopodder
- govulncheck
- hugo
- immich-kiosk
- jjui
- gsd
- k0sctl
- kubernetes-polaris
- kuma
- kuma-cp (kumactl)
- kuma-dp
- kuma-experimental
- gitfetch
- matcha
- memos
- navidrome
- nerva
- ktailctl
- octorus
- omnictl
- openbao
- openbaoPlugins.auth-aws
- openbaoPlugins.auth-azure
- openbaoPlugins.auth-gcp
- openbaoPlugins.auth-github
- openbaoPlugins.database-mongodb
- openbaoPlugins.kms-alicloud
- openbaoPlugins.kms-aws
- openbaoPlugins.kms-azure
- openbaoPlugins.kms-gcp
- openbaoPlugins.kms-oci
- openbaoPlugins.kms-ovhcloud
- openbaoPlugins.kms-pkcs11
- openbaoPlugins.kms-tcloudpublic
- openbaoPlugins.secrets-aws
- openbaoPlugins.secrets-azure
- openbaoPlugins.secrets-consul
- openbaoPlugins.secrets-gcp
- openbaoPlugins.secrets-gcpkms
- openbaoPlugins.secrets-nomad
- opentofu
- go-away
- newelle
- pinact
- pocket-id
- pokego
- postfix-tlspol
- libretranslate
- owocr
- aider-chat-with-help
- aider-chat-full
- alpaca
- python313Packages.argos-translate-files
- python313Packages.kokoro
- python313Packages.argostranslate
- python313Packages.langchain-fireworks
- python313Packages.llama-cloud
- python313Packages.llama-index
- python313Packages.libretranslate
- python313Packages.llama-index-cli
- python313Packages.llama-index-embeddings-google-genai
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-embeddings-ollama
- python313Packages.llama-index-embeddings-openai
- python313Packages.llama-index-embeddings-openai-like
- python313Packages.llama-index-graph-stores-neo4j
- python313Packages.llama-index-graph-stores-neptune
- python313Packages.llama-index-legacy
- python313Packages.llama-index-llms-ollama
- python313Packages.llama-index-llms-openai
- python313Packages.llama-index-llms-openai-like
- python313Packages.llama-index-core
- python313Packages.llama-index-readers-database
- python313Packages.llama-index-node-parser-docling
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-json
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-twitter
- python313Packages.llama-index-readers-txtai
- python313Packages.llama-index-readers-weather
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-vector-stores-faiss
- python313Packages.llama-index-vector-stores-google
- python313Packages.llama-index-vector-stores-milvus
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.cltk
- python313Packages.llama-index-vector-stores-qdrant
- python313Packages.pysbd
- python313Packages.spacy
- python313Packages.spacy-curated-transformers
- python313Packages.llama-index-readers-docling
- python313Packages.spacy-loggers
- python313Packages.spacy-lookups-data
- python313Packages.spacy-transformers
- python313Packages.textnets
- python313Packages.translatehtml
- python313Packages.wandb
- python314Packages.argos-translate-files
- python314Packages.argostranslate
- python313Packages.torchtitan
- python314Packages.cltk
- python314Packages.fastai
- python314Packages.fireworks-ai
- python314Packages.k-diffusion
- python313Packages.fastai
- python314Packages.langchain-fireworks
- python314Packages.kokoro
- python314Packages.llama-index
- python314Packages.libretranslate
- python314Packages.llama-index-embeddings-google-genai
- python314Packages.llama-index-core
- python314Packages.llama-index-embeddings-huggingface
- python314Packages.llama-index-embeddings-openai
- python314Packages.llama-index-embeddings-openai-like
- python314Packages.llama-index-embeddings-ollama
- python314Packages.llama-index-graph-stores-neo4j
- python314Packages.llama-index-graph-stores-neptune
- python314Packages.llama-index-legacy
- python314Packages.llama-index-llms-openai
- python314Packages.llama-index-llms-ollama
- python314Packages.llama-index-llms-openai-like
- python314Packages.llama-index-readers-database
- python314Packages.llama-index-cli
- python314Packages.llama-index-node-parser-docling
- python314Packages.llama-index-readers-json
- python314Packages.llama-index-readers-file
- python314Packages.llama-index-readers-twitter
- python314Packages.llama-index-readers-txtai
- python314Packages.llama-index-readers-weather
- python313Packages.skrl
- python314Packages.llama-index-vector-stores-faiss
- python314Packages.llama-index-readers-s3
- python314Packages.llama-index-vector-stores-google
- python314Packages.llama-index-vector-stores-milvus
- python314Packages.llama-index-vector-stores-qdrant
- python314Packages.pysbd
- python314Packages.llama-index-vector-stores-postgres
- python314Packages.spacy
- python314Packages.spacy-curated-transformers
- python314Packages.llama-index-vector-stores-chroma
- python314Packages.spacy-loggers
- python314Packages.spacy-lookups-data
- python314Packages.llama-index-readers-docling
- python314Packages.spacy-transformers
- python314Packages.textnets
- python314Packages.translatehtml
- python314Packages.wandb
- python314Packages.torchtitan
- silo
- sshwifty
- qui
- telegraf
- tailcat
- terraform
- timoni
- python313Packages.fireworks-ai
- trayscale
- victorialogs
- victoriametrics
- vlagent
- vmagent
- wakapi
- xray
- ycmd
- vikunja
- python314Packages.skrl
- t3code
- python313Packages.k-diffusion
- tinygo
- paperless-ngx

---

beszel
<pre>panic: runtime error: invalid memory address or nil pointer dereference
[signal SIGSEGV: segmentation violation code=0x1 addr=0xb0 pc=0xdb265b]

goroutine 75269 [running]:
github.com/pocketbase/pocketbase/core.(*BaseApp).RecordQuery(0x31a911adbc08, {0x1fe0ef0?, 0x31a91177ac08?})
	/build/source/vendor/github.com/pocketbase/pocketbase/core/record_query.go:38 +0x7b
github.com/pocketbase/pocketbase/core.(*BaseApp).FindRecordById(0x31a911adbc08, {0x2116570?, 0x14f2580?}, {0x31a912124870, 0xf}, {0x0, 0x0, 0x31a912124880?})
	/build/source/vendor/github.com/pocketbase/pocketbase/core/record_query.go:223 +0xa5
github.com/henrygd/beszel/internal/alerts.(*AlertManager).setAlertTriggered(0x31a911a096e0, {{0x31a912124870, 0xf}, {0x31a912124890, 0xf}, {0x31a9121248a0, 0xf}, {0x31a912124880, 0x6}, 0x0, ...}, ...)
	/build/source/internal/alerts/alerts.go:341 +0x52
github.com/henrygd/beszel/internal/alerts.(*AlertManager).sendStatusAlert(0x31a911a096e0, {0x115345f, 0x4}, {0x31a912124760, 0xd}, {{0x31a912124870, 0xf}, {0x31a912124890, 0xf}, {0x31a9121248a0, ...}, ...})
	/build/source/internal/alerts/alerts_status.go:145 +0xbb
github.com/henrygd/beszel/internal/alerts.(*AlertManager).processPendingAlert(0x31a911a096e0, {0x31a912124870?, 0x31a911ec7040?})
	/build/source/internal/alerts/alerts_status.go:136 +0x257
github.com/henrygd/beszel/internal/alerts.(*AlertManager).schedulePendingStatusAlert.func1()
	/build/source/internal/alerts/alerts_status.go:76 +0x1f
created by time.goFunc
	/nix/store/s3i4lkb8m4cnijakqn8mb6rhp0qbaiyj-go-1.27.2/share/go/src/time/sleep.go:182 +0x2d
FAIL	github.com/henrygd/beszel/internal/alerts	250.874s
FAIL</pre>
