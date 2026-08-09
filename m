From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] spice-gtk: 0.42 -> 0.43; split into spice-glib and spice-gtk
Date: Sun, 09 Aug 2026 17:22:30 +0000
Message-ID: <550821.c5232766581@nixpkgs.nixlore.dev>
In-Reply-To: <550821@nixpkgs.nixlore.dev>
References: <550821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550821#issuecomment-5232766581
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 550821`
Commit: [`48ede130c14ca4de30d8b2100655132f275221bd`](https://github.com/NixOS/nixpkgs/commit/48ede130c14ca4de30d8b2100655132f275221bd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/48ede130c14ca4de30d8b2100655132f275221bd..pull/550821/head))
Merge: [`71a6dfa579df97ba4d7364740d932ef67154aaa6`](https://github.com/NixOS/nixpkgs/commit/71a6dfa579df97ba4d7364740d932ef67154aaa6)

Triggered by @theCapypara (3512122)
Logs: https://github.com/theCapypara/nixpkgs-review-gha/actions/runs/31324308943/attempts/1

---
### `x86_64-linux`
:white_check_mark: 12 packages built:

- appvm
- field-monitor
- gnome-boxes
- gnome-connections
- quickemu
- quickgui
- remmina
- spice-glib
- spice-gtk
- tests.config-nix-unit
- virt-manager
- virt-viewer

---
### `aarch64-linux`
:white_check_mark: 11 packages built:

- appvm
- field-monitor
- gnome-boxes
- gnome-connections
- quickemu
- remmina
- spice-glib
- spice-gtk
- tests.config-nix-unit
- virt-manager
- virt-viewer

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 8 packages failed to build:

- appvm
- quickemu
- remmina
- spice-glib
- spice-gtk
- tests.config-nix-unit
- virt-manager
- virt-viewer
