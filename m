From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtins: fix cmake 4 compatibility
Date: Wed, 08 Oct 2025 12:18:23 +0000
Message-ID: <449694.c3381249287@nixpkgs.nixlore.dev>
In-Reply-To: <449694@nixpkgs.nixlore.dev>
References: <449694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449694#issuecomment-3381249287
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 449694`
Commit: [`0d78bd0706de4989a38633fce74e614e0c3097ca`](https://github.com/NixOS/nixpkgs/commit/0d78bd0706de4989a38633fce74e614e0c3097ca) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0d78bd0706de4989a38633fce74e614e0c3097ca..pull/449694/head))
Merge: [`5383d50ba54a122d742eef6567e8c13b159fd4bb`](https://github.com/NixOS/nixpkgs/commit/5383d50ba54a122d742eef6567e8c13b159fd4bb)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18341477347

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
