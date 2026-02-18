From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-25.11] openvswitch: 3.6.1 -> 3.6.2
Date: Wed, 18 Feb 2026 18:05:23 +0000
Message-ID: <489828.c3922348742@nixpkgs.nixlore.dev>
In-Reply-To: <489828@nixpkgs.nixlore.dev>
References: <489828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489828#issuecomment-3922348742
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems even the nixos test is flakey. :/

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 489828 --additional-package openvswitch.tests`
Commit: `0a402633ca55f2c8292cbe0b7720dcd071b8cb93`

---
### `x86_64-linux`

  :white_check_mark: 80 packages built:

- appvm
- collectd
- diffoscope
- diffoscope.dist
- diffoscope.man
- docker-machine-kvm2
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
- ocamlPackages.ocaml_libvirt
- openvswitch
- openvswitch-dpdk
- openvswitch-dpdk.dev
- openvswitch-dpdk.lib
- openvswitch-dpdk.man
- openvswitch-dpdk.tools
- openvswitch.dev
- openvswitch.lib
- openvswitch.man
- openvswitch.tests.default
- openvswitch.tests.incus
- openvswitch.tools
- ovn
- ovn.dev
- ovn.lib
- ovn.man
- ovn.tools
- perl538Packages.SysVirt
- perl538Packages.SysVirt.devdoc
- perlPackages.SysVirt (perl540Packages.SysVirt)
- perlPackages.SysVirt.devdoc (perl540Packages.SysVirt.devdoc)
- pipework
- podman-bootc
- prometheus-libvirt-exporter
- python312Packages.guestfs
- python312Packages.guestfs.guestfsd
- python312Packages.libvirt
- python312Packages.libvirt.dist
- python312Packages.xen
- python312Packages.xen.boot
- python312Packages.xen.dev
- python312Packages.xen.doc
- python312Packages.xen.man
- python313Packages.libvirt
- python313Packages.libvirt.dist
- xen (python313Packages.xen)
- xen.boot (python313Packages.xen.boot)
- xen.dev (python313Packages.xen.dev)
- xen.doc (python313Packages.xen.doc)
- xen.man (python313Packages.xen.man)
- qemu_xen
- qemu_xen.debug
- qemu_xen.doc
- qemu_xen.ga
- rubyPackages.ruby-libvirt (rubyPackages_3_3.ruby-libvirt)
- rubyPackages_3_4.ruby-libvirt
- rubyPackages_4_0.ruby-libvirt
- vagrant
- virt-manager
- virt-top
- virt-v2v
- virt-viewer
- virtnbdbackup
- virtnbdbackup.dist
- xen-guest-agent

---
### `aarch64-linux`

  :white_check_mark: 13 packages built:

- openvswitch
- openvswitch.dev
- openvswitch.lib
- openvswitch.man
- openvswitch.tests.default
- openvswitch.tests.incus
- openvswitch.tools
- ovn
- ovn.dev
- ovn.lib
- ovn.man
- ovn.tools
- pipework
