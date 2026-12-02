From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] various: unbreak packages on darwin (5/8)
Date: Wed, 02 Dec 2026 03:36:50 +0000
Message-ID: <596391.c7334061060@nixpkgs.nixlore.dev>
In-Reply-To: <596391@nixpkgs.nixlore.dev>
References: <596391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596391#issuecomment-7334061060
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 596391 --build-args='--show-trace --verbose'`
Commit: [`b90df057cc75b1c8220da246bc511aafffac9fec`](https://github.com/NixOS/nixpkgs/commit/b90df057cc75b1c8220da246bc511aafffac9fec) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b90df057cc75b1c8220da246bc511aafffac9fec..pull/596391/head))
Merge: [`91c6763769523f254dbdb5f18f1d86a126318bee`](https://github.com/NixOS/nixpkgs/commit/91c6763769523f254dbdb5f18f1d86a126318bee)

Triggered by @DaVinci42 (4347318)
Logs: https://github.com/DaVinci42/nixpkgs-review-gha/actions/runs/46802122284/attempts/1

---
### `x86_64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 8 packages built:

- batmon
- bic
- cdk-go
- flex-ndax
- go-mtpfs
- hof
- http-scanner
- i3lock-color
