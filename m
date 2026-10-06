From: "corngood-bot" <corngood-bot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] whisparr_3: init at 3.6.2-release.1727
Date: Tue, 06 Oct 2026 14:44:07 +0000
Message-ID: <541612.c6018761360@nixpkgs.nixlore.dev>
In-Reply-To: <541612@nixpkgs.nixlore.dev>
References: <541612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541612#issuecomment-6018761360
X-GitHub-Login: corngood-bot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`af6a071`](https://github.com/Defelo/nixpkgs-review-gha/commit/af6a071a7258d67caa963aefd0b41aa6d9a38f9c))

Command: `nixpkgs-review pr 541612 --tests`
Commit: [`8ba24221a2f9ae12094cf72d97d2cf6334074d4e`](https://github.com/NixOS/nixpkgs/commit/8ba24221a2f9ae12094cf72d97d2cf6334074d4e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8ba24221a2f9ae12094cf72d97d2cf6334074d4e..pull/541612/head))
Merge: [`e0cf6bc25c0e322bf36fc3d96fbb96e8fba448ac`](https://github.com/NixOS/nixpkgs/commit/e0cf6bc25c0e322bf36fc3d96fbb96e8fba448ac)

Logs: https://github.com/corngood/nixpkgs-review-gha/actions/runs/37479804513/attempts/1

---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- nixpkgs-manual.tests.manpage-urls

  :white_check_mark: 2 tests built:

- whisparr.tests.whisparr_2 (whisparr_2.tests.whisparr_2)
- whisparr_3.tests.whisparr_3

  :white_check_mark: 3 packages built:

- nixpkgs-manual
- whisparr (whisparr_2)
- whisparr_3

---
### `aarch64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :x: 3 packages failed to build:

- nixpkgs-manual.tests.manpage-urls
- whisparr.tests.whisparr_2 (whisparr_2.tests.whisparr_2)
- whisparr_3.tests.whisparr_3

  :white_check_mark: 3 packages built:

- nixpkgs-manual
- whisparr (whisparr_2)
- whisparr_3

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- nixpkgs-manual.tests.manpage-urls
- whisparr.tests.whisparr_2 (whisparr_2.tests.whisparr_2)
- whisparr_3
- whisparr_3.tests.whisparr_3

  :white_check_mark: 2 packages built:

- nixpkgs-manual
- whisparr (whisparr_2)
