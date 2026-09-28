From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freerdp: 3.32.0 -> 3.32.1
Date: Mon, 28 Sep 2026 10:43:26 +0000
Message-ID: <567822.c5868325016@nixpkgs.nixlore.dev>
In-Reply-To: <567822@nixpkgs.nixlore.dev>
References: <567822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567822#issuecomment-5868325016
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d5406bd`](https://github.com/Defelo/nixpkgs-review-gha/commit/d5406bd898086f9664e811afd875cd573ad6f860))

Command: `nixpkgs-review pr 567822`
Commit: [`2cfe289ec4d4cb3acfb370f5fca8b7ffc3b9fbac`](https://github.com/NixOS/nixpkgs/commit/2cfe289ec4d4cb3acfb370f5fca8b7ffc3b9fbac) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2cfe289ec4d4cb3acfb370f5fca8b7ffc3b9fbac..pull/567822/head))
Merge: [`fbafba3d2b7f1c505df2e525efb6779cc6604574`](https://github.com/NixOS/nixpkgs/commit/fbafba3d2b7f1c505df2e525efb6779cc6604574)

Triggered by @Nivalux (88719017)
Logs: https://github.com/Nivalux/nixpkgs-review-gha/actions/runs/36409756248/attempts/1

---
### `x86_64-linux`
:x: 1 package failed to build:

- x11docker
:white_check_mark: 17 packages built:

- freerdp
- brutespray
- gnome-connections
- gnome-remote-desktop
- gtk-frdp
- guacamole-server
- crowbar
- gnome-control-center
- medusa
- phosh
- phosh-mobile-settings
- remmina
- weston
- kdePackages.krdc
- kdePackages.krdp
- xwayland-run
- winboat

---
### `aarch64-linux`
:x: 1 package failed to build:

- x11docker
:white_check_mark: 15 packages built:

- freerdp
- brutespray
- gnome-connections
- crowbar
- gtk-frdp
- gnome-remote-desktop
- gnome-control-center
- medusa
- kdePackages.krdc
- kdePackages.krdp
- remmina
- weston
- phosh
- phosh-mobile-settings
- xwayland-run

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- brutespray
:white_check_mark: 4 packages built:

- crowbar
- freerdp
- medusa
- remmina
