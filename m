From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gnome: add glycin-thumbnailer and gst-thumbnailers
Date: Sat, 27 Jun 2026 22:06:57 +0000
Message-ID: <535931.c4822256680@nixpkgs.nixlore.dev>
In-Reply-To: <535931@nixpkgs.nixlore.dev>
References: <535931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535931#issuecomment-4822256680
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 535931 --additional-package glycin-thumbnailer.passthru.tests --additional-package nixosTests.gnome`
Commit: `fc87daa1b6c95c89b740d24c30e2e65e437d0c1d`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 test built:

- nixosTests.gnome

  :white_check_mark: 3 packages built:

- glycin-thumbnailer
- glycin-thumbnailer.passthru.tests.all-loaders
- glycin-thumbnailer.passthru.tests.thumbnailer
