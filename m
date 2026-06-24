From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gguf: 9538 -> 9775
Date: Wed, 24 Jun 2026 17:19:38 +0000
Message-ID: <531839.c4791880112@nixpkgs.nixlore.dev>
In-Reply-To: <531839@nixpkgs.nixlore.dev>
References: <531839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531839#issuecomment-4791880112
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`39d7855`](https://github.com/Defelo/nixpkgs-review-gha/commit/39d78553f8397acb3ee69aafde3832a25a46edbc))

Command: `nixpkgs-review pr 531839`
Commit: [`60b67eaf9a3a8eb809f307b8085f9d10ca3f4d09`](https://github.com/NixOS/nixpkgs/commit/60b67eaf9a3a8eb809f307b8085f9d10ca3f4d09) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/60b67eaf9a3a8eb809f307b8085f9d10ca3f4d09..pull/531839/head))
Merge: [`f8816e65e8f3b05b89b85f1b89f582f2d045964d`](https://github.com/NixOS/nixpkgs/commit/f8816e65e8f3b05b89b85f1b89f582f2d045964d)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/28114538804/attempts/1

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- python313Packages.kserve
- python313Packages.torchrl
- python313Packages.vllm
- vllm

  :white_check_mark: 5 packages built:

- exo
- python313Packages.gguf
- python313Packages.tinygrad
- python314Packages.gguf
- python314Packages.tinygrad

---
### `aarch64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- python313Packages.kserve
- python313Packages.torchrl
- python313Packages.vllm
- vllm

  :white_check_mark: 5 packages built:

- exo
- python313Packages.gguf
- python313Packages.tinygrad
- python314Packages.gguf
- python314Packages.tinygrad

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- exo
- python313Packages.tinygrad
- python314Packages.tinygrad

  :white_check_mark: 2 packages built:

- python313Packages.gguf
- python314Packages.gguf
