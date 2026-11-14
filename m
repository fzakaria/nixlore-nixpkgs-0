From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tomcat9: 9.0.123 -> 9.0.124
Date: Sat, 14 Nov 2026 14:45:18 +0000
Message-ID: <588138.c6879076403@nixpkgs.nixlore.dev>
In-Reply-To: <588138@nixpkgs.nixlore.dev>
References: <588138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588138#issuecomment-6879076403
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`272fbe1`](https://github.com/Defelo/nixpkgs-review-gha/commit/272fbe1ae308c5076fed59d02e08627e9e6fd39f))

Command: `nixpkgs-review pr 588138 --tests`
Commit: [`0f95423d7bef958d8715883f5dcd6e8205342536`](https://github.com/NixOS/nixpkgs/commit/0f95423d7bef958d8715883f5dcd6e8205342536) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0f95423d7bef958d8715883f5dcd6e8205342536..pull/588138/head))
Merge: [`9735bdf48c225b048de60dcac4d814b070929529`](https://github.com/NixOS/nixpkgs/commit/9735bdf48c225b048de60dcac4d814b070929529)

Triggered by @anthonyroussel (220084)
Logs: https://github.com/anthonyroussel/nixpkgs-review-gha/actions/runs/43605962385/attempts/1

---
### `x86_64-linux`
:white_check_mark: 2 tests built:

- tomcat9.tests.version
- tomcat9.tests.tomcat
:white_check_mark: 1 package built:

- tomcat9

---
### `aarch64-linux`
:white_check_mark: 1 test built:

- tomcat9.tests.version
:white_check_mark: 1 package built:

- tomcat9
:grey_question: 1 package not supported on this runner:

- tomcat9.tests.tomcat

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 test built:

- tomcat9.tests.version
:white_check_mark: 1 package built:

- tomcat9
:grey_question: 1 package not supported on this runner:

- tomcat9.tests.tomcat
