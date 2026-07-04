From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-about: 0.9.0 -> 0.9.1
Date: Sat, 04 Jul 2026 06:49:36 +0000
Message-ID: <538130.c4881039846@nixpkgs.nixlore.dev>
In-Reply-To: <538130@nixpkgs.nixlore.dev>
References: <538130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538130#issuecomment-4881039846
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`da739d6`](https://github.com/Defelo/nixpkgs-review-gha/commit/da739d6f8aa042c58076aabe30a01639b6ded021))

Command: `nixpkgs-review pr 538130`
Commit: [`4b055d143379e4315112cd51e1b0c7fff69ee3a1`](https://github.com/NixOS/nixpkgs/commit/4b055d143379e4315112cd51e1b0c7fff69ee3a1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4b055d143379e4315112cd51e1b0c7fff69ee3a1..pull/538130/head))
Merge: [`b4fd38e5dc97326ee7ca45e867e0f48e488c6713`](https://github.com/NixOS/nixpkgs/commit/b4fd38e5dc97326ee7ca45e867e0f48e488c6713)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/28697477313/attempts/1

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- gram
- graphite
- tracexec
- zed-editor
- zed-editor-fhs

  :white_check_mark: 2 packages built:

- alcom
- cargo-about

---
### `aarch64-linux`

  :x: 5 packages failed to build:

- gram
- graphite
- tracexec
- zed-editor
- zed-editor-fhs

  :white_check_mark: 2 packages built:

- alcom
- cargo-about

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- gram
- zed-editor

  :white_check_mark: 1 package built:

- cargo-about
