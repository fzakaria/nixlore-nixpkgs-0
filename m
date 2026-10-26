From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsidplayfp: 3.1.1 -> 3.1.2
Date: Mon, 26 Oct 2026 15:05:29 +0000
Message-ID: <579251.c6419416033@nixpkgs.nixlore.dev>
In-Reply-To: <579251@nixpkgs.nixlore.dev>
References: <579251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579251#issuecomment-6419416033
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 579251`
Commit: `fc919c97c81c278cf9e1c569ecb80f1cd25ea6ea`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- animeko

  :white_check_mark: 7 packages built:

- audacious
- audacious-plugins
- libsidplayfp
- qmmp
- qmplay2 (qmplay2-qt6)
- qmplay2-qt5
- sidplayfp

(results from custom passthru.tests runner below)

  2 passthru.tests entries built (2 unique):

- libsidplayfp.passthru.tests.pkg-config (check-meta-pkg-config-modules-for-libsidplayfp-3.1.2)
- sidplayfp.passthru.tests.version (sidplayfp-print-version-test-version)
