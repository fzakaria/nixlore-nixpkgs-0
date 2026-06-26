From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildVscode: enable strictDeps, __structuredAttrs
Date: Fri, 26 Jun 2026 20:15:25 +0000
Message-ID: <535789.c4813117181@nixpkgs.nixlore.dev>
In-Reply-To: <535789@nixpkgs.nixlore.dev>
References: <535789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535789#issuecomment-4813117181
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`620301f`](https://github.com/Defelo/nixpkgs-review-gha/commit/620301f0c7cab80fc75b3bd4ac8e05d5c8e1d561))

Command: `nixpkgs-review pr 535789`
Commit: [`41af54d9b2140f9c460b0d0fc58e901e7b8ceca9`](https://github.com/NixOS/nixpkgs/commit/41af54d9b2140f9c460b0d0fc58e901e7b8ceca9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/41af54d9b2140f9c460b0d0fc58e901e7b8ceca9..pull/535789/head))
Merge: [`c98fccfe0843c06137c9223cf52f398241feecd0`](https://github.com/NixOS/nixpkgs/commit/c98fccfe0843c06137c9223cf52f398241feecd0)

Logs: https://github.com/qweered/nixpkgs-review-gha/actions/runs/28262366506/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 12 packages built:

- antigravity
- antigravity-fhs
- code-cursor
- code-cursor-fhs
- kiro
- kiro-fhs
- vscode
- vscode-fhs
- vscode-with-extensions
- vscodium
- vscodium-fhs
- windsurf

---
### `aarch64-linux`

  :white_check_mark: 9 packages built:

- antigravity
- antigravity-fhs
- code-cursor
- code-cursor-fhs
- vscode
- vscode-fhs
- vscode-with-extensions
- vscodium
- vscodium-fhs

---
### `aarch64-darwin` (sandbox = false)

  :x: 1 package failed to build:

- kiro

  :white_check_mark: 6 packages built:

- antigravity
- code-cursor
- vscode
- vscode-with-extensions
- vscodium
- windsurf
