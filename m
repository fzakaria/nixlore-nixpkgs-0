From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlivePackages.minted: fix compatibility with Python 3.14
Date: Sat, 03 Oct 2026 13:13:58 +0000
Message-ID: <569745.c5969510417@nixpkgs.nixlore.dev>
In-Reply-To: <569745@nixpkgs.nixlore.dev>
References: <569745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569745#issuecomment-5969510417
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a0a3a8d`](https://github.com/Defelo/nixpkgs-review-gha/commit/a0a3a8d4d39bb1d3194f269c61a9b7e3ef2e8bb9))

Command: `nixpkgs-review pr 569745`
Commit: [`3ef7e13bf96f434d3773bdfb1ef39f967faf4e55`](https://github.com/NixOS/nixpkgs/commit/3ef7e13bf96f434d3773bdfb1ef39f967faf4e55) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3ef7e13bf96f434d3773bdfb1ef39f967faf4e55..pull/569745/head))
Merge: [`f667e4c3077776c3056e1228cd47a8af1c3f477d`](https://github.com/NixOS/nixpkgs/commit/f667e4c3077776c3056e1228cd47a8af1c3f477d)

Triggered by @xworld21 (1962985)
Logs: https://github.com/xworld21/nixpkgs-review-gha/actions/runs/37123162351/attempts/1

---
### `x86_64-linux`
:white_check_mark: 13 packages built:

- asymptote
- tests.texlive.allLanguages.etex
- tests.texlive.allLanguages.latex
- tests.texlive.allLanguages.luatex
- tests.texlive.binaries
- bluespec
- tests.texlive.shebangs
- texliveBookPub
- texliveFull
- tests.texlive.hyphen-base
- yosys-bluespec
- haskellPackages.reanimate
- texliveFullWithDocs

---
### `aarch64-linux`
:white_check_mark: 13 packages built:

- asymptote
- tests.texlive.allLanguages.etex
- tests.texlive.allLanguages.latex
- tests.texlive.allLanguages.luatex
- tests.texlive.binaries
- tests.texlive.hyphen-base
- tests.texlive.shebangs
- texliveBookPub
- texliveFull
- haskellPackages.reanimate
- bluespec
- yosys-bluespec
- texliveFullWithDocs

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 13 packages built:

- asymptote
- bluespec
- haskellPackages.reanimate
- tests.texlive.allLanguages.etex
- tests.texlive.allLanguages.latex
- tests.texlive.allLanguages.luatex
- tests.texlive.binaries
- tests.texlive.hyphen-base
- tests.texlive.shebangs
- texliveBookPub
- texliveFull
- texliveFullWithDocs
- yosys-bluespec
