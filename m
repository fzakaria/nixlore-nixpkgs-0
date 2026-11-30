From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] ghdl: 6.0.0 -> 6.1.0
Date: Mon, 30 Nov 2026 08:19:53 +0000
Message-ID: <594868.c7272771081@nixpkgs.nixlore.dev>
In-Reply-To: <594868@nixpkgs.nixlore.dev>
References: <594868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594868#issuecomment-7272771081
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 594868 --additional-package ghdl-gcc.tests.simple --additional-package ghdl-llvm.tests.simple --additional-package ghdl-mcode.tests.simple --additional-package ghdl.tests.simple --additional-package ghdl-llvm-jit.tests.simple`
Commit: `8b94c8c65b7d5ec2da73bc621ef93f93cee826ce`

---
### `x86_64-linux`

  ✅ 4 tests built:

- ghdl.tests.simple (ghdl-mcode.tests.simple)
- ghdl-llvm.tests.simple
- ghdl-gcc.tests.simple
- ghdl-llvm-jit.tests.simple

  ✅ 8 packages built:

- ghdl (ghdl-mcode)
- python313Packages.cocotb
- python313Packages.myhdl
- python314Packages.myhdl
- ghdl-gcc
- ghdl-llvm
- ghdl-llvm-jit
- yosys-ghdl
