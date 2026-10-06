From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gfal2: fix enablePluginStatus.dcap (don't rely on dcap.meta.broken)
Date: Tue, 06 Oct 2026 14:16:04 +0000
Message-ID: <570894.c6018224500@nixpkgs.nixlore.dev>
In-Reply-To: <570894@nixpkgs.nixlore.dev>
References: <570894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570894#issuecomment-6018224500
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0ab82d`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0ab82d778a1d560a28162740e63d23dad3e546c))

Command: `nixpkgs-review pr 570894 -a gfal2.tests -a gfal2-util.tests`
Commit: [`f8f2888166629b83f540718325b21e7394514ea9`](https://github.com/NixOS/nixpkgs/commit/f8f2888166629b83f540718325b21e7394514ea9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f8f2888166629b83f540718325b21e7394514ea9..pull/570894/head))
Merge: [`5f8796e5b348a56202894abc92860c0471624e94`](https://github.com/NixOS/nixpkgs/commit/5f8796e5b348a56202894abc92860c0471624e94)

Triggered by @ShamrockLee (44064051)
Logs: https://github.com/ShamrockLee/nixpkgs-review-gha/actions/runs/37476102498/attempts/1

---
### `x86_64-linux`
:white_check_mark: 18 packages built:

- gfal2
- gfal2-util (python314Packages.gfal2-util)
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
- python313Packages.gfal2-python
- python313Packages.gfal2-util
- python313Packages.rucio
- python314Packages.gfal2-python
- python314Packages.rucio
- rucio

---
### `aarch64-linux`
:white_check_mark: 18 packages built:

- gfal2
- gfal2-util (python314Packages.gfal2-util)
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
- python313Packages.gfal2-python
- python313Packages.gfal2-util
- python313Packages.rucio
- python314Packages.gfal2-python
- python314Packages.rucio
- rucio

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 16 packages built:

- gfal2
- gfal2-util (python314Packages.gfal2-util)
- gfal2-util.tests.test-copy-dir-xrootd
- gfal2-util.tests.test-copy-file-xrootd
- gfal2-util.tests.test-ls-dir-xrootd
- gfal2.tests.gfal2-file
- gfal2.tests.gfal2-http
- gfal2.tests.gfal2-minimal
- gfal2.tests.gfal2-sftp
- gfal2.tests.gfal2-xrootd
- python313Packages.gfal2-python
- python313Packages.gfal2-util
- python313Packages.rucio
- python314Packages.gfal2-python
- python314Packages.rucio
- rucio
