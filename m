From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.approvaltests: 14.6.0 -> 15.0.0
Date: Sat, 19 Jul 2025 13:34:23 +0000
Message-ID: <425644.c3092355116@nixpkgs.nixlore.dev>
In-Reply-To: <425644@nixpkgs.nixlore.dev>
References: <425644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425644#issuecomment-3092355116
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failures (with sandboxing only) on aarch64-darwin are unrelated.

## `nixpkgs-review` result for [#425644](https://github.com/NixOS/nixpkgs/pull/425644)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 425644 `

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/16389069998

---
### `x86_64-linux`

  :white_check_mark: 28 packages built:

- python312Packages.approval-utilities
- python312Packages.approval-utilities.dist
- python312Packages.approvaltests
- python312Packages.approvaltests.dist
- python312Packages.robotframework-assertion-engine
- python312Packages.robotframework-assertion-engine.dist
- python312Packages.robotframework-databaselibrary
- python312Packages.robotframework-databaselibrary.dist
- python312Packages.robotframework-pythonlibcore
- python312Packages.robotframework-pythonlibcore.dist
- python312Packages.robotframework-selenium2library
- python312Packages.robotframework-selenium2library.dist
- python312Packages.robotframework-seleniumlibrary
- python312Packages.robotframework-seleniumlibrary.dist
- python313Packages.approval-utilities
- python313Packages.approval-utilities.dist
- python313Packages.approvaltests
- python313Packages.approvaltests.dist
- python313Packages.robotframework-assertion-engine
- python313Packages.robotframework-assertion-engine.dist
- python313Packages.robotframework-databaselibrary
- python313Packages.robotframework-databaselibrary.dist
- python313Packages.robotframework-pythonlibcore
- python313Packages.robotframework-pythonlibcore.dist
- python313Packages.robotframework-selenium2library
- python313Packages.robotframework-selenium2library.dist
- python313Packages.robotframework-seleniumlibrary
- python313Packages.robotframework-seleniumlibrary.dist

---
### `aarch64-linux`

  :white_check_mark: 28 packages built:

- python312Packages.approval-utilities
- python312Packages.approval-utilities.dist
- python312Packages.approvaltests
- python312Packages.approvaltests.dist
- python312Packages.robotframework-assertion-engine
- python312Packages.robotframework-assertion-engine.dist
- python312Packages.robotframework-databaselibrary
- python312Packages.robotframework-databaselibrary.dist
- python312Packages.robotframework-pythonlibcore
- python312Packages.robotframework-pythonlibcore.dist
- python312Packages.robotframework-selenium2library
- python312Packages.robotframework-selenium2library.dist
- python312Packages.robotframework-seleniumlibrary
- python312Packages.robotframework-seleniumlibrary.dist
- python313Packages.approval-utilities
- python313Packages.approval-utilities.dist
- python313Packages.approvaltests
- python313Packages.approvaltests.dist
- python313Packages.robotframework-assertion-engine
- python313Packages.robotframework-assertion-engine.dist
- python313Packages.robotframework-databaselibrary
- python313Packages.robotframework-databaselibrary.dist
- python313Packages.robotframework-pythonlibcore
- python313Packages.robotframework-pythonlibcore.dist
- python313Packages.robotframework-selenium2library
- python313Packages.robotframework-selenium2library.dist
- python313Packages.robotframework-seleniumlibrary
- python313Packages.robotframework-seleniumlibrary.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 28 packages built:

- python312Packages.approval-utilities
- python312Packages.approval-utilities.dist
- python312Packages.approvaltests
- python312Packages.approvaltests.dist
- python312Packages.robotframework-assertion-engine
- python312Packages.robotframework-assertion-engine.dist
- python312Packages.robotframework-databaselibrary
- python312Packages.robotframework-databaselibrary.dist
- python312Packages.robotframework-pythonlibcore
- python312Packages.robotframework-pythonlibcore.dist
- python312Packages.robotframework-selenium2library
- python312Packages.robotframework-selenium2library.dist
- python312Packages.robotframework-seleniumlibrary
- python312Packages.robotframework-seleniumlibrary.dist
- python313Packages.approval-utilities
- python313Packages.approval-utilities.dist
- python313Packages.approvaltests
- python313Packages.approvaltests.dist
- python313Packages.robotframework-assertion-engine
- python313Packages.robotframework-assertion-engine.dist
- python313Packages.robotframework-databaselibrary
- python313Packages.robotframework-databaselibrary.dist
- python313Packages.robotframework-pythonlibcore
- python313Packages.robotframework-pythonlibcore.dist
- python313Packages.robotframework-selenium2library
- python313Packages.robotframework-selenium2library.dist
- python313Packages.robotframework-seleniumlibrary
- python313Packages.robotframework-seleniumlibrary.dist

---
### `aarch64-darwin` (sandbox = true)

  :x: 10 packages failed to build:

- python313Packages.robotframework-assertion-engine
- python313Packages.robotframework-assertion-engine.dist
- python313Packages.robotframework-databaselibrary
- python313Packages.robotframework-databaselibrary.dist
- python313Packages.robotframework-pythonlibcore
- python313Packages.robotframework-pythonlibcore.dist
- python313Packages.robotframework-selenium2library
- python313Packages.robotframework-selenium2library.dist
- python313Packages.robotframework-seleniumlibrary
- python313Packages.robotframework-seleniumlibrary.dist

  :white_check_mark: 18 packages built:

- python312Packages.approval-utilities
- python312Packages.approval-utilities.dist
- python312Packages.approvaltests
- python312Packages.approvaltests.dist
- python312Packages.robotframework-assertion-engine
- python312Packages.robotframework-assertion-engine.dist
- python312Packages.robotframework-databaselibrary
- python312Packages.robotframework-databaselibrary.dist
- python312Packages.robotframework-pythonlibcore
- python312Packages.robotframework-pythonlibcore.dist
- python312Packages.robotframework-selenium2library
- python312Packages.robotframework-selenium2library.dist
- python312Packages.robotframework-seleniumlibrary
- python312Packages.robotframework-seleniumlibrary.dist
- python313Packages.approval-utilities
- python313Packages.approval-utilities.dist
- python313Packages.approvaltests
- python313Packages.approvaltests.dist

## `nixpkgs-review` result for [#425644](https://github.com/NixOS/nixpkgs/pull/425644)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 425644 `

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/16389162638

---
### `x86_64-linux`

  :white_check_mark: 28 packages built:

- python312Packages.approval-utilities
- python312Packages.approval-utilities.dist
- python312Packages.approvaltests
- python312Packages.approvaltests.dist
- python312Packages.robotframework-assertion-engine
- python312Packages.robotframework-assertion-engine.dist
- python312Packages.robotframework-databaselibrary
- python312Packages.robotframework-databaselibrary.dist
- python312Packages.robotframework-pythonlibcore
- python312Packages.robotframework-pythonlibcore.dist
- python312Packages.robotframework-selenium2library
- python312Packages.robotframework-selenium2library.dist
- python312Packages.robotframework-seleniumlibrary
- python312Packages.robotframework-seleniumlibrary.dist
- python313Packages.approval-utilities
- python313Packages.approval-utilities.dist
- python313Packages.approvaltests
- python313Packages.approvaltests.dist
- python313Packages.robotframework-assertion-engine
- python313Packages.robotframework-assertion-engine.dist
- python313Packages.robotframework-databaselibrary
- python313Packages.robotframework-databaselibrary.dist
- python313Packages.robotframework-pythonlibcore
- python313Packages.robotframework-pythonlibcore.dist
- python313Packages.robotframework-selenium2library
- python313Packages.robotframework-selenium2library.dist
- python313Packages.robotframework-seleniumlibrary
- python313Packages.robotframework-seleniumlibrary.dist

---
### `aarch64-linux`

  :white_check_mark: 28 packages built:

- python312Packages.approval-utilities
- python312Packages.approval-utilities.dist
- python312Packages.approvaltests
- python312Packages.approvaltests.dist
- python312Packages.robotframework-assertion-engine
- python312Packages.robotframework-assertion-engine.dist
- python312Packages.robotframework-databaselibrary
- python312Packages.robotframework-databaselibrary.dist
- python312Packages.robotframework-pythonlibcore
- python312Packages.robotframework-pythonlibcore.dist
- python312Packages.robotframework-selenium2library
- python312Packages.robotframework-selenium2library.dist
- python312Packages.robotframework-seleniumlibrary
- python312Packages.robotframework-seleniumlibrary.dist
- python313Packages.approval-utilities
- python313Packages.approval-utilities.dist
- python313Packages.approvaltests
- python313Packages.approvaltests.dist
- python313Packages.robotframework-assertion-engine
- python313Packages.robotframework-assertion-engine.dist
- python313Packages.robotframework-databaselibrary
- python313Packages.robotframework-databaselibrary.dist
- python313Packages.robotframework-pythonlibcore
- python313Packages.robotframework-pythonlibcore.dist
- python313Packages.robotframework-selenium2library
- python313Packages.robotframework-selenium2library.dist
- python313Packages.robotframework-seleniumlibrary
- python313Packages.robotframework-seleniumlibrary.dist

---
### `x86_64-darwin` (sandbox = false)

  :white_check_mark: 28 packages built:

- python312Packages.approval-utilities
- python312Packages.approval-utilities.dist
- python312Packages.approvaltests
- python312Packages.approvaltests.dist
- python312Packages.robotframework-assertion-engine
- python312Packages.robotframework-assertion-engine.dist
- python312Packages.robotframework-databaselibrary
- python312Packages.robotframework-databaselibrary.dist
- python312Packages.robotframework-pythonlibcore
- python312Packages.robotframework-pythonlibcore.dist
- python312Packages.robotframework-selenium2library
- python312Packages.robotframework-selenium2library.dist
- python312Packages.robotframework-seleniumlibrary
- python312Packages.robotframework-seleniumlibrary.dist
- python313Packages.approval-utilities
- python313Packages.approval-utilities.dist
- python313Packages.approvaltests
- python313Packages.approvaltests.dist
- python313Packages.robotframework-assertion-engine
- python313Packages.robotframework-assertion-engine.dist
- python313Packages.robotframework-databaselibrary
- python313Packages.robotframework-databaselibrary.dist
- python313Packages.robotframework-pythonlibcore
- python313Packages.robotframework-pythonlibcore.dist
- python313Packages.robotframework-selenium2library
- python313Packages.robotframework-selenium2library.dist
- python313Packages.robotframework-seleniumlibrary
- python313Packages.robotframework-seleniumlibrary.dist

---
### `aarch64-darwin` (sandbox = false)

  :white_check_mark: 28 packages built:

- python312Packages.approval-utilities
- python312Packages.approval-utilities.dist
- python312Packages.approvaltests
- python312Packages.approvaltests.dist
- python312Packages.robotframework-assertion-engine
- python312Packages.robotframework-assertion-engine.dist
- python312Packages.robotframework-databaselibrary
- python312Packages.robotframework-databaselibrary.dist
- python312Packages.robotframework-pythonlibcore
- python312Packages.robotframework-pythonlibcore.dist
- python312Packages.robotframework-selenium2library
- python312Packages.robotframework-selenium2library.dist
- python312Packages.robotframework-seleniumlibrary
- python312Packages.robotframework-seleniumlibrary.dist
- python313Packages.approval-utilities
- python313Packages.approval-utilities.dist
- python313Packages.approvaltests
- python313Packages.approvaltests.dist
- python313Packages.robotframework-assertion-engine
- python313Packages.robotframework-assertion-engine.dist
- python313Packages.robotframework-databaselibrary
- python313Packages.robotframework-databaselibrary.dist
- python313Packages.robotframework-pythonlibcore
- python313Packages.robotframework-pythonlibcore.dist
- python313Packages.robotframework-selenium2library
- python313Packages.robotframework-selenium2library.dist
- python313Packages.robotframework-seleniumlibrary
- python313Packages.robotframework-seleniumlibrary.dist
