From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kmscon: spawn kmscon on tty1 only if the display manager is disabled
Date: Sun, 24 May 2026 09:50:53 +0000
Message-ID: <523569.c4528016084@nixpkgs.nixlore.dev>
In-Reply-To: <523569@nixpkgs.nixlore.dev>
References: <523569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523569#issuecomment-4528016084
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 523569 -a nixosTests.kmscon`
Commit: [`bb3a1a9fc2234e841d55c69c34cf5b6e41ec482d`](https://github.com/NixOS/nixpkgs/commit/bb3a1a9fc2234e841d55c69c34cf5b6e41ec482d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bb3a1a9fc2234e841d55c69c34cf5b6e41ec482d..pull/523569/head))
Merge: [`28d078f16ff83fad17151ca6c3a8d62c1f4ea84a`](https://github.com/NixOS/nixpkgs/commit/28d078f16ff83fad17151ca6c3a8d62c1f4ea84a)

Logs: https://github.com/ccicnce113424/nixpkgs-review-gha/actions/runs/26357972123

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 test built:

- nixosTests.kmscon
