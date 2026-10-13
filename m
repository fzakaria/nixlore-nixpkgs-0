From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cupti-python: init at 13.4.0
Date: Tue, 13 Oct 2026 13:58:37 +0000
Message-ID: <573385.c6147248376@nixpkgs.nixlore.dev>
In-Reply-To: <573385@nixpkgs.nixlore.dev>
References: <573385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573385#issuecomment-6147248376
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 573385 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }'`
Commit: `1494a0b412122f8f1cb9414665190206df2cdf2f`

---
### `x86_64-linux`

  ⏩ 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  ✅ 6 packages built:

- extra-container
- tests.lib-tests
- nixos-container
- python314Packages.cupti-python
- python313Packages.cupti-python
- nixpkgs-manual
