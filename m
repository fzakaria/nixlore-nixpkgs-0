From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] varnish: fix cross compilation
Date: Sat, 04 Oct 2025 04:51:57 +0000
Message-ID: <448440.c3367898811@nixpkgs.nixlore.dev>
In-Reply-To: <448440@nixpkgs.nixlore.dev>
References: <448440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448440#issuecomment-3367898811
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 448440 --package pkgsCross.riscv64.varnish --package pkgsCross.aarch64-multiplatform.varnish`
Commit: `51eb1de7e5b538a6f3700412e979ee25eda1010b`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- pkgsCross.aarch64-multiplatform.varnish
- pkgsCross.aarch64-multiplatform.varnish.dev (pkgsCross.aarch64-multiplatform.varnish.dev.dev)
- pkgsCross.riscv64.varnish
- pkgsCross.riscv64.varnish.dev (pkgsCross.riscv64.varnish.dev.dev)
