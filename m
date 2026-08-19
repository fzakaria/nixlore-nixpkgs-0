From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] nixos/gnome: add glycin-thumbnailer and gst-thumbnailers
Date: Wed, 19 Aug 2026 18:30:47 +0000
Message-ID: <554380.c5346381645@nixpkgs.nixlore.dev>
In-Reply-To: <554380@nixpkgs.nixlore.dev>
References: <554380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554380#issuecomment-5346381645
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 554380 --additional-package nixosTests.gnome --additional-package glycin-thumbnailer.passthru.tests`
Commit: `b264f0d62bc1882c733b59905c693b15497e318d`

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

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 test built:

- nixosTests.gnome

  :white_check_mark: 3 packages built:

- glycin-thumbnailer
- glycin-thumbnailer.passthru.tests.all-loaders
- glycin-thumbnailer.passthru.tests.thumbnailer
