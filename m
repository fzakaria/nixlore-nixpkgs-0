From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesh-llm: skip flaky tests
Date: Fri, 04 Dec 2026 01:47:01 +0000
Message-ID: <594791.c7398221533@nixpkgs.nixlore.dev>
In-Reply-To: <594791@nixpkgs.nixlore.dev>
References: <594791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594791#issuecomment-7398221533
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 594791 --tests`
Commit: `8eaa6a8b73ee48a59cd10d7f5460ed4f50c2d396`

---
### `x86_64-linux`

  ✅ 7 tests built:

- mesh-llm.tests.runtime-discovery
- mesh-llm.tests.runtime-rocm
- mesh-llm.tests.runtime-vulkan
- mesh-llm.tests.serve
- mesh-llm.tests.client-ready
- mesh-llm.tests.runtime-cuda
- mesh-llm.tests.nixos

  ✅ 1 package built:

- mesh-llm

---
### `aarch64-linux`

  ✅ 6 tests built:

- mesh-llm.tests.runtime-discovery
- mesh-llm.tests.serve
- mesh-llm.tests.client-ready
- mesh-llm.tests.runtime-vulkan
- mesh-llm.tests.runtime-cuda
- mesh-llm.tests.nixos

  ✅ 1 package built:

- mesh-llm

---
### `aarch64-darwin`

  ✅ 2 tests built:

- mesh-llm.tests.runtime-discovery
- mesh-llm.tests.client-ready

  ✅ 1 package built:

- mesh-llm
