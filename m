From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.levenshtein: 0.27.4 -> 0.27.5
Date: Fri, 23 Oct 2026 22:30:02 +0000
Message-ID: <577601.c6376014275@nixpkgs.nixlore.dev>
In-Reply-To: <577601@nixpkgs.nixlore.dev>
References: <577601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577601#issuecomment-6376014275
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`49eb906`](https://github.com/Defelo/nixpkgs-review-gha/commit/49eb906bd8207a0a80613f963fbd9cc908518754))

Command: `nixpkgs-review pr 577601`
Commit: [`ebaa18e04722d7afbb942e627af5cc1df7866ff8`](https://github.com/NixOS/nixpkgs/commit/ebaa18e04722d7afbb942e627af5cc1df7866ff8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ebaa18e04722d7afbb942e627af5cc1df7866ff8..pull/577601/head))
Merge: [`b72c24ddfbbfa61df7eadd7fad319e431ce1bc84`](https://github.com/NixOS/nixpkgs/commit/b72c24ddfbbfa61df7eadd7fad319e431ce1bc84)

Triggered by @NickCao (15247171)
Logs: https://github.com/NickCao/nixpkgs-review-gha/actions/runs/40016507333/attempts/1

---
### `x86_64-linux`
:x: 10 packages failed to build:

- mov-cli
- python313Packages.epitran
- python313Packages.panphon
- python313Packages.unsloth
- python313Packages.unsloth-zoo
- python314Packages.epitran
- python314Packages.panphon
- python314Packages.unsloth
- python314Packages.unsloth-zoo
- typ2docx
:white_check_mark: 67 packages built:

- atomic-operator
- angr-management
- carburetor
- babeldoc
- creds
- changedetection-io
- gnome-pass-search-provider
- ibus-engines.uniemoji
- inventree-part-import
- eyewitness
- knowsmore
- mokuro
- minimax-mcp
- osc-cli
- puddletag
- pynitrokey
- python313Packages.attacut
- python313Packages.autofaiss
- python313Packages.deepface
- owocr
- python313Packages.fire
- python313Packages.fuzzywuzzy
- python313Packages.levenshtein
- python313Packages.llama-stack-client
- python313Packages.manga-ocr
- python313Packages.nkdfu
- python313Packages.executorch
- python313Packages.pdf2docx
- python313Packages.pydeprecate
- python313Packages.paddleocr
- python313Packages.ssg
- python313Packages.pynitrokey
- python313Packages.thefuzz
- python313Packages.torchao
- python313Packages.supervision
- python313Packages.trackers
- python313Packages.videocr
- python313Packages.trytond
- python314Packages.attacut
- python314Packages.autofaiss
- python313Packages.wiktextract
- python314Packages.fire
- python314Packages.fuzzywuzzy
- python314Packages.levenshtein
- python314Packages.llama-stack-client
- python314Packages.manga-ocr
- python314Packages.nkdfu
- apostrophe
- python314Packages.executorch
- python314Packages.pynitrokey
- python314Packages.ssg
- python314Packages.pdf2docx
- python314Packages.thefuzz
- python314Packages.torchao
- python314Packages.supervision
- python314Packages.trackers
- python314Packages.videocr
- python314Packages.wiktextract
- python314Packages.trytond
- python314Packages.pydeprecate
- tractor
- trytond
- streamcontroller
- whichllm
- xsstrike
- ulauncher
- tandoor-recipes

---
### `aarch64-linux`
:x: 6 packages failed to build:

- mov-cli
- python313Packages.epitran
- python313Packages.panphon
- python314Packages.epitran
- python314Packages.panphon
- typ2docx
:white_check_mark: 61 packages built:

- atomic-operator
- carburetor
- angr-management
- creds
- changedetection-io
- gnome-pass-search-provider
- ibus-engines.uniemoji
- inventree-part-import
- knowsmore
- eyewitness
- minimax-mcp
- osc-cli
- mokuro
- puddletag
- pynitrokey
- python313Packages.attacut
- python313Packages.autofaiss
- owocr
- python313Packages.fire
- python313Packages.fuzzywuzzy
- python313Packages.levenshtein
- python313Packages.deepface
- python313Packages.manga-ocr
- python313Packages.nkdfu
- python313Packages.llama-stack-client
- python313Packages.pdf2docx
- python313Packages.pynitrokey
- python313Packages.ssg
- python313Packages.supervision
- python313Packages.thefuzz
- python313Packages.trackers
- python313Packages.trytond
- python313Packages.videocr
- python313Packages.pydeprecate
- python314Packages.attacut
- python314Packages.autofaiss
- python314Packages.fire
- python314Packages.fuzzywuzzy
- python314Packages.levenshtein
- python314Packages.llama-stack-client
- python314Packages.manga-ocr
- python314Packages.nkdfu
- python314Packages.pdf2docx
- python314Packages.pydeprecate
- python314Packages.pynitrokey
- python314Packages.ssg
- python314Packages.supervision
- python314Packages.thefuzz
- python314Packages.trackers
- python313Packages.wiktextract
- python314Packages.videocr
- python314Packages.trytond
- python314Packages.wiktextract
- streamcontroller
- tractor
- trytond
- ulauncher
- whichllm
- xsstrike
- tandoor-recipes
- apostrophe

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 7 packages failed to build:

- mov-cli
- python313Packages.epitran
- python313Packages.panphon
- python314Packages.epitran
- python314Packages.panphon
- tandoor-recipes
- typ2docx
:white_check_mark: 47 packages built:

- changedetection-io
- creds
- eyewitness
- minimax-mcp
- mokuro
- osc-cli
- puddletag
- pynitrokey
- python313Packages.attacut
- python313Packages.autofaiss
- python313Packages.fire
- python313Packages.fuzzywuzzy
- python313Packages.levenshtein
- python313Packages.llama-stack-client
- python313Packages.manga-ocr
- python313Packages.nkdfu
- python313Packages.paddleocr
- python313Packages.pdf2docx
- python313Packages.pydeprecate
- python313Packages.pynitrokey
- python313Packages.ssg
- python313Packages.supervision
- python313Packages.thefuzz
- python313Packages.torchao
- python313Packages.trackers
- python313Packages.videocr
- python313Packages.wiktextract
- python314Packages.attacut
- python314Packages.autofaiss
- python314Packages.fire
- python314Packages.fuzzywuzzy
- python314Packages.levenshtein
- python314Packages.llama-stack-client
- python314Packages.manga-ocr
- python314Packages.nkdfu
- python314Packages.pdf2docx
- python314Packages.pydeprecate
- python314Packages.pynitrokey
- python314Packages.ssg
- python314Packages.supervision
- python314Packages.thefuzz
- python314Packages.torchao
- python314Packages.trackers
- python314Packages.videocr
- python314Packages.wiktextract
- whichllm
- xsstrike
