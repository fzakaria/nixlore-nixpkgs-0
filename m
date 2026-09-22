From: "definfo" <definfo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openjdk27: init at 27.0.1.1+4
Date: Tue, 22 Sep 2026 09:43:47 +0000
Message-ID: <565775.c5774354160@nixpkgs.nixlore.dev>
In-Reply-To: <565775@nixpkgs.nixlore.dev>
References: <565775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565775#issuecomment-5774354160
X-GitHub-Login: definfo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`05be241`](https://github.com/Defelo/nixpkgs-review-gha/commit/05be2410ba6775b612fe733127703ec71b3b3425))

Command: `nixpkgs-review pr 565775`
Commit: [`2fcdfe332b5f0f7345f9cfe2d0b88245d497787a`](https://github.com/NixOS/nixpkgs/commit/2fcdfe332b5f0f7345f9cfe2d0b88245d497787a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2fcdfe332b5f0f7345f9cfe2d0b88245d497787a..pull/565775/head))
Merge: [`2251e7629b0e24b38cf2fbfb68d7a73d4da893c9`](https://github.com/NixOS/nixpkgs/commit/2251e7629b0e24b38cf2fbfb68d7a73d4da893c9)

Logs: https://github.com/definfo/nixpkgs-review-gha/actions/runs/35707122935/attempts/1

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
