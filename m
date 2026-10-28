From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] edk2: Add patch for GHSA-99cj-7hg9-mp4m
Date: Wed, 28 Oct 2026 02:35:45 +0000
Message-ID: <579841.c6459106403@nixpkgs.nixlore.dev>
In-Reply-To: <579841@nixpkgs.nixlore.dev>
References: <579841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579841#issuecomment-6459106403
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 579841 --additional-package edk2.tests`
Commit: `f22cb1b10919a90978ca6014805af84fcb2a8560`

---
### `x86_64-linux`

  ✅ 2 tests built:

- edk2.tests.systemdBootExtraEntries
- edk2.tests.uefiUsb

  ✅ 44 packages built:

- OVMF
- OVMF-cloud-hypervisor
- edk2-uefi-shell
- edk2
- OVMF-xen
- OVMFFull
- libvirt-dbus
- ocamlPackages.ocaml_libvirt (ocamlPackages_latest.ocaml_libvirt)
- perlPackages.SysVirt (perl5Packages.SysVirt)
- podman-bootc
- prometheus-libvirt-exporter
- goldboot
- kraft
- xen (python313Packages.xen)
- minikube
- libvirt-glib
- libvmi
- libvirt
- python314Packages.xen
- python314Packages.libvirt
- rubyPackages.ruby-libvirt (rubyPackages_3_4.ruby-libvirt)
- rubyPackages_3_3.ruby-libvirt
- rubyPackages_4_0.ruby-libvirt
- mgmt
- libguestfs (python313Packages.guestfs)
- virt-top
- collectd
- librenms
- virt-viewer
- xen-guest-agent
- appvm
- virtnbdbackup
- gnome-boxes
- quickemu
- qemu_xen
- virt-manager
- field-monitor
- python313Packages.libvirt
- python314Packages.guestfs
- vagrant
- virt-v2v
- fdroidserver
- quickgui
- diffoscope
