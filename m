From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trailbase: fix build due to system libraries
Date: Tue, 10 Nov 2026 07:36:59 +0000
Message-ID: <585320.c6761779816@nixpkgs.nixlore.dev>
In-Reply-To: <585320@nixpkgs.nixlore.dev>
References: <585320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585320#issuecomment-6761779816
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`e9e0d4e`](https://github.com/Defelo/nixpkgs-review-gha/commit/e9e0d4ed67929fb223fc0f71f06b73495e6ea4d1))

Command: `nixpkgs-review pr 585320`
Commit: [`29cd9b7963127237b3f0ea57851116ba499e490d`](https://github.com/NixOS/nixpkgs/commit/29cd9b7963127237b3f0ea57851116ba499e490d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/29cd9b7963127237b3f0ea57851116ba499e490d..pull/585320/head))
Merge: [`43564003947e11db020030d59c0e6401b401c13e`](https://github.com/NixOS/nixpkgs/commit/43564003947e11db020030d59c0e6401b401c13e)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/42772388218/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.trailbase
- python314Packages.trailbase
- trailbase

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.trailbase
- python314Packages.trailbase
- trailbase

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- python313Packages.trailbase
- python314Packages.trailbase
- trailbase
