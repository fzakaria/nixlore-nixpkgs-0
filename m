From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.pypdfium2: 4.30.1 -> 5.0.0
Date: Thu, 30 Oct 2025 02:22:20 +0000
Message-ID: <436330.c3465872829@nixpkgs.nixlore.dev>
In-Reply-To: <436330@nixpkgs.nixlore.dev>
References: <436330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436330#issuecomment-3465872829
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 436330 --additional-package python313Packages.pypdfium2.passthru.tests --additional-package python312Packages.pypdfium2.passthru.tests`
Commit: `b519a0462d35777be659a9ce5b019227e994b9cc`

---
### `x86_64-linux`

  :white_check_mark: 41 packages built:

- bluebubbles
- bluebubbles.debug
- bluebubbles.pubcache
- butterfly
- butterfly.debug
- butterfly.pubcache
- crewai (python313Packages.crewai)
- crewai.dist (python313Packages.crewai.dist)
- docuseal
- pdfium-binaries
- pdfium-binaries-v8
- python312Packages.crewai
- python312Packages.crewai.dist
- python312Packages.layoutparser
- python312Packages.layoutparser.dist
- python312Packages.pdfplumber
- python312Packages.pdfplumber.dist
- python312Packages.pypdfium2
- python312Packages.pypdfium2.dist
- python312Packages.pypdfium2.passthru.tests.cross (python313Packages.pypdfium2.passthru.tests.cross)
- python312Packages.pypdfium2.passthru.tests.cross.dist (python313Packages.pypdfium2.passthru.tests.cross.dist)
- python312Packages.unstructured-inference
- python312Packages.unstructured-inference.dist
- python312Packages.zebrafy
- python312Packages.zebrafy.dist
- python313Packages.layoutparser
- python313Packages.layoutparser.dist
- python313Packages.pdfplumber
- python313Packages.pdfplumber.dist
- python313Packages.pypdfium2
- python313Packages.pypdfium2.dist
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- python313Packages.zebrafy
- python313Packages.zebrafy.dist
- saber
- saber.debug
- saber.pubcache
- tocpdf
- tocpdf.dist
- unstructured-api

---
### `aarch64-linux`

  :white_check_mark: 34 packages built:

- bluebubbles
- bluebubbles.debug
- bluebubbles.pubcache
- butterfly
- butterfly.debug
- butterfly.pubcache
- crewai (python313Packages.crewai)
- crewai.dist (python313Packages.crewai.dist)
- docuseal
- pdfium-binaries
- pdfium-binaries-v8
- python312Packages.crewai
- python312Packages.crewai.dist
- python312Packages.layoutparser
- python312Packages.layoutparser.dist
- python312Packages.pdfplumber
- python312Packages.pdfplumber.dist
- python312Packages.pypdfium2
- python312Packages.pypdfium2.dist
- python313Packages.pypdfium2 (python312Packages.pypdfium2.passthru.tests.cross, python313Packages.pypdfium2.passthru.tests.cross)
- python313Packages.pypdfium2.dist (python312Packages.pypdfium2.passthru.tests.cross.dist, python313Packages.pypdfium2.passthru.tests.cross.dist)
- python312Packages.zebrafy
- python312Packages.zebrafy.dist
- python313Packages.layoutparser
- python313Packages.layoutparser.dist
- python313Packages.pdfplumber
- python313Packages.pdfplumber.dist
- python313Packages.zebrafy
- python313Packages.zebrafy.dist
- saber
- saber.debug
- saber.pubcache
- tocpdf
- tocpdf.dist

---
### `x86_64-darwin`

  :white_check_mark: 27 packages built:

- pdfium-binaries
- pdfium-binaries-v8
- python312Packages.layoutparser
- python312Packages.layoutparser.dist
- python312Packages.pdfplumber
- python312Packages.pdfplumber.dist
- python312Packages.pypdfium2
- python312Packages.pypdfium2.dist
- python312Packages.pypdfium2.passthru.tests.cross (python313Packages.pypdfium2.passthru.tests.cross)
- python312Packages.pypdfium2.passthru.tests.cross.dist (python313Packages.pypdfium2.passthru.tests.cross.dist)
- python312Packages.unstructured-inference
- python312Packages.unstructured-inference.dist
- python312Packages.zebrafy
- python312Packages.zebrafy.dist
- python313Packages.layoutparser
- python313Packages.layoutparser.dist
- python313Packages.pdfplumber
- python313Packages.pdfplumber.dist
- python313Packages.pypdfium2
- python313Packages.pypdfium2.dist
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- python313Packages.zebrafy
- python313Packages.zebrafy.dist
- tocpdf
- tocpdf.dist
- unstructured-api

---
### `aarch64-darwin`

  :white_check_mark: 27 packages built:

- pdfium-binaries
- pdfium-binaries-v8
- python312Packages.layoutparser
- python312Packages.layoutparser.dist
- python312Packages.pdfplumber
- python312Packages.pdfplumber.dist
- python312Packages.pypdfium2
- python312Packages.pypdfium2.dist
- python312Packages.pypdfium2.passthru.tests.cross (python313Packages.pypdfium2.passthru.tests.cross)
- python312Packages.pypdfium2.passthru.tests.cross.dist (python313Packages.pypdfium2.passthru.tests.cross.dist)
- python312Packages.unstructured-inference
- python312Packages.unstructured-inference.dist
- python312Packages.zebrafy
- python312Packages.zebrafy.dist
- python313Packages.layoutparser
- python313Packages.layoutparser.dist
- python313Packages.pdfplumber
- python313Packages.pdfplumber.dist
- python313Packages.pypdfium2
- python313Packages.pypdfium2.dist
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- python313Packages.zebrafy
- python313Packages.zebrafy.dist
- tocpdf
- tocpdf.dist
- unstructured-api
