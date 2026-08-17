From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] zfs_2_4: more backports
Date: Mon, 17 Aug 2026 15:57:03 +0000
Message-ID: <552496.c5317456031@nixpkgs.nixlore.dev>
In-Reply-To: <552496@nixpkgs.nixlore.dev>
References: <552496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552496#issuecomment-5317456031
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 552496 --additional-package zfs_2_4.tests --additional-package zfs_unstable.tests`
Commit: `89edcbdf47fe7a166ba2bfe9195e8b251f345b1a`

---
### `x86_64-linux`

  :white_check_mark: 54 packages built:

- appvm
- booster
- calamares
- calamares-nixos
- collectd
- diffoscope
- easysnap
- facter
- fdroidserver
- field-monitor
- gnome-boxes
- kdePackages.kpmcore
- kdePackages.partitionmanager
- libguestfs (python313Packages.guestfs)
- librenms
- libvirt
- libvirt-dbus
- libvirt-glib
- libvmi
- linuxKernel.packages.linux_5_10.zfs_2_4 (linuxKernel.packages.linux_5_10.zfs_unstable)
- linuxKernel.packages.linux_5_15.zfs_2_4 (linuxKernel.packages.linux_5_15.zfs_unstable)
- linuxKernel.packages.linux_6_1.zfs_2_4 (linuxKernel.packages.linux_6_1.zfs_unstable)
- linuxKernel.packages.linux_6_12.zfs_2_4 (linuxKernel.packages.linux_6_12.zfs_unstable)
- linuxPackages.zfs_2_4 (linuxKernel.packages.linux_6_18.zfs_2_4, linuxPackages.zfs_unstable)
- linuxKernel.packages.linux_6_6.zfs_2_4 (linuxKernel.packages.linux_6_6.zfs_unstable)
- linuxPackages_xanmod.zfs_2_4 (linuxKernel.packages.linux_xanmod.zfs_2_4, linuxPackages_xanmod.zfs_unstable)
- mgmt
- minikube
- nagiosPlugins.check_zfs
- ocamlPackages.ocaml_libvirt (ocamlPackages_latest.ocaml_libvirt)
- perlPackages.SysVirt (perl5Packages.SysVirt)
- podman-bootc
- prometheus-libvirt-exporter
- python313Packages.libvirt
- python314Packages.guestfs
- python314Packages.libvirt
- rubyPackages.ruby-libvirt (rubyPackages_3_4.ruby-libvirt)
- rubyPackages_3_3.ruby-libvirt
- rubyPackages_4_0.ruby-libvirt
- sanoid
- tzpfms
- vagrant
- virt-manager
- virt-top
- virt-v2v
- virt-viewer
- virtnbdbackup
- zfs (zfs_2_4, zfs_unstable)
- zfs_2_4.tests.installer
- zfs_2_4.tests.series_2_4
- zfs_unstable.tests.unstable
- zfstools
- zpool-auto-expand-partitions
- zxfer

---
### `aarch64-linux`

  :white_check_mark: 50 packages built:

- appvm
- booster
- calamares
- calamares-nixos
- collectd
- diffoscope
- easysnap
- facter
- fdroidserver
- field-monitor
- gnome-boxes
- kdePackages.kpmcore
- kdePackages.partitionmanager
- libguestfs (python313Packages.guestfs)
- librenms
- libvirt
- libvirt-dbus
- libvirt-glib
- linuxKernel.packages.linux_5_10.zfs_2_4 (linuxKernel.packages.linux_5_10.zfs_unstable)
- linuxKernel.packages.linux_5_15.zfs_2_4 (linuxKernel.packages.linux_5_15.zfs_unstable)
- linuxKernel.packages.linux_6_1.zfs_2_4 (linuxKernel.packages.linux_6_1.zfs_unstable)
- linuxKernel.packages.linux_6_12.zfs_2_4 (linuxKernel.packages.linux_6_12.zfs_unstable)
- linuxPackages.zfs_2_4 (linuxKernel.packages.linux_6_18.zfs_2_4, linuxPackages.zfs_unstable)
- linuxKernel.packages.linux_6_6.zfs_2_4 (linuxKernel.packages.linux_6_6.zfs_unstable)
- mgmt
- minikube
- nagiosPlugins.check_zfs
- ocamlPackages.ocaml_libvirt (ocamlPackages_latest.ocaml_libvirt)
- perlPackages.SysVirt (perl5Packages.SysVirt)
- podman-bootc
- prometheus-libvirt-exporter
- python313Packages.libvirt
- python314Packages.guestfs
- python314Packages.libvirt
- rubyPackages.ruby-libvirt (rubyPackages_3_4.ruby-libvirt)
- rubyPackages_3_3.ruby-libvirt
- rubyPackages_4_0.ruby-libvirt
- sanoid
- tzpfms
- vagrant
- virt-manager
- virt-top
- virt-viewer
- virtnbdbackup
- zfs (zfs_2_4, zfs_unstable)
- zfs_2_4.tests.series_2_4
- zfs_unstable.tests.unstable
- zfstools
- zpool-auto-expand-partitions
- zxfer
