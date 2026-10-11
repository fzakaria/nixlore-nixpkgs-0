From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] muon: add setup hook
Date: Sun, 11 Oct 2026 23:30:40 +0000
Message-ID: <446638.c6115126433@nixpkgs.nixlore.dev>
In-Reply-To: <446638@nixpkgs.nixlore.dev>
References: <446638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446638#issuecomment-6115126433
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`05a4e6e`](https://github.com/Defelo/nixpkgs-review-gha/commit/05a4e6e907ce02de573db6baa593b7f95a0a7deb))

Command: `nixpkgs-review pr 446638 --additional-package muon.tests`
Commit: [`849e0558c073a43457f44f0b22f2fb1bb07f717e`](https://github.com/NixOS/nixpkgs/commit/849e0558c073a43457f44f0b22f2fb1bb07f717e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/849e0558c073a43457f44f0b22f2fb1bb07f717e..pull/446638/head))
Merge: [`1149a664b2c77c26333b78525efc1442129e8b80`](https://github.com/NixOS/nixpkgs/commit/1149a664b2c77c26333b78525efc1442129e8b80)

Triggered by @nekowinston (79978224)
Logs: https://github.com/nekowinston/nixpkgs-review-gha/actions/runs/38183632453/attempts/1

---
### `x86_64-linux`
:white_check_mark: 2 tests built:

- muon.tests.test
- muon.tests.mpd
:white_check_mark: 2 packages built:

- muonStandalone
- muon

---
### `aarch64-linux`
:white_check_mark: 2 tests built:

- muon.tests.test
- muon.tests.mpd
:white_check_mark: 2 packages built:

- muonStandalone
- muon

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- muon
:white_check_mark: 2 tests built:

- muon.tests.mpd
- muon.tests.test
:white_check_mark: 1 package built:

- muonStandalone
