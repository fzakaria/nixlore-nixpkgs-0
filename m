From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.xstatic-{jquery-ui,jquery-file-upload}: fix builds
Date: Thu, 29 Oct 2026 19:23:11 +0000
Message-ID: <580340.c6506233736@nixpkgs.nixlore.dev>
In-Reply-To: <580340@nixpkgs.nixlore.dev>
References: <580340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580340#issuecomment-6506233736
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`49eb906`](https://github.com/Defelo/nixpkgs-review-gha/commit/49eb906bd8207a0a80613f963fbd9cc908518754))

Command: `nixpkgs-review pr 580340`
Commit: [`94c82f582c1ecbe5211686c96795542da0d3f179`](https://github.com/NixOS/nixpkgs/commit/94c82f582c1ecbe5211686c96795542da0d3f179) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/94c82f582c1ecbe5211686c96795542da0d3f179..pull/580340/head))
Merge: [`8018ba041ff0c930e03bc93134c64a454a620efa`](https://github.com/NixOS/nixpkgs/commit/8018ba041ff0c930e03bc93134c64a454a620efa)

Triggered by @NickCao (15247171)
Logs: https://github.com/NickCao/nixpkgs-review-gha/actions/runs/40938919356/attempts/1

---
### `x86_64-linux`
:x: 1 package failed to build:

- bepasty
:white_check_mark: 4 packages built:

- python313Packages.xstatic-jquery-ui
- python314Packages.xstatic-jquery-file-upload
- python314Packages.xstatic-jquery-ui
- python313Packages.xstatic-jquery-file-upload

---
### `aarch64-linux`
:x: 1 package failed to build:

- bepasty
:white_check_mark: 4 packages built:

- python313Packages.xstatic-jquery-file-upload
- python314Packages.xstatic-jquery-file-upload
- python313Packages.xstatic-jquery-ui
- python314Packages.xstatic-jquery-ui

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- bepasty
:white_check_mark: 4 packages built:

- python313Packages.xstatic-jquery-file-upload
- python313Packages.xstatic-jquery-ui
- python314Packages.xstatic-jquery-file-upload
- python314Packages.xstatic-jquery-ui
