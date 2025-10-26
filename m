From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "python3Packages.smolagents: temporary fix for transformers compat"
Date: Sun, 26 Oct 2025 13:21:13 +0000
Message-ID: <455676.c3448516283@nixpkgs.nixlore.dev>
In-Reply-To: <455676@nixpkgs.nixlore.dev>
References: <455676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455676#issuecomment-3448516283
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 455676  --build-args='-L'`
Commit: [`8f64809f5615b2f914c4cf768447512b0567dfbe`](https://github.com/NixOS/nixpkgs/commit/8f64809f5615b2f914c4cf768447512b0567dfbe) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8f64809f5615b2f914c4cf768447512b0567dfbe..pull/455676/head))
Merge: [`d13f9bf584406329e5477f7f0a3bb6d813ba5413`](https://github.com/NixOS/nixpkgs/commit/d13f9bf584406329e5477f7f0a3bb6d813ba5413)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/18810827389

---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- python312Packages.smolagents
- python312Packages.smolagents.dist
- python312Packages.txtai
- python312Packages.txtai.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- python313Packages.txtai
- python313Packages.txtai.dist

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- python312Packages.smolagents
- python312Packages.smolagents.dist
- python312Packages.txtai
- python312Packages.txtai.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- python313Packages.txtai
- python313Packages.txtai.dist

---
### `x86_64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.smolagents
- python312Packages.smolagents.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.smolagents
- python312Packages.smolagents.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
