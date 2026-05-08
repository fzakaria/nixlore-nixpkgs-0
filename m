From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] paperless-ngx-beta: init at 3.0.0-beta.rc1
Date: Fri, 08 May 2026 18:03:24 +0000
Message-ID: <517478.c4408750568@nixpkgs.nixlore.dev>
In-Reply-To: <517478@nixpkgs.nixlore.dev>
References: <517478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517478#issuecomment-4408750568
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 517478`
Commit: [`fecf5776361f81cf93c8a9c8d1505d20814b0a8c`](https://github.com/NixOS/nixpkgs/commit/fecf5776361f81cf93c8a9c8d1505d20814b0a8c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fecf5776361f81cf93c8a9c8d1505d20814b0a8c..pull/517478/head))
Merge: [`ab72a8857cc47196c19048c49db60abf5e826afe`](https://github.com/NixOS/nixpkgs/commit/ab72a8857cc47196c19048c49db60abf5e826afe)

Logs: https://github.com/kilyanni/nixpkgs-review-gha/actions/runs/25569841023

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- paperless-ngx-beta
- paperless-ngx-beta.dist

  :white_check_mark: 6 packages built:

- paperless-ngx
- paperless-ngx.dist
- python313Packages.llama-index-embeddings-openai-like
- python313Packages.llama-index-embeddings-openai-like.dist
- python313Packages.llama-index-vector-stores-faiss
- python313Packages.llama-index-vector-stores-faiss.dist

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- paperless-ngx-beta
- paperless-ngx-beta.dist

  :white_check_mark: 6 packages built:

- paperless-ngx
- paperless-ngx.dist
- python313Packages.llama-index-embeddings-openai-like
- python313Packages.llama-index-embeddings-openai-like.dist
- python313Packages.llama-index-vector-stores-faiss
- python313Packages.llama-index-vector-stores-faiss.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- paperless-ngx
- paperless-ngx.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.llama-index-embeddings-openai-like
- python313Packages.llama-index-embeddings-openai-like.dist
- python313Packages.llama-index-vector-stores-faiss
- python313Packages.llama-index-vector-stores-faiss.dist

  :white_check_mark: 2 packages built:

- paperless-ngx
- paperless-ngx.dist
