From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] muon: 0.5.0 -> 0.7.0
Date: Mon, 05 Oct 2026 14:43:04 +0000
Message-ID: <570533.c5996796473@nixpkgs.nixlore.dev>
In-Reply-To: <570533@nixpkgs.nixlore.dev>
References: <570533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570533#issuecomment-5996796473
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`05a4e6e`](https://github.com/Defelo/nixpkgs-review-gha/commit/05a4e6e907ce02de573db6baa593b7f95a0a7deb))

Command: `nixpkgs-review pr 570533 --additional-package muon.tests`
Commit: [`29dcb8a45d0e87caf34a21a1e5aa32fa30c5adbc`](https://github.com/NixOS/nixpkgs/commit/29dcb8a45d0e87caf34a21a1e5aa32fa30c5adbc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/29dcb8a45d0e87caf34a21a1e5aa32fa30c5adbc..pull/570533/head))
Merge: [`0e6d6692005ce95504932d1419762f2965484074`](https://github.com/NixOS/nixpkgs/commit/0e6d6692005ce95504932d1419762f2965484074)

Triggered by @nekowinston (79978224)
Logs: https://github.com/nekowinston/nixpkgs-review-gha/actions/runs/37325755098/attempts/1

---
### `x86_64-linux`
:white_check_mark: 1 test built:

- muon.tests.test
:white_check_mark: 2 packages built:

- muon
- muonStandalone

---
### `aarch64-linux`
:white_check_mark: 1 test built:

- muon.tests.test
:white_check_mark: 2 packages built:

- muonStandalone
- muon

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- muon.tests.test
:white_check_mark: 2 packages built:

- muon
- muonStandalone
