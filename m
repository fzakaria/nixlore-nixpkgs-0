From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.freenub: 0.1.0 -> 0.1.2
Date: Wed, 07 Oct 2026 20:14:29 +0000
Message-ID: <571077.c6046006470@nixpkgs.nixlore.dev>
In-Reply-To: <571077@nixpkgs.nixlore.dev>
References: <571077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571077#issuecomment-6046006470
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a0a3a8d`](https://github.com/Defelo/nixpkgs-review-gha/commit/a0a3a8d4d39bb1d3194f269c61a9b7e3ef2e8bb9))

Command: `nixpkgs-review pr 571077`
Commit: [`075f665a8ec0c65ed943f03f096e0f742b70157d`](https://github.com/NixOS/nixpkgs/commit/075f665a8ec0c65ed943f03f096e0f742b70157d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/075f665a8ec0c65ed943f03f096e0f742b70157d..pull/571077/head))
Merge: [`0808c77640051bfb40e4cb5227502b28e7772003`](https://github.com/NixOS/nixpkgs/commit/0808c77640051bfb40e4cb5227502b28e7772003)

Triggered by @NickCao (15247171)
Logs: https://github.com/NickCao/nixpkgs-review-gha/actions/runs/37679653346/attempts/1

---
### `x86_64-linux`
:x: 4 packages failed to build:

- python313Packages.yalexs
- python314Packages.yalexs
- tests.home-assistant-components.yale
- tests.home-assistant-components.august
:white_check_mark: 5 packages built:

- python313Packages.freenub
- python313Packages.python-snoo
- python314Packages.freenub
- python314Packages.python-snoo
- tests.home-assistant-components.snoo

---
### `aarch64-linux`
:x: 4 packages failed to build:

- python313Packages.yalexs
- python314Packages.yalexs
- tests.home-assistant-components.yale
- tests.home-assistant-components.august
:white_check_mark: 5 packages built:

- python313Packages.freenub
- python313Packages.python-snoo
- python314Packages.freenub
- python314Packages.python-snoo
- tests.home-assistant-components.snoo

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 2 packages failed to build:

- python313Packages.yalexs
- python314Packages.yalexs
:white_check_mark: 4 packages built:

- python313Packages.freenub
- python313Packages.python-snoo
- python314Packages.freenub
- python314Packages.python-snoo
