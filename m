From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pypdfium2: 5.2.0 -> 5.3.0
Date: Sun, 18 Jan 2026 17:07:50 +0000
Message-ID: <478034.c3765503857@nixpkgs.nixlore.dev>
In-Reply-To: <478034@nixpkgs.nixlore.dev>
References: <478034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478034#issuecomment-3765503857
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 478034 --additional-package python314Packages.pypdfium2.passthru.tests --additional-package python313Packages.pypdfium2.passthru.tests`
Commit: `538b5743ce0b27814d805b719c42124d323c4dae`

---
### `x86_64-linux`

  :fast_forward: 22 packages marked as broken and skipped:

- docling
- docling-serve
- docling-serve.dist
- docling.dist
- python313Packages.docling
- python313Packages.docling-jobkit
- python313Packages.docling-jobkit.dist
- python313Packages.docling-mcp
- python313Packages.docling-mcp.dist
- python313Packages.docling-serve
- python313Packages.docling-serve.dist
- python313Packages.docling.dist
- python313Packages.llama-index-readers-docling
- python313Packages.llama-index-readers-docling.dist
- python314Packages.docling
- python314Packages.docling-jobkit
- python314Packages.docling-jobkit.dist
- python314Packages.docling-mcp
- python314Packages.docling-mcp.dist
- python314Packages.docling-serve
- python314Packages.docling-serve.dist
- python314Packages.docling.dist

  :white_check_mark: 28 packages built:

- crewai (python313Packages.crewai)
- crewai.dist (python313Packages.crewai.dist)
- nixpkgs-manual
- python313Packages.layoutparser
- python313Packages.layoutparser.dist
- python313Packages.pdfplumber
- python313Packages.pdfplumber.dist
- python313Packages.pypdfium2
- python313Packages.pypdfium2.dist
- python313Packages.pypdfium2.passthru.tests.cross (python314Packages.pypdfium2.passthru.tests.cross)
- python313Packages.pypdfium2.passthru.tests.cross.dist (python314Packages.pypdfium2.passthru.tests.cross.dist)
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- python313Packages.zebrafy
- python313Packages.zebrafy.dist
- python314Packages.layoutparser
- python314Packages.layoutparser.dist
- python314Packages.pdfplumber
- python314Packages.pdfplumber.dist
- python314Packages.pypdfium2
- python314Packages.pypdfium2.dist
- python314Packages.unstructured-inference
- python314Packages.unstructured-inference.dist
- python314Packages.zebrafy
- python314Packages.zebrafy.dist
- tocpdf
- tocpdf.dist
- unstructured-api

---
### `aarch64-linux`

  :fast_forward: 22 packages marked as broken and skipped:

- docling
- docling-serve
- docling-serve.dist
- docling.dist
- python313Packages.docling
- python313Packages.docling-jobkit
- python313Packages.docling-jobkit.dist
- python313Packages.docling-mcp
- python313Packages.docling-mcp.dist
- python313Packages.docling-serve
- python313Packages.docling-serve.dist
- python313Packages.docling.dist
- python313Packages.llama-index-readers-docling
- python313Packages.llama-index-readers-docling.dist
- python314Packages.docling
- python314Packages.docling-jobkit
- python314Packages.docling-jobkit.dist
- python314Packages.docling-mcp
- python314Packages.docling-mcp.dist
- python314Packages.docling-serve
- python314Packages.docling-serve.dist
- python314Packages.docling.dist

  :white_check_mark: 21 packages built:

- crewai (python313Packages.crewai)
- crewai.dist (python313Packages.crewai.dist)
- nixpkgs-manual
- python313Packages.layoutparser
- python313Packages.layoutparser.dist
- python313Packages.pdfplumber
- python313Packages.pdfplumber.dist
- python313Packages.pypdfium2 (python313Packages.pypdfium2.passthru.tests.cross, python314Packages.pypdfium2.passthru.tests.cross)
- python313Packages.pypdfium2.dist (python313Packages.pypdfium2.passthru.tests.cross.dist, python314Packages.pypdfium2.passthru.tests.cross.dist)
- python313Packages.zebrafy
- python313Packages.zebrafy.dist
- python314Packages.layoutparser
- python314Packages.layoutparser.dist
- python314Packages.pdfplumber
- python314Packages.pdfplumber.dist
- python314Packages.pypdfium2
- python314Packages.pypdfium2.dist
- python314Packages.zebrafy
- python314Packages.zebrafy.dist
- tocpdf
- tocpdf.dist

---
### `aarch64-darwin`

  :fast_forward: 22 packages marked as broken and skipped:

- docling
- docling-serve
- docling-serve.dist
- docling.dist
- python313Packages.docling
- python313Packages.docling-jobkit
- python313Packages.docling-jobkit.dist
- python313Packages.docling-mcp
- python313Packages.docling-mcp.dist
- python313Packages.docling-serve
- python313Packages.docling-serve.dist
- python313Packages.docling.dist
- python313Packages.llama-index-readers-docling
- python313Packages.llama-index-readers-docling.dist
- python314Packages.docling
- python314Packages.docling-jobkit
- python314Packages.docling-jobkit.dist
- python314Packages.docling-mcp
- python314Packages.docling-mcp.dist
- python314Packages.docling-serve
- python314Packages.docling-serve.dist
- python314Packages.docling.dist

  :white_check_mark: 26 packages built:

- nixpkgs-manual
- python313Packages.layoutparser
- python313Packages.layoutparser.dist
- python313Packages.pdfplumber
- python313Packages.pdfplumber.dist
- python313Packages.pypdfium2
- python313Packages.pypdfium2.dist
- python313Packages.pypdfium2.passthru.tests.cross (python314Packages.pypdfium2.passthru.tests.cross)
- python313Packages.pypdfium2.passthru.tests.cross.dist (python314Packages.pypdfium2.passthru.tests.cross.dist)
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- python313Packages.zebrafy
- python313Packages.zebrafy.dist
- python314Packages.layoutparser
- python314Packages.layoutparser.dist
- python314Packages.pdfplumber
- python314Packages.pdfplumber.dist
- python314Packages.pypdfium2
- python314Packages.pypdfium2.dist
- python314Packages.unstructured-inference
- python314Packages.unstructured-inference.dist
- python314Packages.zebrafy
- python314Packages.zebrafy.dist
- tocpdf
- tocpdf.dist
- unstructured-api
