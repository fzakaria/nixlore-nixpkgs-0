From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cucumber-expressions: 20.0.0 -> 20.1.0
Date: Sat, 31 Oct 2026 20:21:30 +0000
Message-ID: <580260.c6548660996@nixpkgs.nixlore.dev>
In-Reply-To: <580260@nixpkgs.nixlore.dev>
References: <580260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580260#issuecomment-6548660996
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 580260`
Commit: `812450cfe5d9c6363668b3296f048d53b8cd4882`

---
### `x86_64-linux`

  ⏩ 2 packages marked as broken and skipped:

- adafruit-nrfutil
- python313Packages.paddleocr

  ❌ 1 package failed to build:

- typ2docx

  ✅ 49 packages built:

- behave
- codechecker-unwrapped
- codechecker
- credsweeper
- python313Packages.allure-behave
- python313Packages.behave
- python313Packages.cucumber-expressions
- docling
- python313Packages.credsweeper
- lue
- python313Packages.doclang
- docling-serve
- python313Packages.docling-core
- python313Packages.deepsearch-toolkit
- python313Packages.docling-parse
- python313Packages.docling-ibm-models
- python313Packages.docling
- python313Packages.docling-slim
- python313Packages.docling-mcp
- python313Packages.pdf2docx
- python313Packages.python-docx
- python313Packages.sarif-tools
- python313Packages.sismic
- python314Packages.allure-behave
- python314Packages.behave
- python314Packages.credsweeper
- python314Packages.cucumber-expressions
- python314Packages.deepsearch-toolkit
- python314Packages.doclang
- python313Packages.docling-jobkit
- python314Packages.docling-core
- python314Packages.docling-ibm-models
- python314Packages.docling-jobkit
- python314Packages.docling-mcp
- python314Packages.docling-parse
- python314Packages.docling
- python314Packages.docling-slim
- python314Packages.docling-serve
- python313Packages.docling-serve
- python314Packages.pdf2docx
- python314Packages.python-docx
- python314Packages.sarif-tools
- python314Packages.sismic
- python313Packages.llama-index-readers-docling
- sarif-tools
- python313Packages.llama-index-node-parser-docling
- python314Packages.llama-index-readers-docling
- python314Packages.llama-index-node-parser-docling
- unstructured-api

---

typ2docx
<pre>   Compiling typ2docx v0.8.0 (/build/source)
    Finished `release` profile [optimized] target(s) in 19m 15s
📦 Including files matching &quot;convert.py&quot;
📦 Including files matching &quot;export.js&quot;
📦 Including files matching &quot;main.py&quot;
📦 Including files matching &quot;merge.ps1&quot;
📦 Including files matching &quot;merge.sh&quot;
📦 Including files matching &quot;merge.xslt&quot;
📦 Including files matching &quot;pdfservices.py&quot;
📦 Including files matching &quot;preamble.typ&quot;
📦 Including files matching &quot;saxon.py&quot;
📦 Including files matching &quot;typ2docx.js&quot;
📦 Including files matching &quot;utils.py&quot;
📦 Built wheel for CPython 3.14 to /build/source/dist/typ2docx-0.8.0-cp314-cp314-linux_x86_64.whl
Finished maturinBuildHook
buildPhase completed in 19 minutes 18 seconds
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for typ2docx-0.8.0-cp314-cp314-linux_x86_64.whl
  - click not installed</pre>
