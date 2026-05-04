From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] krunkit: 1.1.1 -> 1.2.1, libkrun-efi: symlink libkrun-efi.dylib -> libkrun.dylib in output
Date: Mon, 04 May 2026 19:17:12 +0000
Message-ID: <503607.r4222797108@nixpkgs.nixlore.dev>
In-Reply-To: <503607@nixpkgs.nixlore.dev>
References: <503607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503607#pullrequestreview-4222797108
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

diff: https://github.com/containers/krunkit/compare/v1.1.1...v1.2.1

LGTM.

  nixpkgs-review
## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 503607`
Commit: [`4b61b6c206b189706e46c81851f65a1478129ae8`](https://github.com/NixOS/nixpkgs/commit/4b61b6c206b189706e46c81851f65a1478129ae8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4b61b6c206b189706e46c81851f65a1478129ae8..pull/503607/head))
Merge: [`1bf8e25b177a7a6bf094f6f1dc417db69144507b`](https://github.com/NixOS/nixpkgs/commit/1bf8e25b177a7a6bf094f6f1dc417db69144507b)

Logs: https://github.com/Hythera/nixpkgs-review-gha/actions/runs/25337135379

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 17 packages built:

- ansible-builder (python313Packages.ansible-builder)
- ansible-builder.dist (python313Packages.ansible-builder.dist)
- ansible-navigator
- ansible-navigator.dist
- colima
- krunkit
- libkrun-efi
- libkrun-efi.dev
- out-of-tree
- podman
- podman-desktop
- podman.man
- python314Packages.ansible-builder
- python314Packages.ansible-builder.dist
- ramalama
- ramalama.dist
- sh4d0wup

Reviewed-by: Hythera <Hythera@users.noreply.github.com>
