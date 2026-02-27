From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] dovecot: init at 2.4.2, nixos/dovecot: support 2.4
Date: Fri, 27 Feb 2026 06:03:56 +0000
Message-ID: <488676.c3970985750@nixpkgs.nixlore.dev>
In-Reply-To: <488676@nixpkgs.nixlore.dev>
References: <488676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488676#issuecomment-3970985750
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 488676 -p dovecot -p dovecot_2_3 -p dovecot_pigeonhole -p dovecot_pigeonhole_0_5 -p nixosTests.dovecot -p nixosTests.dovecot_2_3`
Commit: [`239f0a318fa9dd626027e45dee1fbd8261069253`](https://github.com/NixOS/nixpkgs/commit/239f0a318fa9dd626027e45dee1fbd8261069253) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/239f0a318fa9dd626027e45dee1fbd8261069253..pull/488676/head))
Merge: [`f3fc347193a59a47ed9b2bae672a722fa853e49b`](https://github.com/NixOS/nixpkgs/commit/f3fc347193a59a47ed9b2bae672a722fa853e49b)

Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/22470955669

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
