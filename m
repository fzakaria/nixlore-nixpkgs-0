From: "corngood-bot" <corngood-bot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [26.05] whisparr_3: init at 3.6.2-release.1727
Date: Thu, 08 Oct 2026 12:59:24 +0000
Message-ID: <571342.c6060408863@nixpkgs.nixlore.dev>
In-Reply-To: <571342@nixpkgs.nixlore.dev>
References: <571342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571342#issuecomment-6060408863
X-GitHub-Login: corngood-bot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`af6a071`](https://github.com/Defelo/nixpkgs-review-gha/commit/af6a071a7258d67caa963aefd0b41aa6d9a38f9c))

Command: `nixpkgs-review pr 571342 --tests`
Commit: [`fca943da6bf9665ffb4280ab7df45393c219d11a`](https://github.com/NixOS/nixpkgs/commit/fca943da6bf9665ffb4280ab7df45393c219d11a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fca943da6bf9665ffb4280ab7df45393c219d11a..pull/571342/head))
Merge: [`993bf70245b1dc33954f7530db963984892a5ae6`](https://github.com/NixOS/nixpkgs/commit/993bf70245b1dc33954f7530db963984892a5ae6)

Logs: https://github.com/corngood/nixpkgs-review-gha/actions/runs/37778158173/attempts/1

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

  :x: 2 packages failed to build:

- whisparr.tests.whisparr_2 (whisparr_2.tests.whisparr_2)
- whisparr_3.tests.whisparr_3

  :white_check_mark: 1 test built:

- nixpkgs-manual.tests.manpage-urls

  :white_check_mark: 3 packages built:

- nixpkgs-manual
- whisparr (whisparr_2)
- whisparr_3

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- whisparr.tests.whisparr_2 (whisparr_2.tests.whisparr_2)
- whisparr_3.tests.whisparr_3

  :white_check_mark: 1 test built:

- nixpkgs-manual.tests.manpage-urls

  :white_check_mark: 3 packages built:

- nixpkgs-manual
- whisparr (whisparr_2)
- whisparr_3

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- whisparr.tests.whisparr_2 (whisparr_2.tests.whisparr_2)
- whisparr_3.tests.whisparr_3

  :white_check_mark: 1 test built:

- nixpkgs-manual.tests.manpage-urls

  :white_check_mark: 3 packages built:

- nixpkgs-manual
- whisparr (whisparr_2)
- whisparr_3
