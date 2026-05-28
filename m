From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bird: start bird after network.target
Date: Thu, 28 May 2026 14:16:59 +0000
Message-ID: <510865.c4564928204@nixpkgs.nixlore.dev>
In-Reply-To: <510865@nixpkgs.nixlore.dev>
References: <510865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510865#issuecomment-4564928204
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 510865 --additional-package nixosTests.bird2 --additional-package nixosTests.bird3`
Commit: `8ea12e271abba87e82c41a7a424c813bae178891`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 2 tests built:

- nixosTests.bird2.twoNodeOSPF
- nixosTests.bird3.twoNodeOSPF

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 2 tests built:

- nixosTests.bird2.twoNodeOSPF
- nixosTests.bird3.twoNodeOSPF
