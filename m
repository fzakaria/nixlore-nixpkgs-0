From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-llvm: support rocm/cuda builds without needing manual --rocm-path/etc.
Date: Wed, 20 May 2026 15:35:40 +0000
Message-ID: <514089.c4500007571@nixpkgs.nixlore.dev>
In-Reply-To: <514089@nixpkgs.nixlore.dev>
References: <514089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514089#issuecomment-4500007571
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 514089 --package pkgsCuda.onedpl --package pkgsRocm.onedpl --additional-package pkgsCuda.intel-llvm --additional-package pkgsRocm.intel-llvm`
Commit: `40ff720834e45f57cda93252b4a2293cbbc0ca28`

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- pkgsCuda.intel-llvm
- pkgsCuda.onedpl
- pkgsRocm.intel-llvm
- pkgsRocm.onedpl
