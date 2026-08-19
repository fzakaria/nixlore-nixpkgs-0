From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gfan: modernize, 0.7->0.8beta
Date: Wed, 19 Aug 2026 03:09:44 +0000
Message-ID: <554108.c5337026361@nixpkgs.nixlore.dev>
In-Reply-To: <554108@nixpkgs.nixlore.dev>
References: <554108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554108#issuecomment-5337026361
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`def992f`](https://github.com/Defelo/nixpkgs-review-gha/commit/def992fc38d6c7fc93598c8af7c0ab519b547460))

Command: `nixpkgs-review pr 554108`
Commit: [`4aa71f2adf345d2d899a8ea7c3dc1f64e8187bef`](https://github.com/NixOS/nixpkgs/commit/4aa71f2adf345d2d899a8ea7c3dc1f64e8187bef) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4aa71f2adf345d2d899a8ea7c3dc1f64e8187bef..pull/554108/head))
Merge: [`dd974e9f0fa61697f3c36cd6cfa52c292acbccca`](https://github.com/NixOS/nixpkgs/commit/dd974e9f0fa61697f3c36cd6cfa52c292acbccca)

Triggered by @coolcuber (35880825)
Logs: https://github.com/coolcuber/nixpkgs-review-gha/actions/runs/32196696537/attempts/1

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
:x: 3 packages failed to build:

- macaulay2
- sage
- sageWithDoc
:white_check_mark: 3 packages built:

- gfan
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
