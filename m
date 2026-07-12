From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llama-cpp: bring back `llama` binary
Date: Sun, 12 Jul 2026 16:12:14 +0000
Message-ID: <541066.c4951866885@nixpkgs.nixlore.dev>
In-Reply-To: <541066@nixpkgs.nixlore.dev>
References: <541066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541066#issuecomment-4951866885
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 541066`
Commit: [`92b2793f8b3aafe0f2f157095828ba33c668b07f`](https://github.com/NixOS/nixpkgs/commit/92b2793f8b3aafe0f2f157095828ba33c668b07f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/92b2793f8b3aafe0f2f157095828ba33c668b07f..pull/541066/head))
Merge: [`637dfdff43ee741816b36eaed7ce8a50f87d01f5`](https://github.com/NixOS/nixpkgs/commit/637dfdff43ee741816b36eaed7ce8a50f87d01f5)

Triggered by @jaredmontoya (49511278)
Logs: https://github.com/jaredmontoya/nixpkgs-review-gha/actions/runs/29197153059/attempts/1

---
### `x86_64-linux`
:x: 1 package failed to build:

- tabby
:white_check_mark: 4 packages built:

- llama-cpp
- llama-cpp-rocm
- llama-cpp-vulkan
- ramalama

---
### `aarch64-linux`
:x: 1 package failed to build:

- tabby
:white_check_mark: 3 packages built:

- llama-cpp
- llama-cpp-vulkan
- ramalama

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- tabby
:white_check_mark: 3 packages built:

- llama-cpp
- llama-cpp-vulkan
- ramalama
