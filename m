From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cross: Fix shebang of installed python scripts
Date: Tue, 18 Nov 2025 20:16:37 +0000
Message-ID: <462993.c3549426933@nixpkgs.nixlore.dev>
In-Reply-To: <462993@nixpkgs.nixlore.dev>
References: <462993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462993#issuecomment-3549426933
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 462993 --package pkgsLLVM.python313Packages.pytest`
Commit: `45781cc53ed1d218bae636a4c75d61f4457e38f0`

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- pkgsLLVM.python313Packages.pytest
- pkgsLLVM.python313Packages.pytest.dist (pkgsLLVM.python313Packages.pytest.dist.dist, pkgsLLVM.python313Packages.pytest.dist.testout)
- pkgsLLVM.python313Packages.pytest.testout (pkgsLLVM.python313Packages.pytest.testout.dist, pkgsLLVM.python313Packages.pytest.testout.testout)
