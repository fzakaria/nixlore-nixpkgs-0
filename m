From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] trilinos: 16.1.0 -> 17.2.0
Date: Mon, 05 Oct 2026 02:40:36 +0000
Message-ID: <556077.c5987175185@nixpkgs.nixlore.dev>
In-Reply-To: <556077@nixpkgs.nixlore.dev>
References: <556077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556077#issuecomment-5987175185
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d5406bd`](https://github.com/Defelo/nixpkgs-review-gha/commit/d5406bd898086f9664e811afd875cd573ad6f860))

Command: `nixpkgs-review pr 556077`
Commit: [`12722d24c35341da1abe404555134a2152fbb947`](https://github.com/NixOS/nixpkgs/commit/12722d24c35341da1abe404555134a2152fbb947) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/12722d24c35341da1abe404555134a2152fbb947..pull/556077/head))
Merge: [`ae16c81390ade8dc7fbf6207f8b911db2ccf3c4f`](https://github.com/NixOS/nixpkgs/commit/ae16c81390ade8dc7fbf6207f8b911db2ccf3c4f)

Triggered by @evanwporter (115374841)
Logs: https://github.com/evanwporter/nixpkgs-review-gha/actions/runs/37250026083/attempts/1

---
### `x86_64-linux`
:x: 4 packages failed to build:

- trilinos_16-mpi
- trilinos-mpi
- xyce-parallel
- xyce
:white_check_mark: 2 packages built:

- trilinos_16
- trilinos

---
### `aarch64-linux`
:x: 2 packages failed to build:

- trilinos-mpi
- trilinos_16-mpi
:white_check_mark: 2 packages built:

- trilinos_16
- trilinos

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 2 packages failed to build:

- trilinos-mpi
- trilinos_16-mpi
:white_check_mark: 2 packages built:

- trilinos
- trilinos_16
