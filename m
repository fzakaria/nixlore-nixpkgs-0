From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] freerdp: 3.29.0 -> 3.30.0
Date: Sun, 19 Jul 2026 17:03:09 +0000
Message-ID: <543538.r4731143989@nixpkgs.nixlore.dev>
In-Reply-To: <543538@nixpkgs.nixlore.dev>
References: <543538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543538#pullrequestreview-4731143989
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

All good

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 543538 --additional-package freerdp.tests`
Commit: `051301cbb25b359f1a102c708a772dcc6b271df1`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- winboat

  :white_check_mark: 17 packages built:

- brutespray
- crowbar
- freerdp
- gnome-remote-desktop (freerdp.tests.gnome-remote-desktop)
- remmina (freerdp.tests.remmina)
- gnome-connections
- gnome-control-center
- gtk-frdp
- guacamole-server
- kdePackages.krdc
- kdePackages.krdp
- medusa
- phosh
- phosh-mobile-settings
- weston
- x11docker
- xwayland-run

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
