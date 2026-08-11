From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] jetbrains.*: move pkgs to by-name
Date: Tue, 11 Aug 2026 07:55:24 +0000
Message-ID: <551369.c5250508895@nixpkgs.nixlore.dev>
In-Reply-To: <551369@nixpkgs.nixlore.dev>
References: <551369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551369#issuecomment-5250508895
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 551369`
Commit: [`b0c6ed4e02db26d58d8bbb706e8393c65ed2a08f`](https://github.com/NixOS/nixpkgs/commit/b0c6ed4e02db26d58d8bbb706e8393c65ed2a08f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b0c6ed4e02db26d58d8bbb706e8393c65ed2a08f..pull/551369/head))
Merge: [`40a1b5367fe3d1130ac1771b0e91b161e2deb800`](https://github.com/NixOS/nixpkgs/commit/40a1b5367fe3d1130ac1771b0e91b161e2deb800)

Triggered by @theCapypara (3512122)
Logs: https://github.com/theCapypara/nixpkgs-review-gha/actions/runs/31469192854/attempts/1

---
### `x86_64-linux`
:fast_forward: 2 packages marked as broken and skipped:

- intellij-idea-oss
- pycharm-oss
:fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test
:white_check_mark: 16 packages built:

- clion
- datagrip
- dataspell
- goland
- intellij-idea
- jetbrains-gateway
- jetbrains-libdbm
- jetbrains-mps
- jetbrains.sharedLibsHook
- nixpkgs-manual
- phpstorm
- pycharm
- rider
- ruby-mine
- rust-rover
- webstorm

---
### `aarch64-linux`
:fast_forward: 2 packages marked as broken and skipped:

- intellij-idea-oss
- pycharm-oss
:fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test
:white_check_mark: 16 packages built:

- clion
- datagrip
- dataspell
- goland
- intellij-idea
- jetbrains-gateway
- jetbrains-libdbm
- jetbrains-mps
- jetbrains.sharedLibsHook
- nixpkgs-manual
- phpstorm
- pycharm
- rider
- ruby-mine
- rust-rover
- webstorm

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- jetbrains.sharedLibsHook
- nixpkgs-manual
