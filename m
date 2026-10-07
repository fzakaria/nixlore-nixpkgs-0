From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firewalld: fix filenames under share/locale/*/LC_MESSAGES, enable parallel building
Date: Wed, 07 Oct 2026 14:49:27 +0000
Message-ID: <571323.c6040513916@nixpkgs.nixlore.dev>
In-Reply-To: <571323@nixpkgs.nixlore.dev>
References: <571323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571323#issuecomment-6040513916
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`05be241`](https://github.com/Defelo/nixpkgs-review-gha/commit/05be2410ba6775b612fe733127703ec71b3b3425))

Command: `nixpkgs-review pr 571323 -p firewalld -p firewalld-gui -p firewalld.tests`
Commit: [`0188d5ebada361581ac31ca9a81c7f87d61c85a6`](https://github.com/NixOS/nixpkgs/commit/0188d5ebada361581ac31ca9a81c7f87d61c85a6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0188d5ebada361581ac31ca9a81c7f87d61c85a6..pull/571323/head))
Merge: [`1fb613fda0d02dd09d9351db253f52914eb4062e`](https://github.com/NixOS/nixpkgs/commit/1fb613fda0d02dd09d9351db253f52914eb4062e)

Triggered by @Prince213 (25235514)
Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/37639359246/attempts/1

---
### `x86_64-linux`
:white_check_mark: 2 tests built:

- firewalld.tests.firewalld
- firewalld.tests.firewall-firewalld
:white_check_mark: 2 packages built:

- firewalld
- firewalld-gui

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- firewalld
- firewalld-gui
:grey_question: 2 packages not supported on this runner:

- firewalld.tests.firewalld
- firewalld.tests.firewall-firewalld
