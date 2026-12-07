From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inform7: 6M62 -> 10.1.2, fix build on aarch64-{linux,darwin}, adopt
Date: Mon, 07 Dec 2026 13:36:37 +0000
Message-ID: <598764.c7483746359@nixpkgs.nixlore.dev>
In-Reply-To: <598764@nixpkgs.nixlore.dev>
References: <598764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598764#issuecomment-7483746359
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`bfa707b`](https://github.com/Defelo/nixpkgs-review-gha/commit/bfa707b6886559a5de1a37f382be1963e1d22ad8))

Command: `nixpkgs-review pr 598764`
Commit: [`602f92578568b65a629f28717a8b2f964069955f`](https://github.com/NixOS/nixpkgs/commit/602f92578568b65a629f28717a8b2f964069955f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/602f92578568b65a629f28717a8b2f964069955f..pull/598764/head))
Merge: [`121789cb8aad4bf801889e8c412517bfa842ac95`](https://github.com/NixOS/nixpkgs/commit/121789cb8aad4bf801889e8c412517bfa842ac95)

Triggered by @iedame (60272)
Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/47830204287/attempts/1

---
### `x86_64-linux`
:fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test
:white_check_mark: 2 packages built:

- inform7
- nixpkgs-manual

---
### `aarch64-linux`
:fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test
:white_check_mark: 2 packages built:

- inform7
- nixpkgs-manual

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- inform7
- nixpkgs-manual
