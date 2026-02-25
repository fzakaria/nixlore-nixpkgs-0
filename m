From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yquake2: move icon to spec-compliant location and fix build with GCC 15
Date: Wed, 25 Feb 2026 16:23:27 +0000
Message-ID: <492744.c3960444601@nixpkgs.nixlore.dev>
In-Reply-To: <492744@nixpkgs.nixlore.dev>
References: <492744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492744#issuecomment-3960444601
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#492744](https://github.com/NixOS/nixpkgs/pull/492744)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 492744`
Commit: [`e7ba893f423c24d64d083aa2ce0259dd953c071c`](https://github.com/NixOS/nixpkgs/commit/e7ba893f423c24d64d083aa2ce0259dd953c071c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e7ba893f423c24d64d083aa2ce0259dd953c071c..pull/492744/head))
Merge: [`b6a1c73f524e1f4250f1ea266a77020486044cef`](https://github.com/NixOS/nixpkgs/commit/b6a1c73f524e1f4250f1ea266a77020486044cef)

Logs: https://github.com/piotrkwiecinski/nixpkgs-review-gha/actions/runs/22257781035

---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- yquake2
- yquake2-all-games
- yquake2-ctf
- yquake2-ground-zero
- yquake2-the-reckoning

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- yquake2
- yquake2-all-games
- yquake2-ctf
- yquake2-ground-zero
- yquake2-the-reckoning

---
### `x86_64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- yquake2-all-games
- yquake2-ground-zero
- yquake2-the-reckoning

  :white_check_mark: 2 packages built:

- yquake2
- yquake2-ctf

---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- yquake2-all-games
- yquake2-ground-zero
- yquake2-the-reckoning

  :white_check_mark: 2 packages built:

- yquake2
- yquake2-ctf
