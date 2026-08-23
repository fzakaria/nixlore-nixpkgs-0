From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gfan: modernize, 0.7->0.8beta
Date: Sun, 23 Aug 2026 05:37:51 +0000
Message-ID: <554108.c5384443759@nixpkgs.nixlore.dev>
In-Reply-To: <554108@nixpkgs.nixlore.dev>
References: <554108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554108#issuecomment-5384443759
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0ab82d`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0ab82d778a1d560a28162740e63d23dad3e546c))

Command: `nixpkgs-review pr 554108`
Commit: [`4aa71f2adf345d2d899a8ea7c3dc1f64e8187bef`](https://github.com/NixOS/nixpkgs/commit/4aa71f2adf345d2d899a8ea7c3dc1f64e8187bef) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4aa71f2adf345d2d899a8ea7c3dc1f64e8187bef..pull/554108/head))
Merge: [`b17ff9ceb2cd54eed15905690ddd288793118392`](https://github.com/NixOS/nixpkgs/commit/b17ff9ceb2cd54eed15905690ddd288793118392)

Triggered by @coolcuber (35880825)
Logs: https://github.com/coolcuber/nixpkgs-review-gha/actions/runs/32610240734/attempts/1

---
### `x86_64-linux`
:x: 2 packages failed to build:

- sage
- sageWithDoc
:white_check_mark: 4 packages built:

- gfan
- macaulay2
- polymake
- singular

---
### `aarch64-linux`
:x: 2 packages failed to build:

- sage
- sageWithDoc
:white_check_mark: 4 packages built:

- gfan
- macaulay2
- polymake
- singular

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 2 packages failed to build:

- sage
- sageWithDoc
:white_check_mark: 3 packages built:

- gfan
- macaulay2
- singular
