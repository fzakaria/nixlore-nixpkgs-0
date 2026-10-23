From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.tkinter-gl: build tkgl against correct tcl/tk version
Date: Fri, 23 Oct 2026 04:53:41 +0000
Message-ID: <577646.c6357690816@nixpkgs.nixlore.dev>
In-Reply-To: <577646@nixpkgs.nixlore.dev>
References: <577646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577646#issuecomment-6357690816
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result for [#577646](https://github.com/NixOS/nixpkgs/pull/577646)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c28ca54`](https://github.com/Defelo/nixpkgs-review-gha/commit/c28ca54ed1671ec15dbe3bee1313d65117b09bd1))

Command: `nixpkgs-review pr 577646`
Commit: [`d8f58fd1f69fa13ed4e91f7dc073748c7115bcd7`](https://github.com/NixOS/nixpkgs/commit/d8f58fd1f69fa13ed4e91f7dc073748c7115bcd7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d8f58fd1f69fa13ed4e91f7dc073748c7115bcd7..pull/577646/head))
Merge: [`509aea347fe044ddc8e666ea93c6216ec8f81d63`](https://github.com/NixOS/nixpkgs/commit/509aea347fe044ddc8e666ea93c6216ec8f81d63)

Logs: https://github.com/alejo7797/nixpkgs-review-gha/actions/runs/39901178177/attempts/1

---
### `x86_64-linux`

  :fast_forward: 1 package present in ofBorgs evaluation, but not found in the checkout:

- tkgl

  :white_check_mark: 5 packages built:

- python313Packages.tkinter-gl
- python314Packages.tkinter-gl
- python314Packages.snappy
- python313Packages.snappy
- snappy-topology

---
### `aarch64-linux`

  :fast_forward: 1 package present in ofBorgs evaluation, but not found in the checkout:

- tkgl

  :white_check_mark: 5 packages built:

- python313Packages.tkinter-gl
- python314Packages.tkinter-gl
- snappy-topology
- python314Packages.snappy
- python313Packages.snappy

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :fast_forward: 1 package present in ofBorgs evaluation, but not found in the checkout:

- tkgl

  :white_check_mark: 5 packages built:

- python313Packages.snappy
- python313Packages.tkinter-gl
- python314Packages.snappy
- python314Packages.tkinter-gl
- snappy-topology
