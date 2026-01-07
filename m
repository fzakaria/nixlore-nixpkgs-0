From: "mBornand" <mBornand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/firefox: make variant librewolf
Date: Wed, 07 Jan 2026 21:29:12 +0000
Message-ID: <467398.c3720886368@nixpkgs.nixlore.dev>
In-Reply-To: <467398@nixpkgs.nixlore.dev>
References: <467398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467398#issuecomment-3720886368
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 467398 --additional-package nixosTests.firefox --additional-package nixosTests.librewolf --additional-package nixosTests.firefox-devedition --additional-package nixosTests.firefox-esr-140 --additional-package nixosTests.firefox-beta --additional-package nixosTests.firefox-esr`
Commit: `01d0d3bfb8247d0e5289a540fd7d467eab41b2a1`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 5 tests built:

- nixosTests.firefox
- nixosTests.firefox-beta
- nixosTests.firefox-devedition
- nixosTests.firefox-esr (nixosTests.firefox-esr-140)
- nixosTests.librewolf
