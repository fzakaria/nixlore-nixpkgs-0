From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin: 12.1 -> 12.2
Date: Tue, 06 Oct 2026 21:27:21 +0000
Message-ID: <571020.c6025772982@nixpkgs.nixlore.dev>
In-Reply-To: <571020@nixpkgs.nixlore.dev>
References: <571020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571020#issuecomment-6025772982
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`af6a071`](https://github.com/Defelo/nixpkgs-review-gha/commit/af6a071a7258d67caa963aefd0b41aa6d9a38f9c))

Command: `nixpkgs-review pr 571020 --tests`
Commit: [`6c295847c91602eda1358c5a240d69674e6841af`](https://github.com/NixOS/nixpkgs/commit/6c295847c91602eda1358c5a240d69674e6841af) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6c295847c91602eda1358c5a240d69674e6841af..pull/571020/head))
Merge: [`43e205f7ad33f2fa57d4cc9fc85172bd42285043`](https://github.com/NixOS/nixpkgs/commit/43e205f7ad33f2fa57d4cc9fc85172bd42285043)

Triggered by @connor-grady (50903811)
Logs: https://github.com/connor-grady/nixpkgs-review-gha/actions/runs/37530205483/attempts/1

---
### `x86_64-linux`
:white_check_mark: 1 test built:

- jellyfin.tests.smoke-test
:white_check_mark: 2 packages built:

- jellyfin-web
- jellyfin

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- jellyfin-web
- jellyfin
:grey_question: 1 package not supported on this runner:

- jellyfin.tests.smoke-test

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- jellyfin
- jellyfin-web
:grey_question: 1 package not supported on this runner:

- jellyfin.tests.smoke-test
