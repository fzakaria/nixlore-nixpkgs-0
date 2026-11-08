From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.primp: fix build with system libs
Date: Sun, 08 Nov 2026 01:30:41 +0000
Message-ID: <584290.c6715643600@nixpkgs.nixlore.dev>
In-Reply-To: <584290@nixpkgs.nixlore.dev>
References: <584290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584290#issuecomment-6715643600
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`56d60b8`](https://github.com/Defelo/nixpkgs-review-gha/commit/56d60b811158e3222c0a234ea84bc671fe3ad56c))

Command: `nixpkgs-review pr 584290`
Commit: [`b9eb668f72ae56cfbb69190682086d82ca73f61b`](https://github.com/NixOS/nixpkgs/commit/b9eb668f72ae56cfbb69190682086d82ca73f61b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b9eb668f72ae56cfbb69190682086d82ca73f61b..pull/584290/head))
Merge: [`208b84a01308812d87c0d6e636e60f5c60fbdd8b`](https://github.com/NixOS/nixpkgs/commit/208b84a01308812d87c0d6e636e60f5c60fbdd8b)

Logs: https://github.com/hesiod/nixpkgs-review-gha/actions/runs/42432480688/attempts/1

---
### `x86_64-linux`

  :x: 1 package still failing to build (also failed on master):

- open-webui

  :white_check_mark: 6 packages built:

- python313Packages.ddgs
- python313Packages.primp
- python314Packages.ddgs
- python314Packages.primp
- xsser
- oterm

---
### `aarch64-linux`

  :x: 1 package still failing to build (also failed on master):

- open-webui

  :white_check_mark: 6 packages built:

- python313Packages.ddgs
- python313Packages.primp
- python314Packages.ddgs
- python314Packages.primp
- xsser
- oterm

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package still failing to build (also failed on master):

- open-webui

  :white_check_mark: 5 packages built:

- oterm
- python313Packages.ddgs
- python313Packages.primp
- python314Packages.ddgs
- python314Packages.primp
