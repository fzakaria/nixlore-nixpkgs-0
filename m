From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] {gns3-server,gns3-gui}: 2.2.59 -> 2.2.61
Date: Wed, 11 Nov 2026 03:45:16 +0000
Message-ID: <586239.c6786394586@nixpkgs.nixlore.dev>
In-Reply-To: <586239@nixpkgs.nixlore.dev>
References: <586239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586239#issuecomment-6786394586
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`272fbe1`](https://github.com/Defelo/nixpkgs-review-gha/commit/272fbe1ae308c5076fed59d02e08627e9e6fd39f))

Command: `nixpkgs-review pr 586239 --tests`
Commit: [`34136d44ed72cf69f6ba5beac52bb8efcfc5376b`](https://github.com/NixOS/nixpkgs/commit/34136d44ed72cf69f6ba5beac52bb8efcfc5376b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/34136d44ed72cf69f6ba5beac52bb8efcfc5376b..pull/586239/head))
Merge: [`9f6e9430645c1c42112a91f9dc6e08479c88be8e`](https://github.com/NixOS/nixpkgs/commit/9f6e9430645c1c42112a91f9dc6e08479c88be8e)

Triggered by @anthonyroussel (220084)
Logs: https://github.com/anthonyroussel/nixpkgs-review-gha/actions/runs/42954284100/attempts/1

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
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
