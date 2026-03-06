From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libvirt: fix virt-secret-init-encryption
Date: Fri, 06 Mar 2026 09:59:12 +0000
Message-ID: <496839.c4010758449@nixpkgs.nixlore.dev>
In-Reply-To: <496839@nixpkgs.nixlore.dev>
References: <496839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496839#issuecomment-4010758449
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#496839](https://github.com/NixOS/nixpkgs/pull/496839)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 496839`
Commit: [`d699415ebe3add131044bcfd355ed1aa849bb646`](https://github.com/NixOS/nixpkgs/commit/d699415ebe3add131044bcfd355ed1aa849bb646) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d699415ebe3add131044bcfd355ed1aa849bb646..pull/496839/head))
Merge: [`b004d61aacb3927a47981c7e0c3cd07a1b4f90af`](https://github.com/NixOS/nixpkgs/commit/b004d61aacb3927a47981c7e0c3cd07a1b4f90af)

Logs: https://github.com/ryand56/nixpkgs-review-gha/actions/runs/22755885858

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 44 packages built:

- appvm
- collectd
- diffoscope
- diffoscope.dist
- diffoscope.man
- fdroidserver
- fdroidserver.dist
- field-monitor
- gnome-boxes
- libguestfs (python313Packages.guestfs)
- libguestfs.guestfsd (python313Packages.guestfs.guestfsd)
- librenms
- libvirt
- libvirt-dbus
- libvirt-dbus.man
- libvirt-glib
- libvirt-glib.dev
- libvirt-glib.devdoc
- libvmi
- libvmi.dev
- libvmi.lib
- mgmt
- minikube
- ocamlPackages.ocaml_libvirt (ocamlPackages_latest.ocaml_libvirt)
- perlPackages.SysVirt (perl5Packages.SysVirt)
- perlPackages.SysVirt.devdoc (perl5Packages.SysVirt.devdoc)
- podman-bootc
- prometheus-libvirt-exporter
- python313Packages.libvirt
- python313Packages.libvirt.dist
- python314Packages.guestfs
- python314Packages.guestfs.guestfsd
- python314Packages.libvirt
- python314Packages.libvirt.dist
- rubyPackages.ruby-libvirt (rubyPackages_3_4.ruby-libvirt)
- rubyPackages_3_3.ruby-libvirt
- rubyPackages_4_0.ruby-libvirt
- vagrant
- virt-manager
- virt-top
- virt-v2v
- virt-viewer
- virtnbdbackup
- virtnbdbackup.dist

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 40 packages built:

- appvm
- collectd
- diffoscope
- diffoscope.dist
- diffoscope.man
- fdroidserver
- fdroidserver.dist
- field-monitor
- gnome-boxes
- libguestfs (python313Packages.guestfs)
- libguestfs.guestfsd (python313Packages.guestfs.guestfsd)
- librenms
- libvirt
- libvirt-dbus
- libvirt-dbus.man
- libvirt-glib
- libvirt-glib.dev
- libvirt-glib.devdoc
- mgmt
- minikube
- ocamlPackages.ocaml_libvirt (ocamlPackages_latest.ocaml_libvirt)
- perlPackages.SysVirt (perl5Packages.SysVirt)
- perlPackages.SysVirt.devdoc (perl5Packages.SysVirt.devdoc)
- podman-bootc
- prometheus-libvirt-exporter
- python313Packages.libvirt
- python313Packages.libvirt.dist
- python314Packages.guestfs
- python314Packages.guestfs.guestfsd
- python314Packages.libvirt
- python314Packages.libvirt.dist
- rubyPackages.ruby-libvirt (rubyPackages_3_4.ruby-libvirt)
- rubyPackages_3_3.ruby-libvirt
- rubyPackages_4_0.ruby-libvirt
- vagrant
- virt-manager
- virt-top
- virt-viewer
- virtnbdbackup
- virtnbdbackup.dist

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
