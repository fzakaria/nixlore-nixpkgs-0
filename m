From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {gsoap,voms}: enable on darwin
Date: Fri, 19 Dec 2025 12:06:34 +0000
Message-ID: <471093.c3674830166@nixpkgs.nixlore.dev>
In-Reply-To: <471093@nixpkgs.nixlore.dev>
References: <471093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471093#issuecomment-3674830166
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 471093 -p gfal2-util -p python312Packages.gfal2-util -p python313Packages.gfal2-util -a gfal2-util.tests -a gfal2.tests`
Commit: [`f3a668ee61a803323d40c6b64a5d16eae1189152`](https://github.com/NixOS/nixpkgs/commit/f3a668ee61a803323d40c6b64a5d16eae1189152) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f3a668ee61a803323d40c6b64a5d16eae1189152..pull/471093/head))
Merge: [`799a473b0c072514103802aada54aaf3effc716a`](https://github.com/NixOS/nixpkgs/commit/799a473b0c072514103802aada54aaf3effc716a)

Logs: https://github.com/ShamrockLee/nixpkgs-review-gha/actions/runs/20368538806

---
### `x86_64-linux`

  :white_check_mark: 14 packages built:

- gfal2-util
- gfal2-util.dist (gfal2-util.dist.dist)
- gfal2-util.tests.test-copy-dir-xrootd
- gfal2-util.tests.test-copy-file-xrootd
- gfal2-util.tests.test-ls-dir-xrootd
- gfal2.tests.gfal2-dcap
- gfal2.tests.gfal2-file
- gfal2.tests.gfal2-http
- gfal2.tests.gfal2-minimal
- gfal2.tests.gfal2-mock
- gfal2.tests.gfal2-sftp
- gfal2.tests.gfal2-xrootd
- python312Packages.gfal2-util
- python312Packages.gfal2-util.dist (python312Packages.gfal2-util.dist.dist)

---
### `aarch64-linux`

  :white_check_mark: 14 packages built:

- gfal2-util
- gfal2-util.dist (gfal2-util.dist.dist)
- gfal2-util.tests.test-copy-dir-xrootd
- gfal2-util.tests.test-copy-file-xrootd
- gfal2-util.tests.test-ls-dir-xrootd
- gfal2.tests.gfal2-dcap
- gfal2.tests.gfal2-file
- gfal2.tests.gfal2-http
- gfal2.tests.gfal2-minimal
- gfal2.tests.gfal2-mock
- gfal2.tests.gfal2-sftp
- gfal2.tests.gfal2-xrootd
- python312Packages.gfal2-util
- python312Packages.gfal2-util.dist (python312Packages.gfal2-util.dist.dist)

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 12 packages built:

- gfal2-util
- gfal2-util.dist (gfal2-util.dist.dist)
- gfal2-util.tests.test-copy-dir-xrootd
- gfal2-util.tests.test-copy-file-xrootd
- gfal2-util.tests.test-ls-dir-xrootd
- gfal2.tests.gfal2-file
- gfal2.tests.gfal2-http
- gfal2.tests.gfal2-minimal
- gfal2.tests.gfal2-sftp
- gfal2.tests.gfal2-xrootd
- python312Packages.gfal2-util
- python312Packages.gfal2-util.dist (python312Packages.gfal2-util.dist.dist)

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 12 packages built:

- gfal2-util
- gfal2-util.dist (gfal2-util.dist.dist)
- gfal2-util.tests.test-copy-dir-xrootd
- gfal2-util.tests.test-copy-file-xrootd
- gfal2-util.tests.test-ls-dir-xrootd
- gfal2.tests.gfal2-file
- gfal2.tests.gfal2-http
- gfal2.tests.gfal2-minimal
- gfal2.tests.gfal2-sftp
- gfal2.tests.gfal2-xrootd
- python312Packages.gfal2-util
- python312Packages.gfal2-util.dist (python312Packages.gfal2-util.dist.dist)
