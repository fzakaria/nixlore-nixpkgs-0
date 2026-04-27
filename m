From: "lonerOrz" <lonerOrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pysdl2: fix build failure
Date: Mon, 27 Apr 2026 09:24:47 +0000
Message-ID: <513903.c4325761708@nixpkgs.nixlore.dev>
In-Reply-To: <513903@nixpkgs.nixlore.dev>
References: <513903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513903#issuecomment-4325761708
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 513903`
Commit: [`2d37591f23c5651355b1b6009389d1d78dd2c53c`](https://github.com/NixOS/nixpkgs/commit/2d37591f23c5651355b1b6009389d1d78dd2c53c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2d37591f23c5651355b1b6009389d1d78dd2c53c..pull/513903/head))
Merge: [`31332e07b0c595e2645fc99b16444ee2fd544d46`](https://github.com/NixOS/nixpkgs/commit/31332e07b0c595e2645fc99b16444ee2fd544d46)

Logs: https://github.com/lonerOrz/nixpkgs-review-gha/actions/runs/24983617360

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- cfclient
- cfclient.dist
- python314Packages.pytmx
- python314Packages.pytmx.dist

  :white_check_mark: 11 packages built:

- python313Packages.pysdl2
- python313Packages.pysdl2.dist
- python313Packages.pytmx
- python313Packages.pytmx.dist
- python313Packages.vulkan
- python313Packages.vulkan.dist
- python314Packages.pysdl2
- python314Packages.pysdl2.dist
- python314Packages.vulkan
- python314Packages.vulkan.dist
- upscaler

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- cfclient
- cfclient.dist
- python314Packages.pytmx
- python314Packages.pytmx.dist

  :white_check_mark: 11 packages built:

- python313Packages.pysdl2
- python313Packages.pysdl2.dist
- python313Packages.pytmx
- python313Packages.pytmx.dist
- python313Packages.vulkan
- python313Packages.vulkan.dist
- python314Packages.pysdl2
- python314Packages.pysdl2.dist
- python314Packages.vulkan
- python314Packages.vulkan.dist
- upscaler

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- python314Packages.pytmx
- python314Packages.pytmx.dist

  :white_check_mark: 6 packages built:

- python313Packages.pysdl2
- python313Packages.pysdl2.dist
- python313Packages.pytmx
- python313Packages.pytmx.dist
- python314Packages.pysdl2
- python314Packages.pysdl2.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- python314Packages.pytmx
- python314Packages.pytmx.dist

  :white_check_mark: 6 packages built:

- python313Packages.pysdl2
- python313Packages.pysdl2.dist
- python313Packages.pytmx
- python313Packages.pytmx.dist
- python314Packages.pysdl2
- python314Packages.pysdl2.dist
