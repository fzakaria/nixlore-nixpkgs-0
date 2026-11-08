From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.llama-index-readers-file: fix build
Date: Sun, 08 Nov 2026 01:17:31 +0000
Message-ID: <584674.c6715522312@nixpkgs.nixlore.dev>
In-Reply-To: <584674@nixpkgs.nixlore.dev>
References: <584674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584674#issuecomment-6715522312
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`56d60b8`](https://github.com/Defelo/nixpkgs-review-gha/commit/56d60b811158e3222c0a234ea84bc671fe3ad56c))

Command: `nixpkgs-review pr 584674`
Commit: [`9124b626e8760367ec840b1e7f6c80dcfcf9b116`](https://github.com/NixOS/nixpkgs/commit/9124b626e8760367ec840b1e7f6c80dcfcf9b116) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9124b626e8760367ec840b1e7f6c80dcfcf9b116..pull/584674/head))
Merge: [`37cc8f1241d933a77df5b08395c9d2de6b77e5d7`](https://github.com/NixOS/nixpkgs/commit/37cc8f1241d933a77df5b08395c9d2de6b77e5d7)

Logs: https://github.com/hesiod/nixpkgs-review-gha/actions/runs/42432327089/attempts/1

---
### `x86_64-linux`

  :x: 1 package still failing to build (also failed on master):

- newelle

  :white_check_mark: 4 packages built:

- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-s3
- python314Packages.llama-index-readers-file
- python314Packages.llama-index-readers-s3

---
### `aarch64-linux`

  :x: 1 package still failing to build (also failed on master):

- newelle

  :white_check_mark: 4 packages built:

- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-s3
- python314Packages.llama-index-readers-file
- python314Packages.llama-index-readers-s3

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-s3
- python314Packages.llama-index-readers-file
- python314Packages.llama-index-readers-s3
