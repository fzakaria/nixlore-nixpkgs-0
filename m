From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] dovecot: init at 2.4.2, nixos/dovecot: support 2.4
Date: Wed, 11 Feb 2026 08:33:00 +0000
Message-ID: <488676.c3883023418@nixpkgs.nixlore.dev>
In-Reply-To: <488676@nixpkgs.nixlore.dev>
References: <488676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488676#issuecomment-3883023418
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 488676 -p dovecot -p dovecot_2_3 -p dovecot_pigeonhole -p dovecot_pigeonhole_0_5 -p nixosTests.dovecot -p nixosTests.dovecot_2_3`
Commit: [`eb71a2440d478c48c0be2dac8030f23a876a69c4`](https://github.com/NixOS/nixpkgs/commit/eb71a2440d478c48c0be2dac8030f23a876a69c4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/eb71a2440d478c48c0be2dac8030f23a876a69c4..pull/488676/head))
Merge: [`6dbbfcee0170b1245ea3491e98f16942e2c5fdb8`](https://github.com/NixOS/nixpkgs/commit/6dbbfcee0170b1245ea3491e98f16942e2c5fdb8)

Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/21895948865

---
### `x86_64-linux`

  :white_check_mark: 2 tests built:

- nixosTests.dovecot
- nixosTests.dovecot_2_3

  :white_check_mark: 4 packages built:

- dovecot
- dovecot_2_3
- dovecot_pigeonhole
- dovecot_pigeonhole_0_5

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- nixosTests.dovecot
- nixosTests.dovecot_2_3

  :white_check_mark: 4 packages built:

- dovecot
- dovecot_2_3
- dovecot_pigeonhole
- dovecot_pigeonhole_0_5

---
### `x86_64-darwin` (sandbox = false)

  :x: 2 packages failed to build:

- nixosTests.dovecot
- nixosTests.dovecot_2_3

  :white_check_mark: 4 packages built:

- dovecot
- dovecot_2_3
- dovecot_pigeonhole
- dovecot_pigeonhole_0_5

---
### `aarch64-darwin` (sandbox = false)

  :x: 2 packages failed to build:

- nixosTests.dovecot
- nixosTests.dovecot_2_3

  :white_check_mark: 4 packages built:

- dovecot
- dovecot_2_3
- dovecot_pigeonhole
- dovecot_pigeonhole_0_5
