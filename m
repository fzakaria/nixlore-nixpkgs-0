From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gfal2: fix enablePluginStatus.dcap (don't rely on dcap.meta.broken)
Date: Tue, 06 Oct 2026 16:23:39 +0000
Message-ID: <570894.c6020654286@nixpkgs.nixlore.dev>
In-Reply-To: <570894@nixpkgs.nixlore.dev>
References: <570894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570894#issuecomment-6020654286
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0ab82d`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0ab82d778a1d560a28162740e63d23dad3e546c))

Command: `nixpkgs-review pr 570894 -a gfal2.tests -a gfal2-util.tests`
Commit: [`43f68b0b7d238ba07da636346c6290fd67d0d287`](https://github.com/NixOS/nixpkgs/commit/43f68b0b7d238ba07da636346c6290fd67d0d287) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/43f68b0b7d238ba07da636346c6290fd67d0d287..pull/570894/head))
Merge: [`ebba432c5a08ce3713b8e2c0b31fd23f3a57e614`](https://github.com/NixOS/nixpkgs/commit/ebba432c5a08ce3713b8e2c0b31fd23f3a57e614)

Triggered by @ShamrockLee (44064051)
Logs: https://github.com/ShamrockLee/nixpkgs-review-gha/actions/runs/37476102498/attempts/2

---
### `x86_64-linux`
:white_check_mark: 10 packages built:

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

---
### `aarch64-linux`
:white_check_mark: 10 packages built:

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

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 8 packages built:

- gfal2-util.tests.test-copy-dir-xrootd
- gfal2-util.tests.test-copy-file-xrootd
- gfal2-util.tests.test-ls-dir-xrootd
- gfal2.tests.gfal2-file
- gfal2.tests.gfal2-http
- gfal2.tests.gfal2-minimal
- gfal2.tests.gfal2-sftp
- gfal2.tests.gfal2-xrootd
