From: "daniellaing" <daniellaing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pyhanko: 0.4.2 -> 0.6.0
Date: Thu, 26 Nov 2026 14:06:34 +0000
Message-ID: <589107.c7194289544@nixpkgs.nixlore.dev>
In-Reply-To: <589107@nixpkgs.nixlore.dev>
References: <589107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589107#issuecomment-7194289544
X-GitHub-Login: daniellaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result for [#589107](https://github.com/NixOS/nixpkgs/pull/589107)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 589107 --tests`
Commit: [`3b162ef67321729eb36d583fe0fac3ef131bde0b`](https://github.com/NixOS/nixpkgs/commit/3b162ef67321729eb36d583fe0fac3ef131bde0b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3b162ef67321729eb36d583fe0fac3ef131bde0b..pull/589107/head))
Merge: [`2a77a8c9213166c26d3217bc383e580a2ed6784b`](https://github.com/NixOS/nixpkgs/commit/2a77a8c9213166c26d3217bc383e580a2ed6784b)

Logs: https://github.com/daniellaing/nixpkgs-review-gha/actions/runs/45824952000/attempts/2

---
### `x86_64-linux`

  :white_check_mark: 11 packages built:

- python313Packages.certomancer
- python313Packages.pyhanko
- python313Packages.pyhanko-certvalidator
- python313Packages.xhtml2pdf
- pyhanko-cli
- python314Packages.pyhanko
- python314Packages.pyhanko-certvalidator
- python314Packages.xhtml2pdf
- python314Packages.certomancer
- maigret
- sasview

---
### `aarch64-linux`

  :white_check_mark: 10 packages built:

- python313Packages.certomancer
- pyhanko-cli
- python313Packages.pyhanko
- python313Packages.xhtml2pdf
- python314Packages.certomancer
- python314Packages.pyhanko
- python314Packages.pyhanko-certvalidator
- python313Packages.pyhanko-certvalidator
- python314Packages.xhtml2pdf
- maigret

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.certomancer
- python314Packages.certomancer

  :white_check_mark: 2 packages built:

- python313Packages.pyhanko-certvalidator
- python314Packages.pyhanko-certvalidator
