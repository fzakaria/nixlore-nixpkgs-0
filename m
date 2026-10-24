From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.tkinter-gl: build tkgl against correct tcl/tk version
Date: Sat, 24 Oct 2026 20:07:47 +0000
Message-ID: <577646.c6388951826@nixpkgs.nixlore.dev>
In-Reply-To: <577646@nixpkgs.nixlore.dev>
References: <577646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577646#issuecomment-6388951826
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result for [#577646](https://github.com/NixOS/nixpkgs/pull/577646)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c28ca54`](https://github.com/Defelo/nixpkgs-review-gha/commit/c28ca54ed1671ec15dbe3bee1313d65117b09bd1))

Command: `nixpkgs-review pr 577646`
Commit: [`5db7abf0e86ce5fb82ef3031a26526cdbdb788d8`](https://github.com/NixOS/nixpkgs/commit/5db7abf0e86ce5fb82ef3031a26526cdbdb788d8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5db7abf0e86ce5fb82ef3031a26526cdbdb788d8..pull/577646/head))
Merge: [`b5aced2c8b2e03e3833e74d090e9a7ea159c94dc`](https://github.com/NixOS/nixpkgs/commit/b5aced2c8b2e03e3833e74d090e9a7ea159c94dc)

Logs: https://github.com/alejo7797/nixpkgs-review-gha/actions/runs/40127487588/attempts/1

---
### `x86_64-linux`

  :fast_forward: 1 package present in ofBorgs evaluation, but not found in the checkout:

- tkgl

  :white_check_mark: 7 packages built:

- python313Packages.tkinter-gl
- python314Packages.tkinter-gl
- snappy-topology
- tcl8Packages.tkgl
- tcl9Packages.tkgl
- python314Packages.snappy
- python313Packages.snappy

---
### `aarch64-linux`

  :fast_forward: 1 package present in ofBorgs evaluation, but not found in the checkout:

- tkgl

  :white_check_mark: 7 packages built:

- python313Packages.tkinter-gl
- python314Packages.tkinter-gl
- snappy-topology
- tcl8Packages.tkgl
- tcl9Packages.tkgl
- python314Packages.snappy
- python313Packages.snappy

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :fast_forward: 1 package present in ofBorgs evaluation, but not found in the checkout:

- tkgl

  :white_check_mark: 7 packages built:

- python313Packages.snappy
- python313Packages.tkinter-gl
- python314Packages.snappy
- python314Packages.tkinter-gl
- snappy-topology
- tcl8Packages.tkgl
- tcl9Packages.tkgl
