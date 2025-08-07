From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-25.05] tuned: init at 2.25.1
Date: Thu, 07 Aug 2025 00:30:04 +0000
Message-ID: <430398.c3162024769@nixpkgs.nixlore.dev>
In-Reply-To: <430398@nixpkgs.nixlore.dev>
References: <430398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430398#issuecomment-3162024769
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#430398](https://github.com/NixOS/nixpkgs/pull/430398)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 430398 `

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/16791880816

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 3 packages built:

- tuned
- tuned.doc
- tuned.man

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 3 packages built:

- tuned
- tuned.doc
- tuned.man

## `nixpkgs-review` result for [#430398](https://github.com/NixOS/nixpkgs/pull/430398)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 430398  -p nixosTests.tuned`

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/16791883885

---
### `x86_64-linux`

  :white_check_mark: 1 test built:

- nixosTests.tuned

---
### `aarch64-linux`

  :white_check_mark: 1 test built:

- nixosTests.tuned
