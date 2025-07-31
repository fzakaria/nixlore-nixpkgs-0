From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] typescript: 5.8.3 -> 5.9.2 with adding patch for ags_1
Date: Thu, 31 Jul 2025 19:43:51 +0000
Message-ID: <429933.r3076694594@nixpkgs.nixlore.dev>
In-Reply-To: <429933@nixpkgs.nixlore.dev>
References: <429933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429933#pullrequestreview-3076694594
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All rebuilds for TypeScript package takes longtime. So I only tested to build `ags_1` in this PR. TypeScript rebuild result is shared in https://github.com/NixOS/nixpkgs/pull/429915#pullrequestreview-3076687303

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 429933 --package ags_1 --package typescript`
Commit: `e2270e022f9bb84a2ad8f23ad06c6388e7538110`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- ags_1
- typescript

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- ags_1
- typescript

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- typescript

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- typescript
