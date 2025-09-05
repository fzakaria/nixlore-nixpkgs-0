From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.warp-lang: 1.8.1 -> 1.9.0
Date: Fri, 05 Sep 2025 13:57:44 +0000
Message-ID: <440353.c3258456427@nixpkgs.nixlore.dev>
In-Reply-To: <440353@nixpkgs.nixlore.dev>
References: <440353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440353#issuecomment-3258456427
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 440353 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --package python3Packages.warp-lang.passthru.tests`
Commit: `2603c184b138c93ac755f6f8ea2a6b8bd2619291`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python3Packages.warp-lang.passthru.tests.cpu
- python3Packages.warp-lang.passthru.tests.cuda.cudaOnly
- python3Packages.warp-lang.passthru.tests.cuda.cudaWithLibmathDx
