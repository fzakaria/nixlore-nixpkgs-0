From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ocamlPackages.linol: fix compatibility with yojson 3.0.0
Date: Fri, 26 Jun 2026 10:48:25 +0000
Message-ID: <535238.c4808825462@nixpkgs.nixlore.dev>
In-Reply-To: <535238@nixpkgs.nixlore.dev>
References: <535238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535238#issuecomment-4808825462
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`620301f`](https://github.com/Defelo/nixpkgs-review-gha/commit/620301f0c7cab80fc75b3bd4ac8e05d5c8e1d561))

Command: `nixpkgs-review pr 535238`
Commit: [`8469aba90a9a73558feb537f8377f1d48b080b68`](https://github.com/NixOS/nixpkgs/commit/8469aba90a9a73558feb537f8377f1d48b080b68) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8469aba90a9a73558feb537f8377f1d48b080b68..pull/535238/head))
Merge: [`d457bf0efd669fce5e00571b8bdb6bb36ea8e376`](https://github.com/NixOS/nixpkgs/commit/d457bf0efd669fce5e00571b8bdb6bb36ea8e376)

Logs: https://github.com/stepbrobd/nixpkgs-review-gha/actions/runs/28233083418/attempts/1

---
### `x86_64-linux`

  :x: 1 package failed to build:

- ocamlPackages.dolmen_lsp (ocamlPackages_latest.dolmen_lsp)

  :white_check_mark: 3 packages built:

- ocamlPackages.linol (ocamlPackages_latest.linol)
- ocamlPackages.linol-eio (ocamlPackages_latest.linol-eio)
- ocamlPackages.linol-lwt (ocamlPackages_latest.linol-lwt)

---
### `aarch64-linux`

  :x: 1 package failed to build:

- ocamlPackages.dolmen_lsp (ocamlPackages_latest.dolmen_lsp)

  :white_check_mark: 3 packages built:

- ocamlPackages.linol (ocamlPackages_latest.linol)
- ocamlPackages.linol-eio (ocamlPackages_latest.linol-eio)
- ocamlPackages.linol-lwt (ocamlPackages_latest.linol-lwt)

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- ocamlPackages.dolmen_lsp (ocamlPackages_latest.dolmen_lsp)

  :white_check_mark: 3 packages built:

- ocamlPackages.linol (ocamlPackages_latest.linol)
- ocamlPackages.linol-eio (ocamlPackages_latest.linol-eio)
- ocamlPackages.linol-lwt (ocamlPackages_latest.linol-lwt)
