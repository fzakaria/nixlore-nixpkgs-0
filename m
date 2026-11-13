From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mp4v2: 5.0.1 -> 2.1.3, switch to enzo1982/mp4v2 fork
Date: Fri, 13 Nov 2026 09:25:24 +0000
Message-ID: <587556.c6849140528@nixpkgs.nixlore.dev>
In-Reply-To: <587556@nixpkgs.nixlore.dev>
References: <587556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587556#issuecomment-6849140528
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`272fbe1`](https://github.com/Defelo/nixpkgs-review-gha/commit/272fbe1ae308c5076fed59d02e08627e9e6fd39f))

Command: `nixpkgs-review pr 587556 --tests`
Commit: [`29c190a924913cfc1ad0563574e5330635f54abd`](https://github.com/NixOS/nixpkgs/commit/29c190a924913cfc1ad0563574e5330635f54abd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/29c190a924913cfc1ad0563574e5330635f54abd..pull/587556/head))
Merge: [`09ae96c5257e8868244385366dd4e9e0c6408008`](https://github.com/NixOS/nixpkgs/commit/09ae96c5257e8868244385366dd4e9e0c6408008)

Triggered by @connor-grady (50903811)
Logs: https://github.com/connor-grady/nixpkgs-review-gha/actions/runs/43396910633/attempts/1

---
### `x86_64-linux`
:white_check_mark: 1 test built:

- zoneminder.tests
:white_check_mark: 9 packages built:

- aaxtomp3
- kid3-cli
- kid3-qt
- kid3 (kid3-kde)
- mp4v2
- tageditor
- mixxx
- zoneminder
- lollypop

---
### `aarch64-linux`
:white_check_mark: 9 packages built:

- aaxtomp3
- kid3-cli
- kid3-qt
- kid3 (kid3-kde)
- mp4v2
- tageditor
- mixxx
- lollypop
- zoneminder
:grey_question: 1 package not supported on this runner:

- zoneminder.tests

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 3 packages built:

- aaxtomp3
- mp4v2
- tageditor
