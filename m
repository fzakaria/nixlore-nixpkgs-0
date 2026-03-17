From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.pymupdf: 1.27.1 -> 1.27.2
Date: Tue, 17 Mar 2026 14:31:05 +0000
Message-ID: <500690.c4075418069@nixpkgs.nixlore.dev>
In-Reply-To: <500690@nixpkgs.nixlore.dev>
References: <500690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500690#issuecomment-4075418069
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 500690`
Commit: [`cba8e89065401e9786aa66507f1ad5dd2ab3b97c`](https://github.com/NixOS/nixpkgs/commit/cba8e89065401e9786aa66507f1ad5dd2ab3b97c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cba8e89065401e9786aa66507f1ad5dd2ab3b97c..pull/500690/head))
Merge: [`000c7ea17b36be53564336936f44d68daa99c063`](https://github.com/NixOS/nixpkgs/commit/000c7ea17b36be53564336936f44d68daa99c063)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/23189587331

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- termpdfpy
- termpdfpy.dist

  :white_check_mark: 54 packages built:

- babeldoc
- babeldoc.dist
- browsr
- browsr.dist
- cardimpose (python313Packages.cardimpose)
- cardimpose.dist (python313Packages.cardimpose.dist)
- censor
- kcc
- kcc.dist
- libretranslate (python313Packages.libretranslate)
- libretranslate.dist (python313Packages.libretranslate.dist)
- lue
- lue.dist
- mcomix
- mcomix.dist
- newelle
- plakativ
- plakativ.dist
- python313Packages.argos-translate-files
- python313Packages.argos-translate-files.dist
- python313Packages.llama-index
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-file.dist
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-s3.dist
- python313Packages.llama-index.dist
- python313Packages.llm-pdf-to-images
- python313Packages.llm-pdf-to-images.dist
- python313Packages.paddleocr
- python313Packages.paddleocr.dist
- python313Packages.pdf2docx
- python313Packages.pdf2docx.dist
- python313Packages.pymupdf
- python313Packages.pymupdf.dist
- python313Packages.pymupdf4llm
- python313Packages.pymupdf4llm.dist
- python313Packages.pytikz-allefeld
- python313Packages.pytikz-allefeld.dist
- python313Packages.svgdigitizer
- python313Packages.svgdigitizer.dist
- python314Packages.cardimpose
- python314Packages.cardimpose.dist
- python314Packages.llm-pdf-to-images
- python314Packages.llm-pdf-to-images.dist
- python314Packages.pdf2docx
- python314Packages.pdf2docx.dist
- python314Packages.pymupdf
- python314Packages.pymupdf.dist
- python314Packages.pymupdf4llm
- python314Packages.pymupdf4llm.dist
- python314Packages.pytikz-allefeld
- python314Packages.pytikz-allefeld.dist
- typ2docx
- typ2docx.dist

---
### `aarch64-linux`

  :x: 6 packages failed to build:

- libretranslate (python313Packages.libretranslate)
- libretranslate.dist (python313Packages.libretranslate.dist)
- python313Packages.argos-translate-files
- python313Packages.argos-translate-files.dist
- termpdfpy
- termpdfpy.dist

  :white_check_mark: 46 packages built:

- browsr
- browsr.dist
- cardimpose (python313Packages.cardimpose)
- cardimpose.dist (python313Packages.cardimpose.dist)
- censor
- kcc
- kcc.dist
- lue
- lue.dist
- mcomix
- mcomix.dist
- newelle
- plakativ
- plakativ.dist
- python313Packages.llama-index
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-file.dist
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-s3.dist
- python313Packages.llama-index.dist
- python313Packages.llm-pdf-to-images
- python313Packages.llm-pdf-to-images.dist
- python313Packages.pdf2docx
- python313Packages.pdf2docx.dist
- python313Packages.pymupdf
- python313Packages.pymupdf.dist
- python313Packages.pymupdf4llm
- python313Packages.pymupdf4llm.dist
- python313Packages.pytikz-allefeld
- python313Packages.pytikz-allefeld.dist
- python313Packages.svgdigitizer
- python313Packages.svgdigitizer.dist
- python314Packages.cardimpose
- python314Packages.cardimpose.dist
- python314Packages.llm-pdf-to-images
- python314Packages.llm-pdf-to-images.dist
- python314Packages.pdf2docx
- python314Packages.pdf2docx.dist
- python314Packages.pymupdf
- python314Packages.pymupdf.dist
- python314Packages.pymupdf4llm
- python314Packages.pymupdf4llm.dist
- python314Packages.pytikz-allefeld
- python314Packages.pytikz-allefeld.dist
- typ2docx
- typ2docx.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 16 packages failed to build:

- babeldoc
- babeldoc.dist
- browsr
- browsr.dist
- libretranslate (python313Packages.libretranslate)
- libretranslate.dist (python313Packages.libretranslate.dist)
- python313Packages.argos-translate-files
- python313Packages.argos-translate-files.dist
- python313Packages.llama-index
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-file.dist
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-s3.dist
- python313Packages.llama-index.dist
- python313Packages.svgdigitizer
- python313Packages.svgdigitizer.dist

  :white_check_mark: 35 packages built:

- cardimpose (python313Packages.cardimpose)
- cardimpose.dist (python313Packages.cardimpose.dist)
- censor
- lue
- lue.dist
- mcomix
- mcomix.dist
- plakativ
- plakativ.dist
- python313Packages.llm-pdf-to-images
- python313Packages.llm-pdf-to-images.dist
- python313Packages.pdf2docx
- python313Packages.pdf2docx.dist
- python313Packages.pymupdf
- python313Packages.pymupdf.dist
- python313Packages.pymupdf4llm
- python313Packages.pymupdf4llm.dist
- python313Packages.pytikz-allefeld
- python313Packages.pytikz-allefeld.dist
- python314Packages.cardimpose
- python314Packages.cardimpose.dist
- python314Packages.llm-pdf-to-images
- python314Packages.llm-pdf-to-images.dist
- python314Packages.pdf2docx
- python314Packages.pdf2docx.dist
- python314Packages.pymupdf
- python314Packages.pymupdf.dist
- python314Packages.pymupdf4llm
- python314Packages.pymupdf4llm.dist
- python314Packages.pytikz-allefeld
- python314Packages.pytikz-allefeld.dist
- termpdfpy
- termpdfpy.dist
- typ2docx
- typ2docx.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 51 packages built:

- browsr
- browsr.dist
- cardimpose (python313Packages.cardimpose)
- cardimpose.dist (python313Packages.cardimpose.dist)
- censor
- libretranslate (python313Packages.libretranslate)
- libretranslate.dist (python313Packages.libretranslate.dist)
- lue
- lue.dist
- mcomix
- mcomix.dist
- plakativ
- plakativ.dist
- python313Packages.argos-translate-files
- python313Packages.argos-translate-files.dist
- python313Packages.llama-index
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-file.dist
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-s3.dist
- python313Packages.llama-index.dist
- python313Packages.llm-pdf-to-images
- python313Packages.llm-pdf-to-images.dist
- python313Packages.paddleocr
- python313Packages.paddleocr.dist
- python313Packages.pdf2docx
- python313Packages.pdf2docx.dist
- python313Packages.pymupdf
- python313Packages.pymupdf.dist
- python313Packages.pymupdf4llm
- python313Packages.pymupdf4llm.dist
- python313Packages.pytikz-allefeld
- python313Packages.pytikz-allefeld.dist
- python313Packages.svgdigitizer
- python313Packages.svgdigitizer.dist
- python314Packages.cardimpose
- python314Packages.cardimpose.dist
- python314Packages.llm-pdf-to-images
- python314Packages.llm-pdf-to-images.dist
- python314Packages.pdf2docx
- python314Packages.pdf2docx.dist
- python314Packages.pymupdf
- python314Packages.pymupdf.dist
- python314Packages.pymupdf4llm
- python314Packages.pymupdf4llm.dist
- python314Packages.pytikz-allefeld
- python314Packages.pytikz-allefeld.dist
- termpdfpy
- termpdfpy.dist
- typ2docx
- typ2docx.dist
