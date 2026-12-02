From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.{angr,declib}: fix build with pycparser 3.12
Date: Wed, 02 Dec 2026 11:19:08 +0000
Message-ID: <596528.c7343747814@nixpkgs.nixlore.dev>
In-Reply-To: <596528@nixpkgs.nixlore.dev>
References: <596528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596528#issuecomment-7343747814
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`25f82fc`](https://github.com/Defelo/nixpkgs-review-gha/commit/25f82fc95ba922d5f59e31796567a510b87d7682))

Command: `nixpkgs-review pr 596528`
Commit: [`9da781ac49c9c0c62abc0fcc5d248b7aec73964b`](https://github.com/NixOS/nixpkgs/commit/9da781ac49c9c0c62abc0fcc5d248b7aec73964b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9da781ac49c9c0c62abc0fcc5d248b7aec73964b..pull/596528/head))
Merge: [`30fef9bf9376cade8d7d479ed31ed643580d1ed0`](https://github.com/NixOS/nixpkgs/commit/30fef9bf9376cade8d7d479ed31ed643580d1ed0)

Triggered by @alexandru0-dev (45104896)
Logs: https://github.com/alexandru0-dev/nixpkgs-review-gha/actions/runs/46867148079/attempts/1

---
### `x86_64-linux`
:x: 1 package failed to build:

- angr-management
:white_check_mark: 6 packages built:

- python313Packages.angr
- python313Packages.angrcli
- python313Packages.angrop
- python314Packages.angr
- python314Packages.angrcli
- python314Packages.angrop

---
### `aarch64-linux`
:x: 1 package failed to build:

- angr-management
:white_check_mark: 6 packages built:

- python313Packages.angr
- python313Packages.angrcli
- python313Packages.angrop
- python314Packages.angr
- python314Packages.angrcli
- python314Packages.angrop

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 6 packages built:

- python313Packages.angr
- python313Packages.angrcli
- python313Packages.angrop
- python314Packages.angr
- python314Packages.angrcli
- python314Packages.angrop
