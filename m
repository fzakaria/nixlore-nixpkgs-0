From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openjdk27: init at 27.0.1.1+4
Date: Tue, 10 Nov 2026 07:16:51 +0000
Message-ID: <565775.c6761456189@nixpkgs.nixlore.dev>
In-Reply-To: <565775@nixpkgs.nixlore.dev>
References: <565775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565775#issuecomment-6761456189
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`272fbe1`](https://github.com/Defelo/nixpkgs-review-gha/commit/272fbe1ae308c5076fed59d02e08627e9e6fd39f))

Command: `nixpkgs-review pr 565775`
Commit: [`1805e5805ceac0ecdbcc4c0290d1020809d8edc6`](https://github.com/NixOS/nixpkgs/commit/1805e5805ceac0ecdbcc4c0290d1020809d8edc6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1805e5805ceac0ecdbcc4c0290d1020809d8edc6..pull/565775/head))
Merge: [`0a1b37c94ed0db3303cad4c3db16b22977349c7e`](https://github.com/NixOS/nixpkgs/commit/0a1b37c94ed0db3303cad4c3db16b22977349c7e)

Triggered by @definfo (66514911)
Logs: https://github.com/definfo/nixpkgs-review-gha/actions/runs/42767255379/attempts/1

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
