From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] {gns3-server,gns3-gui}: 2.2.59 -> 2.2.61
Date: Thu, 12 Nov 2026 06:14:34 +0000
Message-ID: <586239.c6816247817@nixpkgs.nixlore.dev>
In-Reply-To: <586239@nixpkgs.nixlore.dev>
References: <586239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586239#issuecomment-6816247817
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`272fbe1`](https://github.com/Defelo/nixpkgs-review-gha/commit/272fbe1ae308c5076fed59d02e08627e9e6fd39f))

Command: `nixpkgs-review pr 586239 --tests`
Commit: [`90a7d778f6c4554d4376931efd849d43214b5320`](https://github.com/NixOS/nixpkgs/commit/90a7d778f6c4554d4376931efd849d43214b5320) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/90a7d778f6c4554d4376931efd849d43214b5320..pull/586239/head))
Merge: [`f79f0eeedcf4f762f47fd8709b54ed5f9b4806b7`](https://github.com/NixOS/nixpkgs/commit/f79f0eeedcf4f762f47fd8709b54ed5f9b4806b7)

Triggered by @anthonyroussel (220084)
Logs: https://github.com/anthonyroussel/nixpkgs-review-gha/actions/runs/43165479745/attempts/1

---
### `x86_64-linux`
:white_check_mark: 3 tests built:

- gns3-gui.tests.version
- gns3-server.tests.version
- gns3-server.tests.gns3-server
:white_check_mark: 2 packages built:

- gns3-server
- gns3-gui

---
### `aarch64-linux`
:white_check_mark: 2 tests built:

- gns3-gui.tests.version
- gns3-server.tests.version
:white_check_mark: 2 packages built:

- gns3-server
- gns3-gui
:grey_question: 1 package not supported on this runner:

- gns3-server.tests.gns3-server

---
### `aarch64-darwin` (sandbox = true)
:white_check_mark: 2 tests built:

- gns3-gui.tests.version
- gns3-server.tests.version
:white_check_mark: 2 packages built:

- gns3-gui
- gns3-server
:grey_question: 1 package not supported on this runner:

- gns3-server.tests.gns3-server
