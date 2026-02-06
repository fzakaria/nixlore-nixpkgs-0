From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.uv-build: 0.9.26 -> 0.10.0
Date: Fri, 06 Feb 2026 13:44:45 +0000
Message-ID: <487483.c3860565719@nixpkgs.nixlore.dev>
In-Reply-To: <487483@nixpkgs.nixlore.dev>
References: <487483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487483#issuecomment-3860565719
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 487483 --checkout commit --package python3Packages.uv-build --package python3Packages.uv-build.passthru.tests.built-by-uv --package python3Packages.cryptography`
Commit: `8f00d7a025b4d2b8c93127ccdb508dac7e7ec25e`

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- python3Packages.uv-build.passthru.tests.built-by-uv
- python3Packages.uv-build.passthru.tests.built-by-uv.dist (python3Packages.uv-build.passthru.tests.built-by-uv.dist.dist)

  :white_check_mark: 4 packages built:

- python3Packages.cryptography
- python3Packages.cryptography.dist (python3Packages.cryptography.dist.dist)
- python3Packages.uv-build
- python3Packages.uv-build.dist (python3Packages.uv-build.dist.dist)
