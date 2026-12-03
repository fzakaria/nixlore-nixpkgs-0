From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libresidfp: 1.2.3 -> 1.3.0
Date: Thu, 03 Dec 2026 23:39:59 +0000
Message-ID: <593117.r6180602294@nixpkgs.nixlore.dev>
In-Reply-To: <593117@nixpkgs.nixlore.dev>
References: <593117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593117#pullrequestreview-6180602294
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 593117`
Commit: `b19c37079b017edb209c4ce8d9a4ae20a0698304`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- animeko

  :white_check_mark: 8 packages built:

- audacious
- audacious-plugins
- libresidfp
- libsidplayfp
- qmmp
- qmplay2 (qmplay2-qt6)
- qmplay2-qt5
- sidplayfp

(results from custom passthru.tests runner below)

  3 passthru.tests entries built (3 unique):

- libresidfp.passthru.tests.pkg-config (check-pkg-config-libresidfp)
- libsidplayfp.passthru.tests.pkg-config (check-meta-pkg-config-modules-for-libsidplayfp-3.1.2)
- sidplayfp.passthru.tests.version (sidplayfp-print-version-test-version)

Sounds alright to me.

Reviewed-by: OPNA2608 <OPNA2608@users.noreply.github.com>
