From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn-berry: 4.14.1 -> 4.18.0
Date: Wed, 27 May 2026 10:29:34 +0000
Message-ID: <524710.c4553701530@nixpkgs.nixlore.dev>
In-Reply-To: <524710@nixpkgs.nixlore.dev>
References: <524710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524710#issuecomment-4553701530
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result for [#524710](https://github.com/NixOS/nixpkgs/pull/524710)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`85fc054`](https://github.com/Defelo/nixpkgs-review-gha/commit/85fc0549658e31285fa30c00900130eb054e9e58))

Command: `nixpkgs-review pr 524710 -p yarn-berry_4 -p yarn-berry_4.tests`
Commit: [`19a112f54838dba945b42da48bd38ae10bc102fe`](https://github.com/NixOS/nixpkgs/commit/19a112f54838dba945b42da48bd38ae10bc102fe) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/19a112f54838dba945b42da48bd38ae10bc102fe..pull/524710/head))
Merge: [`93718eeb5cb368f57a1465e1a7b6c9fef021b269`](https://github.com/NixOS/nixpkgs/commit/93718eeb5cb368f57a1465e1a7b6c9fef021b269)

Logs: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/33116256393/attempts/1

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- yarn-berry_4.tests.corepack
- yarn-berry_4.tests.katex
- yarn-berry_4.tests.prettier

  :white_check_mark: 2 packages built:

- yarn-berry_4
- yarn-berry_4.tests.version

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- yarn-berry_4.tests.corepack
- yarn-berry_4.tests.katex
- yarn-berry_4.tests.prettier

  :white_check_mark: 2 packages built:

- yarn-berry_4
- yarn-berry_4.tests.version

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- yarn-berry_4.tests.corepack
- yarn-berry_4.tests.katex
- yarn-berry_4.tests.prettier

  :white_check_mark: 2 packages built:

- yarn-berry_4
- yarn-berry_4.tests.version
