From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-26.05] XSAs 2026-09-08
Date: Tue, 15 Sep 2026 07:17:32 +0000
Message-ID: <561513.r5206773555@nixpkgs.nixlore.dev>
In-Reply-To: <561513@nixpkgs.nixlore.dev>
References: <561513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561513#pullrequestreview-5206773555
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

All green, let's merge

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 561513 --additional-package xen.tests`
Commit: `e2bf3afa356ed22bbde816077ec92f016955b658`

---
### `x86_64-linux`

  ✅ 1 test built:

- xen.tests.pkg-config

  ✅ 35 packages built:

- appvm
- collectd
- kraft
- field-monitor
- librenms
- libvirt
- gnome-boxes
- libvirt-glib
- libvmi
- libguestfs (python313Packages.guestfs)
- minikube
- ocamlPackages.ocaml_libvirt (ocamlPackages_latest.ocaml_libvirt)
- perlPackages.SysVirt (perl5Packages.SysVirt)
- mgmt
- prometheus-libvirt-exporter
- python313Packages.libvirt
- xen (python313Packages.xen)
- podman-bootc
- libvirt-dbus
- python314Packages.guestfs
- qemu_xen
- rubyPackages.ruby-libvirt (rubyPackages_3_4.ruby-libvirt)
- rubyPackages_3_3.ruby-libvirt
- rubyPackages_4_0.ruby-libvirt
- python314Packages.xen
- virt-manager
- virt-top
- python314Packages.libvirt
- virt-viewer
- virtnbdbackup
- xen-guest-agent
- fdroidserver
- vagrant
- virt-v2v
- diffoscope

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
