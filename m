From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openiscsi: 2.1.12 -> 2.1.13
Date: Tue, 15 Sep 2026 14:58:08 +0000
Message-ID: <561403.r5211744795@nixpkgs.nixlore.dev>
In-Reply-To: <561403@nixpkgs.nixlore.dev>
References: <561403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561403#pullrequestreview-5211744795
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 561403 --additional-package openiscsi.tests`
Commit: `f2b7f7c327dada2940f9306f31fec0893b9a28dd`

---
### `x86_64-linux`

  ✅ 1 test built:

- openiscsi.tests.iscsi-root

  ✅ 36 packages built:

- appvm
- kraft
- libguestfs (python314Packages.guestfs)
- collectd
- libvirt
- libvirt-dbus
- libvirt-glib
- gnome-boxes
- libvmi
- minikube
- ocamlPackages.ocaml_libvirt (ocamlPackages_latest.ocaml_libvirt)
- field-monitor
- ocamlPackages.oxenstored (ocamlPackages_latest.oxenstored)
- openiscsi
- mgmt
- perlPackages.SysVirt (perl5Packages.SysVirt)
- podman-bootc
- prometheus-libvirt-exporter
- python313Packages.libvirt-python
- python313Packages.xen
- python313Packages.guestfs
- xen (python314Packages.xen)
- python314Packages.libvirt-python
- rubyPackages.ruby-libvirt (rubyPackages_3_4.ruby-libvirt)
- rubyPackages_3_3.ruby-libvirt
- rubyPackages_4_0.ruby-libvirt
- qemu_xen
- virt-manager
- virt-top
- librenms
- virt-viewer
- virtnbdbackup
- xen-guest-agent
- virt-v2v
- vagrant
- diffoscope

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
