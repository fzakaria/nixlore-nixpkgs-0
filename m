From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] spice-gtk: 0.42 -> 0.43; split into spice-glib and spice-gtk
Date: Sun, 09 Aug 2026 19:05:41 +0000
Message-ID: <550821.c5233355801@nixpkgs.nixlore.dev>
In-Reply-To: <550821@nixpkgs.nixlore.dev>
References: <550821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550821#issuecomment-5233355801
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 550821`
Commit: [`fdbc147482521135c4282c58fe0943a87b339c31`](https://github.com/NixOS/nixpkgs/commit/fdbc147482521135c4282c58fe0943a87b339c31) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fdbc147482521135c4282c58fe0943a87b339c31..pull/550821/head))
Merge: [`fa6955bae7568e3f297cf25acecfa2c37e57c70c`](https://github.com/NixOS/nixpkgs/commit/fa6955bae7568e3f297cf25acecfa2c37e57c70c)

Triggered by @theCapypara (3512122)
Logs: https://github.com/theCapypara/nixpkgs-review-gha/actions/runs/31328877141/attempts/1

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
:x: 2 packages failed to build:

- tests.config-nix-unit
- virt-manager
:white_check_mark: 6 packages built:

- appvm
- quickemu
- remmina
- spice-glib
- spice-gtk
- virt-viewer
