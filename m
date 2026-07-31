From: "octvs" <octvs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.arxiv: fix build w/ relaxed deps
Date: Fri, 31 Jul 2026 17:23:11 +0000
Message-ID: <547832.c5145668349@nixpkgs.nixlore.dev>
In-Reply-To: <547832@nixpkgs.nixlore.dev>
References: <547832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547832#issuecomment-5145668349
X-GitHub-Login: octvs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 547832`
Commit: `c69ad695b2c49bd64e2e911180acb0e1896f9b2a`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- python313Packages.papis

  :white_check_mark: 2 packages built:

- python313Packages.arxiv
- python314Packages.arxiv

`papis` failure needs some additional fixes which I will submit in a separate PR.
