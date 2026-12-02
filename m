From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] odhcpd: 0-unstable-2026-11-17 -> 0-unstable-2026-11-30
Date: Wed, 02 Dec 2026 09:56:40 +0000
Message-ID: <596525.c7341721789@nixpkgs.nixlore.dev>
In-Reply-To: <596525@nixpkgs.nixlore.dev>
References: <596525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596525#issuecomment-7341721789
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 596525 --package odhcpd --package nixosTests.odhcpd.ra --package nixosTests.odhcpd.dhcp --package nixosTests.odhcpd.interfaces`
Commit: [`92f63561a50b62c9e36047a3c2f2e4a73bb5a6ce`](https://github.com/NixOS/nixpkgs/commit/92f63561a50b62c9e36047a3c2f2e4a73bb5a6ce) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/92f63561a50b62c9e36047a3c2f2e4a73bb5a6ce..pull/596525/head))
Merge: [`8cc8b48328be2b1937dba3de0a64ff39eba88043`](https://github.com/NixOS/nixpkgs/commit/8cc8b48328be2b1937dba3de0a64ff39eba88043)

Triggered by @savyajha (3996019)
Logs: https://github.com/savyajha/nixpkgs-review-gha/actions/runs/46855265500/attempts/1

---
### `x86_64-linux`
:white_check_mark: 3 tests built:

- nixosTests.odhcpd.dhcp
- nixosTests.odhcpd.ra
- nixosTests.odhcpd.interfaces
:white_check_mark: 1 package built:

- odhcpd

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- odhcpd
:grey_question: 3 packages not supported on this runner:

- nixosTests.odhcpd.dhcp
- nixosTests.odhcpd.ra
- nixosTests.odhcpd.interfaces
