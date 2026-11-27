From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.11] libyang: 3.13.6 -> 6.4.13, frr: patch to support libyang 6
Date: Fri, 27 Nov 2026 23:24:04 +0000
Message-ID: <594350.c7230111408@nixpkgs.nixlore.dev>
In-Reply-To: <594350@nixpkgs.nixlore.dev>
References: <594350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594350#issuecomment-7230111408
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`8925f21`](https://github.com/Defelo/nixpkgs-review-gha/commit/8925f21a4e4d590f5e8521c7b62ca684719ade7d))

Command: `nixpkgs-review pr 594350`
Commit: [`86c016fda68038fc1a81264120bcf4246f75dbf6`](https://github.com/NixOS/nixpkgs/commit/86c016fda68038fc1a81264120bcf4246f75dbf6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/86c016fda68038fc1a81264120bcf4246f75dbf6..pull/594350/head))
Merge: [`c969b2b0988be5afbef1d4317e7a9c536fb84894`](https://github.com/NixOS/nixpkgs/commit/c969b2b0988be5afbef1d4317e7a9c536fb84894)

Logs: https://github.com/magicquark/nixpkgs-review-gha/actions/runs/46081783678/attempts/1

---
### `x86_64-linux`

  :x: 1 package failed to build:

- frr

  :white_check_mark: 1 package built:

- libyang

---
### `aarch64-linux`

  :x: 1 package failed to build:

- frr

  :white_check_mark: 1 package built:

- libyang

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- libyang
