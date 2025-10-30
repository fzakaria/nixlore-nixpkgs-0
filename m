From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.warp-lang: 1.9.0 -> 1.9.1, fix build
Date: Thu, 30 Oct 2025 14:57:59 +0000
Message-ID: <456471.c3468454666@nixpkgs.nixlore.dev>
In-Reply-To: <456471@nixpkgs.nixlore.dev>
References: <456471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456471#issuecomment-3468454666
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 456471 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --package python3Packages.warp-lang.passthru.tests`
Commit: `bde133813053445a0485231aaf61354f3b18a6be`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python3Packages.warp-lang.passthru.tests.cpu
- python3Packages.warp-lang.passthru.tests.cuda.cudaOnly
- python3Packages.warp-lang.passthru.tests.cuda.cudaWithLibmathDx
