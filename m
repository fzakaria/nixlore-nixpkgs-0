From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.{gradio: 5.49.1 -> 6.1.0,gradio-client: 1.12.1 -> 2.0.1,gradio-pdf: 0.0.22 -> 0.0.23}
Date: Fri, 31 Oct 2025 03:53:05 +0000
Message-ID: <446537.c3471231128@nixpkgs.nixlore.dev>
In-Reply-To: <446537@nixpkgs.nixlore.dev>
References: <446537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446537#issuecomment-3471231128
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 446537`
Commit: [`23e1379750d34168016a09e0bd221b3707db768b`](https://github.com/NixOS/nixpkgs/commit/23e1379750d34168016a09e0bd221b3707db768b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/23e1379750d34168016a09e0bd221b3707db768b..pull/446537/head))
Merge: [`21cf1dcacd44e9baf706e4b0e07a18746f36cc1a`](https://github.com/NixOS/nixpkgs/commit/21cf1dcacd44e9baf706e4b0e07a18746f36cc1a)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/18961342395

---
### `x86_64-linux`

  :white_check_mark: 22 packages built:

- python312Packages.gradio
- python312Packages.gradio-client
- python312Packages.gradio-client.dist
- python312Packages.gradio-pdf
- python312Packages.gradio-pdf.dist
- python312Packages.gradio.dist
- python312Packages.smolagents
- python312Packages.smolagents.dist
- python312Packages.txtai
- python312Packages.txtai.dist
- python313Packages.gradio
- python313Packages.gradio-client
- python313Packages.gradio-client.dist
- python313Packages.gradio-pdf
- python313Packages.gradio-pdf.dist
- python313Packages.gradio.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- rembg
- rembg.dist

---
### `aarch64-linux`

  :x: 6 packages failed to build:

- python312Packages.gradio
- python312Packages.gradio.dist
- python312Packages.smolagents
- python312Packages.smolagents.dist
- python312Packages.txtai
- python312Packages.txtai.dist

  :white_check_mark: 14 packages built:

- python312Packages.gradio-client
- python312Packages.gradio-client.dist
- python312Packages.gradio-pdf
- python312Packages.gradio-pdf.dist
- python313Packages.gradio
- python313Packages.gradio-client
- python313Packages.gradio-client.dist
- python313Packages.gradio-pdf
- python313Packages.gradio-pdf.dist
- python313Packages.gradio.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- python313Packages.txtai
- python313Packages.txtai.dist

---
### `x86_64-darwin` (sandbox = false)

  :x: 16 packages failed to build:

- python312Packages.gradio
- python312Packages.gradio-client
- python312Packages.gradio-client.dist
- python312Packages.gradio-pdf
- python312Packages.gradio-pdf.dist
- python312Packages.gradio.dist
- python312Packages.smolagents
- python312Packages.smolagents.dist
- python313Packages.gradio
- python313Packages.gradio-client
- python313Packages.gradio-client.dist
- python313Packages.gradio-pdf
- python313Packages.gradio-pdf.dist
- python313Packages.gradio.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist

---
### `aarch64-darwin` (sandbox = false)

  :x: 16 packages failed to build:

- python312Packages.gradio
- python312Packages.gradio-client
- python312Packages.gradio-client.dist
- python312Packages.gradio-pdf
- python312Packages.gradio-pdf.dist
- python312Packages.gradio.dist
- python312Packages.smolagents
- python312Packages.smolagents.dist
- python313Packages.gradio
- python313Packages.gradio-client
- python313Packages.gradio-client.dist
- python313Packages.gradio-pdf
- python313Packages.gradio-pdf.dist
- python313Packages.gradio.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
