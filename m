From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] intel-llvm: reenable __structuredAttrs on symlinkJoin following #510526
Date: Sun, 10 May 2026 00:53:03 +0000
Message-ID: <518538.c4414084584@nixpkgs.nixlore.dev>
In-Reply-To: <518538@nixpkgs.nixlore.dev>
References: <518538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518538#issuecomment-4414084584
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 518538 --additional-package pkgsCuda.intel-llvm --additional-package pkgsRocm.onedpl --additional-package pkgsCuda.onedpl --additional-package pkgsRocm.intel-llvm`
Commit: `21d8b0b428f885829f6c5fac50817c77fb8ef744`

---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- intel-llvm
- intelLlvmStdenv
- onedpl
- pkgsCuda.intel-llvm
- pkgsCuda.onedpl
- pkgsRocm.intel-llvm
- pkgsRocm.onedpl
- tests.config-nix-unit
