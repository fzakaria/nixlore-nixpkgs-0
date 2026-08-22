From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] docuseal: 2.5.3 -> 3.2.0
Date: Sat, 22 Aug 2026 07:49:58 +0000
Message-ID: <555315.c5379095778@nixpkgs.nixlore.dev>
In-Reply-To: <555315@nixpkgs.nixlore.dev>
References: <555315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555315#issuecomment-5379095778
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 555315 --additional-package nixosTests.docuseal-sqlite --additional-package nixosTests.docuseal-psql`
Commit: `01a95d16e14c32fe8468a84be3c78fb39884d856`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 2 tests built:

- nixosTests.docuseal-psql
- nixosTests.docuseal-sqlite

  :white_check_mark: 1 package built:

- docuseal
