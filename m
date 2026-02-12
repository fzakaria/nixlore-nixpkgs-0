From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: 7898 -> 7966
Date: Thu, 12 Feb 2026 02:33:14 +0000
Message-ID: <488064.c3888335916@nixpkgs.nixlore.dev>
In-Reply-To: <488064@nixpkgs.nixlore.dev>
References: <488064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488064#issuecomment-3888335916
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 488064 --additional-package llama-cpp.passthru.tests`
Commit: `b89f55cb83a64cf6fc6761a6257db1c7215b9962`

---
### `x86_64-linux`

  :white_check_mark: 9 packages built:

- llama-cpp
- llama-cpp-rocm
- llama-cpp-rocm.dev
- llama-cpp-vulkan
- llama-cpp-vulkan.dev
- llama-cpp.dev
- ramalama
- ramalama.dist
- tabby

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- llama-cpp
- llama-cpp-vulkan
- llama-cpp-vulkan.dev
- llama-cpp.dev
- ramalama
- ramalama.dist
- tabby

---
### `x86_64-darwin`

  :x: 2 packages failed to build:

- ramalama
- ramalama.dist

  :white_check_mark: 6 packages built:

- llama-cpp
- llama-cpp-vulkan
- llama-cpp-vulkan.dev
- llama-cpp.dev
- llama-cpp.passthru.tests.metal
- llama-cpp.passthru.tests.metal.dev

---
### `aarch64-darwin`

  :white_check_mark: 7 packages built:

- llama-cpp (llama-cpp.passthru.tests.metal)
- llama-cpp-vulkan
- llama-cpp-vulkan.dev
- llama-cpp.dev (llama-cpp.passthru.tests.metal.dev)
- ramalama
- ramalama.dist
- tabby
