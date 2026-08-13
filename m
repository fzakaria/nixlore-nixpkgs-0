From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-npu-driver: 1.28.0 -> 1.35.0
Date: Thu, 13 Aug 2026 16:40:41 +0000
Message-ID: <549075.c5283632253@nixpkgs.nixlore.dev>
In-Reply-To: <549075@nixpkgs.nixlore.dev>
References: <549075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549075#issuecomment-5283632253
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 549075`
Commit: [`e890d0032f07097fb38d6a2c6ca684d2ed7e60d5`](https://github.com/NixOS/nixpkgs/commit/e890d0032f07097fb38d6a2c6ca684d2ed7e60d5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e890d0032f07097fb38d6a2c6ca684d2ed7e60d5..pull/549075/head))
Merge: [`4e2de674523b73bafe47c125f667165ececcea0b`](https://github.com/NixOS/nixpkgs/commit/4e2de674523b73bafe47c125f667165ececcea0b)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/31718673677/attempts/1

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 6 packages failed to build:

- nixosTests.simple-container
- nixosTests.simple-vm
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references

  :white_check_mark: 1 package built:

- intel-npu-driver

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 6 packages failed to build:

- nixosTests.simple-container
- nixosTests.simple-vm
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references
