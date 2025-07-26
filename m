From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-25.05] postfix-tlspol: 1.8.9 -> 1.8.12
Date: Sat, 26 Jul 2025 20:37:56 +0000
Message-ID: <428692.c3123364634@nixpkgs.nixlore.dev>
In-Reply-To: <428692@nixpkgs.nixlore.dev>
References: <428692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428692#issuecomment-3123364634
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#428692](https://github.com/NixOS/nixpkgs/pull/428692)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 428692 `

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/16543589776

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 package built:

- postfix-tlspol

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 package built:

- postfix-tlspol

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- postfix-tlspol

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- postfix-tlspol

---

## `nixpkgs-review` result for [#428692](https://github.com/NixOS/nixpkgs/pull/428692)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 428692  -p nixosTests.postfix-tlspol`

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/16543595619

---
### `x86_64-linux`

  :white_check_mark: 1 test built:

- nixosTests.postfix-tlspol

---
### `aarch64-linux`

  :white_check_mark: 1 test built:

- nixosTests.postfix-tlspol
