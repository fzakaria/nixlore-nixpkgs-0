From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cupti-python: init at 13.4.0
Date: Tue, 13 Oct 2026 14:07:43 +0000
Message-ID: <573385.c6147429577@nixpkgs.nixlore.dev>
In-Reply-To: <573385@nixpkgs.nixlore.dev>
References: <573385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573385#issuecomment-6147429577
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 573385 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }'`
Commit: `c1dc6a5875d95518b4c6f35d46e440c5e7d6c32f`

---
### `x86_64-linux`

  ⏩ 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  ✅ 6 packages built:

- extra-container
- nixos-container
- tests.lib-tests
- nixpkgs-manual
- python313Packages.cupti-python
- python314Packages.cupti-python
