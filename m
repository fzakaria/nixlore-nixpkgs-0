From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aacgain: fix build on darwin and add update script
Date: Sat, 16 May 2026 13:22:21 +0000
Message-ID: <520904.c4466978612@nixpkgs.nixlore.dev>
In-Reply-To: <520904@nixpkgs.nixlore.dev>
References: <520904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520904#issuecomment-4466978612
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 520904`
Commit: [`ad1f89855e395548eae5c1fb848421ef130fed75`](https://github.com/NixOS/nixpkgs/commit/ad1f89855e395548eae5c1fb848421ef130fed75) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ad1f89855e395548eae5c1fb848421ef130fed75..pull/520904/head))
Merge: [`a5d7b3c21dffd07446200b50f776249e18e5736c`](https://github.com/NixOS/nixpkgs/commit/a5d7b3c21dffd07446200b50f776249e18e5736c)

Logs: https://github.com/delafthi/nixpkgs-review-gha/actions/runs/25962643149

---
### `x86_64-linux`

  :white_check_mark: 12 packages built:

- aacgain
- beets (python313Packages.beets)
- beets.dist (python313Packages.beets.dist)
- python313Packages.beetcamp
- python313Packages.beetcamp.dist
- python314Packages.beetcamp
- python314Packages.beetcamp.dist
- python314Packages.beets
- python314Packages.beets.dist
- redlist
- redlist.dist
- supergee

---
### `aarch64-linux`

  :white_check_mark: 12 packages built:

- aacgain
- beets (python313Packages.beets)
- beets.dist (python313Packages.beets.dist)
- python313Packages.beetcamp
- python313Packages.beetcamp.dist
- python314Packages.beetcamp
- python314Packages.beetcamp.dist
- python314Packages.beets
- python314Packages.beets.dist
- redlist
- redlist.dist
- supergee

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python314Packages.beetcamp
- python314Packages.beetcamp.dist
- python314Packages.beets
- python314Packages.beets.dist

  :white_check_mark: 7 packages built:

- aacgain
- beets (python313Packages.beets)
- beets.dist (python313Packages.beets.dist)
- python313Packages.beetcamp
- python313Packages.beetcamp.dist
- redlist
- redlist.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 11 packages built:

- aacgain
- beets (python313Packages.beets)
- beets.dist (python313Packages.beets.dist)
- python313Packages.beetcamp
- python313Packages.beetcamp.dist
- python314Packages.beetcamp
- python314Packages.beetcamp.dist
- python314Packages.beets
- python314Packages.beets.dist
- redlist
- redlist.dist
