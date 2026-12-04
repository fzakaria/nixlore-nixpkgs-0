From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/man-db: harden systemd service
Date: Fri, 04 Dec 2026 21:33:20 +0000
Message-ID: <597663.c7424832754@nixpkgs.nixlore.dev>
In-Reply-To: <597663@nixpkgs.nixlore.dev>
References: <597663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597663#issuecomment-7424832754
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 597663 -a nixosTests.man`
Commit: [`d00b265992671458446af0ce7123a7ad35ceb9f2`](https://github.com/NixOS/nixpkgs/commit/d00b265992671458446af0ce7123a7ad35ceb9f2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d00b265992671458446af0ce7123a7ad35ceb9f2..pull/597663/head))
Merge: [`aa84e3258d71d800b5e928b3e538cf372a10c6a1`](https://github.com/NixOS/nixpkgs/commit/aa84e3258d71d800b5e928b3e538cf372a10c6a1)

Triggered by @Mynacol (26695166)
Logs: https://github.com/Mynacol/nixpkgs-review-gha/actions/runs/47428992400/attempts/1

---
### `x86_64-linux`
:fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
:white_check_mark: 1 test built:

- nixosTests.man

---
### `aarch64-linux`
:fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
:grey_question: 1 package not supported on this runner:

- nixosTests.man
