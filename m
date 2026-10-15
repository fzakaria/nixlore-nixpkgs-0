From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] freerdp: 3.31.1 -> 3.32.0
Date: Thu, 15 Oct 2026 13:01:57 +0000
Message-ID: <574282.c6192685073@nixpkgs.nixlore.dev>
In-Reply-To: <574282@nixpkgs.nixlore.dev>
References: <574282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574282#issuecomment-6192685073
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c28ca54`](https://github.com/Defelo/nixpkgs-review-gha/commit/c28ca54ed1671ec15dbe3bee1313d65117b09bd1))

Command: `nixpkgs-review pr 574282`
Commit: [`0560b1a9309cbeec5b03211f2f8cb32251ab88b1`](https://github.com/NixOS/nixpkgs/commit/0560b1a9309cbeec5b03211f2f8cb32251ab88b1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0560b1a9309cbeec5b03211f2f8cb32251ab88b1..pull/574282/head))
Merge: [`c912c643a25e2879f2789786c000d22283e9c93a`](https://github.com/NixOS/nixpkgs/commit/c912c643a25e2879f2789786c000d22283e9c93a)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/38736043714/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 18 packages built:

- freerdp
- brutespray
- crowbar
- gnome-connections
- gtk-frdp
- guacamole-server
- gnome-remote-desktop
- gnome-control-center
- medusa
- kdePackages.krdp
- kdePackages.krdc
- remmina
- weston
- winboat
- x11docker
- xwayland-run
- phosh
- phosh-mobile-settings

---
### `aarch64-linux`

  :white_check_mark: 16 packages built:

- freerdp
- brutespray
- crowbar
- gnome-remote-desktop
- gtk-frdp
- gnome-connections
- gnome-control-center
- medusa
- kdePackages.krdp
- kdePackages.krdc
- remmina
- weston
- x11docker
- xwayland-run
- phosh
- phosh-mobile-settings

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- brutespray
- gtk-frdp

  :white_check_mark: 3 packages built:

- freerdp
- medusa
- remmina

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- brutespray
- gtk-frdp

  :white_check_mark: 3 packages built:

- freerdp
- medusa
- remmina
