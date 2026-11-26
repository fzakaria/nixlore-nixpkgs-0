From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mobilizon: 5.2.4 -> 5.3.0
Date: Thu, 26 Nov 2026 15:20:04 +0000
Message-ID: <593669.c7196117890@nixpkgs.nixlore.dev>
In-Reply-To: <593669@nixpkgs.nixlore.dev>
References: <593669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593669#issuecomment-7196117890
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 593669 --tests`
Commit: `b2daa146f3d5c2789ef48fa8ea47fddbf9fc661c`

---
### `aarch64-linux`

  ⏩ 1 package marked as broken and skipped:

- nixos-install-tools.tests.nixos-tests.stratisRoot

  ⏩ 8 packages blacklisted:

- nixos-install-tools
- nixos-install-tools.tests.nixos-install-help
- tests.nixos-functions.nixos-test
- nixos-install-tools.tests.nixos-tests.simpleUefiGrub
- nixos-install-tools.tests.nixos-tests.simpleUefiGrubSpecialisation
- nixos-install-tools.tests.nixos-tests.fullDiskEncryption
- nixos-install-tools.tests.nixos-tests.simpleUefiSystemdBoot
- nixos-install-tools.tests.nixos-tests.gptAutoRoot

  ✅ 1 test built:

- mobilizon.tests.mobilizon

  ✅ 1 package built:

- mobilizon
