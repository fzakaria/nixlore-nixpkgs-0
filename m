From: "Bad3r" <Bad3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pandas-stubs: pin pytest to 9.0
Date: Mon, 27 Jul 2026 06:15:56 +0000
Message-ID: <545267.c5087923751@nixpkgs.nixlore.dev>
In-Reply-To: <545267@nixpkgs.nixlore.dev>
References: <545267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545267#issuecomment-5087923751
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`def992f`](https://github.com/Defelo/nixpkgs-review-gha/commit/def992fc38d6c7fc93598c8af7c0ab519b547460))

Command: `nixpkgs-review pr 545267`
Commit: [`0f00451ae0701aa51d0a9e3c013e11ab3a09b0cb`](https://github.com/NixOS/nixpkgs/commit/0f00451ae0701aa51d0a9e3c013e11ab3a09b0cb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0f00451ae0701aa51d0a9e3c013e11ab3a09b0cb..pull/545267/head))
Merge: [`aa10b9fcd86fb985531c81ffbe597b80b1866a89`](https://github.com/NixOS/nixpkgs/commit/aa10b9fcd86fb985531c81ffbe597b80b1866a89)

Logs: https://github.com/Bad3r/nixpkgs-review-gha/actions/runs/30239362834/attempts/1

---
### `x86_64-linux`

  :x: 11 packages failed to build:

- crewai
- python313Packages.clu
- python313Packages.crewai
- python313Packages.dm-sonnet
- python313Packages.mlcroissant
- python313Packages.pandantic
- python313Packages.pandera
- python313Packages.tensorflow-datasets
- python314Packages.crewai
- python314Packages.pandantic
- python314Packages.pandera

  :white_check_mark: 20 packages built:

- adscan
- alpaca
- contact
- convertx
- markitdown-mcp
- meshtastic
- python313Packages.layoutparser
- python313Packages.markitdown
- python313Packages.meshtastic
- python313Packages.pandas-stubs
- python313Packages.pdfplumber
- python313Packages.unstructured-inference
- python314Packages.layoutparser
- python314Packages.markitdown
- python314Packages.meshtastic
- python314Packages.pandas-stubs
- python314Packages.pdfplumber
- python314Packages.unstructured-inference
- tocpdf
- unstructured-api

---
### `aarch64-linux`

  :x: 9 packages failed to build:

- adscan
- crewai
- python313Packages.crewai
- python313Packages.mlcroissant
- python313Packages.pandantic
- python313Packages.pandera
- python314Packages.crewai
- python314Packages.pandantic
- python314Packages.pandera

  :white_check_mark: 16 packages built:

- alpaca
- contact
- convertx
- markitdown-mcp
- meshtastic
- python313Packages.layoutparser
- python313Packages.markitdown
- python313Packages.meshtastic
- python313Packages.pandas-stubs
- python313Packages.pdfplumber
- python314Packages.layoutparser
- python314Packages.markitdown
- python314Packages.meshtastic
- python314Packages.pandas-stubs
- python314Packages.pdfplumber
- tocpdf

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 5 packages failed to build:

- python313Packages.mlcroissant
- python313Packages.pandantic
- python313Packages.pandera
- python314Packages.pandantic
- python314Packages.pandera

  :white_check_mark: 13 packages built:

- markitdown-mcp
- python313Packages.layoutparser
- python313Packages.markitdown
- python313Packages.pandas-stubs
- python313Packages.pdfplumber
- python313Packages.unstructured-inference
- python314Packages.layoutparser
- python314Packages.markitdown
- python314Packages.pandas-stubs
- python314Packages.pdfplumber
- python314Packages.unstructured-inference
- tocpdf
- unstructured-api
