From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cadical: 2.2.0 -> 3.0.0
Date: Sun, 25 Jan 2026 01:51:57 +0000
Message-ID: <480637.r3703081539@nixpkgs.nixlore.dev>
In-Reply-To: <480637@nixpkgs.nixlore.dev>
References: <480637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480637#pullrequestreview-3703081539
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 480637`
Commit: `e5e5ff045d52d071f0ea6fb73459bc127b79f846`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- klee

  :white_check_mark: 12 packages built:

- cadical
- cadical.dev
- cadical.lib
- cadical_2
- cadical_2.dev
- cadical_2.lib
- lean4
- nixpkgs-manual
- stp (python313Packages.stp)
- stp.dev (python313Packages.stp.dev)
- python314Packages.stp
- python314Packages.stp.dev

klee breakage was preexisting, lgtm.

Reviewed-by: numinit <numinit@users.noreply.github.com>
