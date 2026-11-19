From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openjdk27: init at 27.0.1.1+4
Date: Thu, 19 Nov 2026 17:20:36 +0000
Message-ID: <565775.c7016577638@nixpkgs.nixlore.dev>
In-Reply-To: <565775@nixpkgs.nixlore.dev>
References: <565775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565775#issuecomment-7016577638
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`272fbe1`](https://github.com/Defelo/nixpkgs-review-gha/commit/272fbe1ae308c5076fed59d02e08627e9e6fd39f))

Command: `nixpkgs-review pr 565775`
Commit: [`e73e934ea19ff92364992af85e6ea3db0ad9fbb6`](https://github.com/NixOS/nixpkgs/commit/e73e934ea19ff92364992af85e6ea3db0ad9fbb6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e73e934ea19ff92364992af85e6ea3db0ad9fbb6..pull/565775/head))
Merge: [`c02dcea26c53d192f4292ac50cd33771497dab88`](https://github.com/NixOS/nixpkgs/commit/c02dcea26c53d192f4292ac50cd33771497dab88)

Triggered by @definfo (66514911)
Logs: https://github.com/definfo/nixpkgs-review-gha/actions/runs/44565770316/attempts/1

---
### `x86_64-linux`
:white_check_mark: 4 packages built:

- jdk27 (javaPackages.compiler.openjdk27, openjdk27)
- jre27_minimal
- jdk27_headless (openjdk27_headless)
- openjfx27 (javaPackages.openjfx27)

---
### `aarch64-linux`
:white_check_mark: 4 packages built:

- jdk27 (javaPackages.compiler.openjdk27, openjdk27)
- jre27_minimal
- jdk27_headless (openjdk27_headless)
- openjfx27 (javaPackages.openjfx27)

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- jdk27 (javaPackages.compiler.openjdk27, jdk27_headless, openjdk27, openjdk27_headless)
- jre27_minimal
