From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unified-memory-framework: fix check phase
Date: Mon, 26 Oct 2026 17:52:14 +0000
Message-ID: <578908.c6423375041@nixpkgs.nixlore.dev>
In-Reply-To: <578908@nixpkgs.nixlore.dev>
References: <578908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578908#issuecomment-6423375041
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 578908`
Commit: [`c8d7cbeff7cc4a1083d4962ed8297607d988acfa`](https://github.com/NixOS/nixpkgs/commit/c8d7cbeff7cc4a1083d4962ed8297607d988acfa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c8d7cbeff7cc4a1083d4962ed8297607d988acfa..pull/578908/head))
Merge: [`8a21b1b143c864c9a07d8bde14b9089868c307d1`](https://github.com/NixOS/nixpkgs/commit/8a21b1b143c864c9a07d8bde14b9089868c307d1)

Logs: https://github.com/caniko/nixpkgs-review-gha/actions/runs/40334003058

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- blender-oneapi
- generic-sycl-components
- intel-llvm
- intelLlvmStdenv
- oneMath
- onedpl

  :white_check_mark: 1 package built:

- unified-memory-framework

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- unified-memory-framework
