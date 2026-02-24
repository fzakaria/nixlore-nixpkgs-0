From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tpm2: fix access rights keystore
Date: Tue, 24 Feb 2026 20:03:12 +0000
Message-ID: <493760.c3954428931@nixpkgs.nixlore.dev>
In-Reply-To: <493760@nixpkgs.nixlore.dev>
References: <493760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493760#issuecomment-3954428931
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 493760 --additional-package nixosTests.tpm2`
Commit: `a324f9a521967a0812051ca310237b0b853d6584`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 2 tests built:

- nixosTests.tpm2.abrmd
- nixosTests.tpm2.tpmrm
