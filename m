From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage-1: work around bcachefs mount failures
Date: Sat, 25 Oct 2025 18:19:22 +0000
Message-ID: <451444.c3446996918@nixpkgs.nixlore.dev>
In-Reply-To: <451444@nixpkgs.nixlore.dev>
References: <451444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451444#issuecomment-3446996918
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 451444`
Commit: [`37cb0e79d70f274c361edbd0af7ed7153b247be4`](https://github.com/NixOS/nixpkgs/commit/37cb0e79d70f274c361edbd0af7ed7153b247be4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/37cb0e79d70f274c361edbd0af7ed7153b247be4..pull/451444/head))
Merge: [`9b8292aed75992ad1d928456b6b71b6d1c10827f`](https://github.com/NixOS/nixpkgs/commit/9b8292aed75992ad1d928456b6b71b6d1c10827f)

Logs: https://github.com/JohnRTitor/nixpkgs-review-gha/actions/runs/18806011824

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- bcachefs-tools.passthru.tests.bcachefsEncrypted
- bcachefs-tools.passthru.tests.bcachefsMulti
- bcachefs-tools.passthru.tests.bcachefsSimple
- bcachefs-tools.passthru.tests.smoke-test

---
### `aarch64-linux`

  :x: 1 package failed to build:

- bcachefs-tools.passthru.tests.smoke-test
