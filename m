From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-otcextensions: init at 0.32.29
Date: Mon, 09 Mar 2026 21:10:54 +0000
Message-ID: <484546.c4026939647@nixpkgs.nixlore.dev>
In-Reply-To: <484546@nixpkgs.nixlore.dev>
References: <484546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484546#issuecomment-4026939647
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

⬆️ Fixed the previous failing darwin build (ignored test requiring network)

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 484546`
Commit: [`d1a95689355e3bc3b5746d16972e3a5a042996e0`](https://github.com/NixOS/nixpkgs/commit/d1a95689355e3bc3b5746d16972e3a5a042996e0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d1a95689355e3bc3b5746d16972e3a5a042996e0..pull/484546/head))
Merge: [`a08195ecb2dcf6f3f6dceda5f721e39c8f3dfa11`](https://github.com/NixOS/nixpkgs/commit/a08195ecb2dcf6f3f6dceda5f721e39c8f3dfa11)

Logs: https://github.com/anthonyroussel/nixpkgs-review-gha/actions/runs/22872347612

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.python-otcextensions
- python313Packages.python-otcextensions.dist
- python314Packages.python-otcextensions
- python314Packages.python-otcextensions.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.python-otcextensions
- python313Packages.python-otcextensions.dist
- python314Packages.python-otcextensions
- python314Packages.python-otcextensions.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.python-otcextensions
- python313Packages.python-otcextensions.dist
- python314Packages.python-otcextensions
- python314Packages.python-otcextensions.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.python-otcextensions
- python313Packages.python-otcextensions.dist
- python314Packages.python-otcextensions
- python314Packages.python-otcextensions.dist
