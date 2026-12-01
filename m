From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] _0wm-{client,server}: init
Date: Tue, 01 Dec 2026 12:01:00 +0000
Message-ID: <592528.c7310513032@nixpkgs.nixlore.dev>
In-Reply-To: <592528@nixpkgs.nixlore.dev>
References: <592528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592528#issuecomment-7310513032
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`2eedb8e`](https://github.com/Defelo/nixpkgs-review-gha/commit/2eedb8e269d32f4cee6ecca3c254f8a25260437a))

Command: `nixpkgs-review pr 592528 -a _0wm-server.tests`
Commit: [`028fb9c1520e00864e7a9bc63e814e82887067a9`](https://github.com/NixOS/nixpkgs/commit/028fb9c1520e00864e7a9bc63e814e82887067a9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/028fb9c1520e00864e7a9bc63e814e82887067a9..pull/592528/head))
Merge: [`028d3de1ab581728fb6ddee7c990e67fab52216a`](https://github.com/NixOS/nixpkgs/commit/028d3de1ab581728fb6ddee7c990e67fab52216a)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/46637860614/attempts/1

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 4 packages built:

- _0wm-client
- _0wm-opmode
- _0wm-server
- _0wm-server.tests

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- _0wm-server.tests

  :white_check_mark: 3 packages built:

- _0wm-client
- _0wm-opmode
- _0wm-server
