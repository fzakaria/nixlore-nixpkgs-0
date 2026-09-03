From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xeus-cpp: fix on darwin
Date: Thu, 03 Sep 2026 21:54:04 +0000
Message-ID: <559313.c5532637619@nixpkgs.nixlore.dev>
In-Reply-To: <559313@nixpkgs.nixlore.dev>
References: <559313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559313#issuecomment-5532637619
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`1426eb0`](https://github.com/Defelo/nixpkgs-review-gha/commit/1426eb0f2432c16ca2c139c349835d0584dfdcf8))

Command: `nixpkgs-review pr 559313`
Commit: [`5b51531cbb23040f02b86a5ee083726016e1a4df`](https://github.com/NixOS/nixpkgs/commit/5b51531cbb23040f02b86a5ee083726016e1a4df) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5b51531cbb23040f02b86a5ee083726016e1a4df..pull/559313/head))
Merge: [`c0d562ae1e3b68b61599afb4a33690a5a7703767`](https://github.com/NixOS/nixpkgs/commit/c0d562ae1e3b68b61599afb4a33690a5a7703767)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/33808318360/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- cpp-interop
- xeus-cpp

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- cpp-interop
- xeus-cpp

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package still failing to build (also failed on master):

- xeus-cpp

  :white_check_mark: 1 package built:

- cpp-interop
