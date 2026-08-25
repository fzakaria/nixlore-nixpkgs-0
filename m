From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pdfium: init at 7749; pdfium-binaries: alias to pdfium; pdfium-binaries-v8: drop
Date: Tue, 25 Aug 2026 02:48:31 +0000
Message-ID: <513864.c5404414124@nixpkgs.nixlore.dev>
In-Reply-To: <513864@nixpkgs.nixlore.dev>
References: <513864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513864#issuecomment-5404414124
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 513864 --include-pr 556269 --include-pr 556278 --include-pr 556267 --include-pr 555928 --additional-package paperless-ngx.tests --additional-package pdfium.tests --additional-package python314Packages.pypdfium2.tests`
Commit: `7c6f510ed3fa6090d557f42360baa4adb9153831`

---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :white_check_mark: 6 tests built:

- paperless-ngx.tests.paperless
- pdfium.tests.clang
- pdfium.tests.cross
- pdfium.tests.integration
- pdfium.tests.pypdfium2 (python314Packages.pypdfium2)
- python314Packages.pypdfium2.tests.cross

  :white_check_mark: 60 packages built:

- adscan
- alpaca
- bluebubbles
- butterfly
- convertx
- crewai
- docling
- docling-serve
- docuseal
- markitdown
- markitdown-mcp
- megacmd
- nixpkgs-manual
- ocrmypdf
- open-webui
- paperless-ngx
- pdfding
- pdfium
- python313Packages.camelot
- python313Packages.crewai
- python313Packages.docling
- python313Packages.docling-jobkit
- python313Packages.docling-mcp
- python313Packages.docling-serve
- python313Packages.docling-slim
- python313Packages.fpdf2
- python313Packages.layoutparser
- python313Packages.llama-index-readers-docling
- python313Packages.markitdown
- python313Packages.ocrmypdf
- python313Packages.opensfm
- python313Packages.pdfplumber
- python313Packages.pypdfium2
- python313Packages.unstructured
- python313Packages.unstructured-client
- python313Packages.unstructured-inference
- python314Packages.camelot
- python314Packages.crewai
- python314Packages.docling
- python314Packages.docling-jobkit
- python314Packages.docling-mcp
- python314Packages.docling-serve
- python314Packages.docling-slim
- python314Packages.fpdf2
- python314Packages.layoutparser
- python314Packages.llama-index-readers-docling
- python314Packages.markitdown
- python314Packages.ocrmypdf
- python314Packages.opensfm
- python314Packages.pdfplumber
- python314Packages.unstructured
- python314Packages.unstructured-client
- python314Packages.unstructured-inference
- saber
- scantpaper
- stump
- tocpdf
- tts-mod-vault
- unstructured-api
- xsser

---
### `aarch64-darwin`

  :white_check_mark: 4 tests built:

- paperless-ngx.tests.paperless
- pdfium.tests.integration
- pdfium.tests.pypdfium2 (python314Packages.pypdfium2)
- python314Packages.pypdfium2.tests.cross

  :white_check_mark: 41 packages built:

- docling
- markitdown
- markitdown-mcp
- megacmd
- nixpkgs-manual
- ocrmypdf
- open-webui
- paperless-ngx
- pdfding
- pdfium
- python313Packages.camelot
- python313Packages.docling
- python313Packages.docling-jobkit
- python313Packages.docling-mcp
- python313Packages.docling-slim
- python313Packages.fpdf2
- python313Packages.layoutparser
- python313Packages.llama-index-readers-docling
- python313Packages.markitdown
- python313Packages.ocrmypdf
- python313Packages.pdfplumber
- python313Packages.pypdfium2
- python313Packages.unstructured
- python313Packages.unstructured-client
- python313Packages.unstructured-inference
- python314Packages.camelot
- python314Packages.docling
- python314Packages.docling-jobkit
- python314Packages.docling-mcp
- python314Packages.docling-slim
- python314Packages.fpdf2
- python314Packages.layoutparser
- python314Packages.llama-index-readers-docling
- python314Packages.markitdown
- python314Packages.ocrmypdf
- python314Packages.pdfplumber
- python314Packages.unstructured
- python314Packages.unstructured-client
- python314Packages.unstructured-inference
- tocpdf
- unstructured-api
