From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.types-freezegun: migrate to pyproject
Date: Fri, 10 Jul 2026 14:19:12 +0000
Message-ID: <540359.c4936270802@nixpkgs.nixlore.dev>
In-Reply-To: <540359@nixpkgs.nixlore.dev>
References: <540359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540359#issuecomment-4936270802
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`da739d6`](https://github.com/Defelo/nixpkgs-review-gha/commit/da739d6f8aa042c58076aabe30a01639b6ded021))

Command: `nixpkgs-review pr 540359`
Commit: [`af26350cddd8509fc7d41aebabe44ccfc088a865`](https://github.com/NixOS/nixpkgs/commit/af26350cddd8509fc7d41aebabe44ccfc088a865) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/af26350cddd8509fc7d41aebabe44ccfc088a865..pull/540359/head))
Merge: [`a2bafd4f5233b81a263e4c6a6b75b16e8d8bbb1c`](https://github.com/NixOS/nixpkgs/commit/a2bafd4f5233b81a263e4c6a6b75b16e8d8bbb1c)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/29098920393/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- python313Packages.semgrep
- python313Packages.types-freezegun
- python313Packages.whispers
- semgrep (python314Packages.semgrep)
- python314Packages.types-freezegun
- whispers (python314Packages.whispers)
- route-detect
- swaggerhole

---
### `aarch64-linux`

  :x: 6 packages failed to build:

- python313Packages.semgrep
- python313Packages.whispers
- semgrep (python314Packages.semgrep)
- whispers (python314Packages.whispers)
- route-detect
- swaggerhole

  :white_check_mark: 2 packages built:

- python313Packages.types-freezegun
- python314Packages.types-freezegun

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 8 packages built:

- python313Packages.semgrep
- python313Packages.types-freezegun
- python313Packages.whispers
- semgrep (python314Packages.semgrep)
- python314Packages.types-freezegun
- whispers (python314Packages.whispers)
- route-detect
- swaggerhole
