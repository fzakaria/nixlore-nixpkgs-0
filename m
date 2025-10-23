From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperscan: add cmakeFlags for CMake >= 3.5
Date: Thu, 23 Oct 2025 19:39:02 +0000
Message-ID: <450025.c3438813346@nixpkgs.nixlore.dev>
In-Reply-To: <450025@nixpkgs.nixlore.dev>
References: <450025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450025#issuecomment-3438813346
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 450025`
Commit: [`8fa90812c4512b3a7af663e1cd93a90c27c062a1`](https://github.com/NixOS/nixpkgs/commit/8fa90812c4512b3a7af663e1cd93a90c27c062a1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8fa90812c4512b3a7af663e1cd93a90c27c062a1..pull/450025/head))
Merge: [`c4677ee1e7ad6193e0cf6d4d871ba5bc8656be1d`](https://github.com/NixOS/nixpkgs/commit/c4677ee1e7ad6193e0cf6d4d871ba5bc8656be1d)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/18759422433

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python312Packages.hyperscan
- python312Packages.hyperscan.dist
- python313Packages.hyperscan
- python313Packages.hyperscan.dist

  :white_check_mark: 4 packages built:

- hyperscan
- hyperscan.dev
- rimsort
- todds

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.hyperscan
- python312Packages.hyperscan.dist
- python313Packages.hyperscan
- python313Packages.hyperscan.dist

  :white_check_mark: 2 packages built:

- hyperscan
- hyperscan.dev

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
