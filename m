From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.wasm: clean-up
Date: Tue, 11 Aug 2026 09:48:16 +0000
Message-ID: <550135.c5251564625@nixpkgs.nixlore.dev>
In-Reply-To: <550135@nixpkgs.nixlore.dev>
References: <550135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550135#issuecomment-5251564625
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 550135`
Commit: [`c0d425c553cae6400beebd536ddadf9fe400805c`](https://github.com/NixOS/nixpkgs/commit/c0d425c553cae6400beebd536ddadf9fe400805c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c0d425c553cae6400beebd536ddadf9fe400805c..pull/550135/head))
Merge: [`c69368c2e5899c666cb98f33fb1c0154d5842d7a`](https://github.com/NixOS/nixpkgs/commit/c69368c2e5899c666cb98f33fb1c0154d5842d7a)

Triggered by @stepbrobd (81826728)
Logs: https://github.com/stepbrobd/nixpkgs-review-gha/actions/runs/31476772861/attempts/1

---
### `x86_64-linux`
:white_check_mark: 4 packages built:

- coqPackages.CertiRocq
- coqPackages.wasmcert
- wasm (ocamlPackages.wasm)
- ocamlPackages_latest.wasm

---
### `aarch64-linux`
:white_check_mark: 4 packages built:

- coqPackages.CertiRocq
- coqPackages.wasmcert
- wasm (ocamlPackages.wasm)
- ocamlPackages_latest.wasm

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- coqPackages.CertiRocq
:white_check_mark: 3 packages built:

- coqPackages.wasmcert
- wasm (ocamlPackages.wasm)
- ocamlPackages_latest.wasm
