From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] {folly,fizz,mvfst,wangle,fbthrift,fb303,edencommon,watchman}: 2025.04.21.00 -> 2025.09.15.00
Date: Mon, 15 Sep 2025 13:29:24 +0000
Message-ID: <442473.c3292172277@nixpkgs.nixlore.dev>
In-Reply-To: <442473@nixpkgs.nixlore.dev>
References: <442473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442473#issuecomment-3292172277
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 442473`
Commit: `231575385b5c76f531f95d63bf96acee6cf69df9`

---
### `aarch64-darwin`

  :x: 6 packages failed to build:

- python312Packages.pywatchman
- python312Packages.pywatchman.dist
- python313Packages.pywatchman
- python313Packages.pywatchman.dist
- rs-git-fsmonitor
- watchman

  :white_check_mark: 16 packages built:

- edencommon
- edencommon.dev
- fb303
- fb303.dev
- fbthrift
- fbthrift.lib
- fizz
- fizz.bin
- fizz.dev
- folly
- folly.dev
- mvfst
- mvfst.bin
- mvfst.dev
- wangle
- wangle.dev
