From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.15.6 -> 0.17.0
Date: Thu, 26 Feb 2026 04:20:53 +0000
Message-ID: <493841.c3963875228@nixpkgs.nixlore.dev>
In-Reply-To: <493841@nixpkgs.nixlore.dev>
References: <493841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493841#issuecomment-3963875228
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 493841`
Commit: [`26e908600fdf89c6d7e73c835dc9e734e56e8ca8`](https://github.com/NixOS/nixpkgs/commit/26e908600fdf89c6d7e73c835dc9e734e56e8ca8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/26e908600fdf89c6d7e73c835dc9e734e56e8ca8..pull/493841/head))
Merge: [`1f1c8cd7a90e2e2f8814282a53c5bc4d8b42985f`](https://github.com/NixOS/nixpkgs/commit/1f1c8cd7a90e2e2f8814282a53c5bc4d8b42985f)

Logs: https://github.com/qweered/nixpkgs-review-gha/actions/runs/22420966347

---
### `x86_64-linux`

  :x: 1 package failed to build:

- alpaca

  :white_check_mark: 5 packages built:

- chatd
- ollama (ollama-cpu)
- ollama-cuda
- ollama-rocm
- ollama-vulkan

---
### `aarch64-linux`

  :x: 1 package failed to build:

- alpaca

  :white_check_mark: 4 packages built:

- chatd
- ollama (ollama-cpu)
- ollama-cuda
- ollama-vulkan

---
### `aarch64-darwin` (sandbox = false)

  :white_check_mark: 2 packages built:

- chatd
- ollama (ollama-cpu)
