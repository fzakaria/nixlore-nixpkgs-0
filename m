From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.timm: 1.0.27 -> 1.0.28
Date: Tue, 14 Jul 2026 22:57:32 +0000
Message-ID: <540866.c4974791947@nixpkgs.nixlore.dev>
In-Reply-To: <540866@nixpkgs.nixlore.dev>
References: <540866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540866#issuecomment-4974791947
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 540866`
Commit: [`39401fc65d640e6a03235cd32f6fb1092a4cd494`](https://github.com/NixOS/nixpkgs/commit/39401fc65d640e6a03235cd32f6fb1092a4cd494) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/39401fc65d640e6a03235cd32f6fb1092a4cd494..pull/540866/head))
Merge: [`c70b026e3308922b3b63c721991ae813c5b30b44`](https://github.com/NixOS/nixpkgs/commit/c70b026e3308922b3b63c721991ae813c5b30b44)

Triggered by @NickCao (15247171)
Logs: https://github.com/NickCao/nixpkgs-review-gha/actions/runs/29361833608/attempts/1

---
### `x86_64-linux`
:fast_forward: 3 packages marked as broken and skipped:

- python313Packages.kserve
- python313Packages.torchrl
- python313Packages.vllm
:x: 15 packages failed to build:

- crewai (python314Packages.crewai)
- exegol
- python313Packages.clu
- python313Packages.crewai
- python313Packages.daft
- python313Packages.dm-sonnet
- python313Packages.mlcroissant
- python313Packages.pandantic
- python313Packages.pandera
- python313Packages.tensorflow-datasets
- python313Packages.txtai
- python314Packages.daft
- python314Packages.pandantic
- python314Packages.pandera
- python314Packages.txtai
:white_check_mark: 35 packages built:

- adscan
- alpaca
- contact
- convertx
- markitdown-mcp
- meshtastic
- python313Packages.effdet
- python313Packages.layoutparser
- python313Packages.markitdown
- python313Packages.meshtastic
- python313Packages.open-clip-torch
- python313Packages.pandas-stubs
- python313Packages.pdfplumber
- python313Packages.pyiceberg
- python313Packages.storage3
- python313Packages.supabase
- python313Packages.timm
- python313Packages.unsloth
- python313Packages.unstructured-inference
- python313Packages.xformers
- python314Packages.effdet
- python314Packages.layoutparser
- python314Packages.markitdown
- python314Packages.meshtastic
- python314Packages.open-clip-torch
- python314Packages.pandas-stubs
- python314Packages.pdfplumber
- python314Packages.pyiceberg
- python314Packages.storage3
- python314Packages.supabase
- python314Packages.timm
- python314Packages.unstructured-inference
- python314Packages.xformers
- tocpdf
- unstructured-api

---
### `aarch64-linux`
:fast_forward: 3 packages marked as broken and skipped:

- python313Packages.kserve
- python313Packages.torchrl
- python313Packages.vllm
:x: 13 packages failed to build:

- adscan
- crewai (python314Packages.crewai)
- exegol
- python313Packages.crewai
- python313Packages.daft
- python313Packages.mlcroissant
- python313Packages.pandantic
- python313Packages.pandera
- python313Packages.txtai
- python314Packages.daft
- python314Packages.pandantic
- python314Packages.pandera
- python314Packages.txtai
:white_check_mark: 30 packages built:

- alpaca
- contact
- convertx
- markitdown-mcp
- meshtastic
- python313Packages.effdet
- python313Packages.layoutparser
- python313Packages.markitdown
- python313Packages.meshtastic
- python313Packages.open-clip-torch
- python313Packages.pandas-stubs
- python313Packages.pdfplumber
- python313Packages.pyiceberg
- python313Packages.storage3
- python313Packages.supabase
- python313Packages.timm
- python313Packages.xformers
- python314Packages.effdet
- python314Packages.layoutparser
- python314Packages.markitdown
- python314Packages.meshtastic
- python314Packages.open-clip-torch
- python314Packages.pandas-stubs
- python314Packages.pdfplumber
- python314Packages.pyiceberg
- python314Packages.storage3
- python314Packages.supabase
- python314Packages.timm
- python314Packages.xformers
- tocpdf

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 5 packages failed to build:

- exegol
- python313Packages.pandantic
- python313Packages.pandera
- python314Packages.pandantic
- python314Packages.pandera
:white_check_mark: 25 packages built:

- markitdown-mcp
- python313Packages.effdet
- python313Packages.layoutparser
- python313Packages.markitdown
- python313Packages.open-clip-torch
- python313Packages.pandas-stubs
- python313Packages.pdfplumber
- python313Packages.pyiceberg
- python313Packages.storage3
- python313Packages.supabase
- python313Packages.timm
- python313Packages.unstructured-inference
- python314Packages.effdet
- python314Packages.layoutparser
- python314Packages.markitdown
- python314Packages.open-clip-torch
- python314Packages.pandas-stubs
- python314Packages.pdfplumber
- python314Packages.pyiceberg
- python314Packages.storage3
- python314Packages.supabase
- python314Packages.timm
- python314Packages.unstructured-inference
- tocpdf
- unstructured-api
