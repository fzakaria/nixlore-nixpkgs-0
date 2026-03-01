From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-25.11] sing-box: 1.12.20 -> 1.12.23
Date: Sun, 01 Mar 2026 11:58:17 +0000
Message-ID: <495500.c3979826621@nixpkgs.nixlore.dev>
In-Reply-To: <495500@nixpkgs.nixlore.dev>
References: <495500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495500#issuecomment-3979826621
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 495500 -p sing-box -p nixosTests.sing-box`
Commit: [`db343d984c141ddfe486294ae11f2cc27e7d53d9`](https://github.com/NixOS/nixpkgs/commit/db343d984c141ddfe486294ae11f2cc27e7d53d9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/db343d984c141ddfe486294ae11f2cc27e7d53d9..pull/495500/head))
Merge: [`0bd2986a49092b0d0e38398e1ad33f688ccff2b1`](https://github.com/NixOS/nixpkgs/commit/0bd2986a49092b0d0e38398e1ad33f688ccff2b1)

Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/22542788845

---
### `x86_64-linux`

  :white_check_mark: 1 test built:

- nixosTests.sing-box

  :white_check_mark: 1 package built:

- sing-box

---
### `aarch64-linux`

  :x: 1 package failed to build:

- nixosTests.sing-box

  :white_check_mark: 1 package built:

- sing-box

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- sing-box

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- sing-box
