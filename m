From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains.*: move pkgs to by-name
Date: Fri, 25 Sep 2026 10:02:05 +0000
Message-ID: <564934.c5830536969@nixpkgs.nixlore.dev>
In-Reply-To: <564934@nixpkgs.nixlore.dev>
References: <564934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564934#issuecomment-5830536969
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`ca14479`](https://github.com/Defelo/nixpkgs-review-gha/commit/ca1447910cc5febb370b754000d46760c68d353f))

Command: `nixpkgs-review pr 564934 -P nixpkgs-manual -P tests.nixos-functions.nixos-test -a jetbrains.plugins.tests`
Commit: [`f37d4ea30eb3c323f7a22754b8c72dc4398ae95d`](https://github.com/NixOS/nixpkgs/commit/f37d4ea30eb3c323f7a22754b8c72dc4398ae95d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f37d4ea30eb3c323f7a22754b8c72dc4398ae95d..pull/564934/head))
Merge: [`11a7ea30648f33b34fb67314f31670db8397ef71`](https://github.com/NixOS/nixpkgs/commit/11a7ea30648f33b34fb67314f31670db8397ef71)

Logs: https://github.com/MattSturgeon/nixpkgs-review-gha/actions/runs/36121284565/attempts/1

---
### `x86_64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- intellij-idea-oss
- jetbrains.plugins.tests.empty
- jetbrains.plugins.tests.stored-correctly

  :white_check_mark: 1 package built:

- intellij-idea

---
### `aarch64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- intellij-idea-oss
- jetbrains.plugins.tests.empty
- jetbrains.plugins.tests.stored-correctly

  :white_check_mark: 1 package built:

- intellij-idea

---
### `aarch64-darwin` (sandbox = relaxed)

  :fast_forward: 2 packages marked as broken and skipped:

- jetbrains.plugins.tests.empty
- jetbrains.plugins.tests.stored-correctly

  :white_check_mark: 1 package built:

- intellij-idea
