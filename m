From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gnome-themes-extra: disable the GTK2 engine
Date: Tue, 13 Oct 2026 13:03:16 +0000
Message-ID: <568480.c6146173337@nixpkgs.nixlore.dev>
In-Reply-To: <568480@nixpkgs.nixlore.dev>
References: <568480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568480#issuecomment-6146173337
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a0a3a8d`](https://github.com/Defelo/nixpkgs-review-gha/commit/a0a3a8d4d39bb1d3194f269c61a9b7e3ef2e8bb9))

Command: `nixpkgs-review pr 568480`
Commit: [`c3f1ae096989a990842da34149819a1585bc790a`](https://github.com/NixOS/nixpkgs/commit/c3f1ae096989a990842da34149819a1585bc790a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c3f1ae096989a990842da34149819a1585bc790a..pull/568480/head))
Merge: [`a79652928f9a6cf996a111a31e26597b6b96ee0c`](https://github.com/NixOS/nixpkgs/commit/a79652928f9a6cf996a111a31e26597b6b96ee0c)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/38400218943/attempts/1

---
### `x86_64-linux`

  :fast_forward: 1 package present in ofBorgs evaluation, but not found in the checkout:

- gimp2-with-plugins

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 6 packages built:

- everforest-gtk-theme
- orchis-theme
- gnome-themes-extra
- yaru-remix-theme
- yaru-theme
- whitesur-gtk-theme

---
### `aarch64-linux`

  :fast_forward: 1 package present in ofBorgs evaluation, but not found in the checkout:

- gimp2-with-plugins

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 6 packages built:

- everforest-gtk-theme
- orchis-theme
- whitesur-gtk-theme
- yaru-remix-theme
- yaru-theme
- gnome-themes-extra

---
### `aarch64-darwin` (sandbox = relaxed)

  :fast_forward: 1 package present in ofBorgs evaluation, but not found in the checkout:

- gimp2-with-plugins

  :x: 2 packages failed to build:

- whitesur-gtk-theme
- yaru-theme

  :white_check_mark: 4 packages built:

- everforest-gtk-theme
- gnome-themes-extra
- orchis-theme
- yaru-remix-theme
