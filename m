From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtins: fix build with cmake 4
Date: Thu, 09 Oct 2025 21:22:38 +0000
Message-ID: <450277.c3387532375@nixpkgs.nixlore.dev>
In-Reply-To: <450277@nixpkgs.nixlore.dev>
References: <450277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450277#issuecomment-3387532375
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 450277`
Commit: [`d96224c6176c270874be5d140db61e907b06b8d9`](https://github.com/NixOS/nixpkgs/commit/d96224c6176c270874be5d140db61e907b06b8d9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d96224c6176c270874be5d140db61e907b06b8d9..pull/450277/head))
Merge: [`a652797297cbff193e1d66c99154d31042563828`](https://github.com/NixOS/nixpkgs/commit/a652797297cbff193e1d66c99154d31042563828)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18388133307

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- mathematica
- mathematica-cuda
- mathematica-webdoc
- mathematica-webdoc-cuda

  :white_check_mark: 6 packages built:

- compactor
- dublin-traceroute
- dublin-traceroute.dev
- dublin-traceroute.lib
- libtins
- open5gs

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- compactor
- dublin-traceroute
- dublin-traceroute.dev
- dublin-traceroute.lib
- libtins
- open5gs

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- compactor
- libtins
- open5gs

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- compactor
- libtins
- open5gs
