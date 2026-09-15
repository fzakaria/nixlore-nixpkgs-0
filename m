From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] nixos/hardware.printers: add ensureClasses option
Date: Tue, 15 Sep 2026 06:21:36 +0000
Message-ID: <563450.c5675704833@nixpkgs.nixlore.dev>
In-Reply-To: <563450@nixpkgs.nixlore.dev>
References: <563450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563450#issuecomment-5675704833
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 563450 --additional-package cups.tests`
Commit: `16049472fec2ed109e0856cb2cd61b0942bd4622`

---
### `x86_64-linux`

  ⏩ 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  ✅ 5 tests built:

- cups.tests.cups-pdf
- cups.tests.printing-socket-notcp
- cups.tests.printing-service-notcp
- cups.tests.printing-socket
- cups.tests.printing-service
