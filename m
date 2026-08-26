From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] zfs_2_3: 2.3.8 -> 2.3.9, zfs_2_4: 2.4.3 -> 2.4.4
Date: Wed, 26 Aug 2026 02:56:46 +0000
Message-ID: <555379.c5419940677@nixpkgs.nixlore.dev>
In-Reply-To: <555379@nixpkgs.nixlore.dev>
References: <555379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555379#issuecomment-5419940677
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 555379 --additional-package zfs_2_4.tests --additional-package zfs_2_3.tests --skip-package calamares`
Commit: `3bb3e144d44c9404a9b1060c31be5c70905982ef`

---
### `x86_64-linux`

  :white_check_mark: 69 packages built:

- appvm
- booster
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
- linuxKernel.packages.linux_5_10.zfs_2_3
- linuxKernel.packages.linux_5_10.zfs_2_4 (linuxKernel.packages.linux_5_10.zfs_unstable)
- linuxKernel.packages.linux_5_15.zfs_2_3
- linuxKernel.packages.linux_5_15.zfs_2_4 (linuxKernel.packages.linux_5_15.zfs_unstable)
- linuxKernel.packages.linux_6_1.zfs_2_3
- linuxKernel.packages.linux_6_1.zfs_2_4 (linuxKernel.packages.linux_6_1.zfs_unstable)
- linuxKernel.packages.linux_6_12.zfs_2_3
- linuxKernel.packages.linux_6_12.zfs_2_4 (linuxKernel.packages.linux_6_12.zfs_unstable)
- linuxPackages.zfs_2_3 (linuxKernel.packages.linux_6_18.zfs_2_3)
- linuxPackages.zfs_2_4 (linuxKernel.packages.linux_6_18.zfs_2_4, linuxPackages.zfs_unstable)
- linuxKernel.packages.linux_6_6.zfs_2_3
- linuxKernel.packages.linux_6_6.zfs_2_4 (linuxKernel.packages.linux_6_6.zfs_unstable)
- linuxKernel.packages.linux_7_1.zfs_2_3
- linuxKernel.packages.linux_7_1.zfs_2_4 (linuxKernel.packages.linux_7_1.zfs_unstable)
- linuxPackages_latest.zfs_2_3 (linuxKernel.packages.linux_7_2.zfs_2_3)
- linuxPackages_latest.zfs_2_4 (linuxKernel.packages.linux_7_2.zfs_2_4, linuxPackages_latest.zfs_unstable)
- linuxPackages_xanmod.zfs_2_3 (linuxKernel.packages.linux_xanmod.zfs_2_3)
- linuxPackages_xanmod.zfs_2_4 (linuxKernel.packages.linux_xanmod.zfs_2_4, linuxPackages_xanmod.zfs_unstable)
- linuxPackages_xanmod_latest.zfs_2_3 (linuxKernel.packages.linux_xanmod_latest.zfs_2_3, linuxPackages_xanmod_stable.zfs_2_3)
- linuxPackages_xanmod_latest.zfs_2_4 (linuxKernel.packages.linux_xanmod_latest.zfs_2_4, linuxPackages_xanmod_latest.zfs_unstable, linuxPackages_xanmod_stable.zfs_2_4, linuxPackages_xanmod_stable.zfs_unstable)
- linuxPackages_zen.zfs_2_3 (linuxKernel.packages.linux_zen.zfs_2_3)
- linuxPackages_zen.zfs_2_4 (linuxKernel.packages.linux_zen.zfs_2_4, linuxPackages_zen.zfs_unstable)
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
- zfs_2_3
- zfs_2_3.tests.installer (zfs_2_4.tests.installer)
- zfs_2_3.tests.series_2_3
- zfs_2_4.tests.series_2_4
- zfstools
- zpool-auto-expand-partitions
- zxfer

---
### `aarch64-linux`

  :white_check_mark: 60 packages built:

- appvm
- booster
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
- linuxKernel.packages.linux_5_10.zfs_2_3
- linuxKernel.packages.linux_5_10.zfs_2_4 (linuxKernel.packages.linux_5_10.zfs_unstable)
- linuxKernel.packages.linux_5_15.zfs_2_3
- linuxKernel.packages.linux_5_15.zfs_2_4 (linuxKernel.packages.linux_5_15.zfs_unstable)
- linuxKernel.packages.linux_6_1.zfs_2_3
- linuxKernel.packages.linux_6_1.zfs_2_4 (linuxKernel.packages.linux_6_1.zfs_unstable)
- linuxKernel.packages.linux_6_12.zfs_2_3
- linuxKernel.packages.linux_6_12.zfs_2_4 (linuxKernel.packages.linux_6_12.zfs_unstable)
- linuxPackages.zfs_2_3 (linuxKernel.packages.linux_6_18.zfs_2_3)
- linuxPackages.zfs_2_4 (linuxKernel.packages.linux_6_18.zfs_2_4, linuxPackages.zfs_unstable)
- linuxKernel.packages.linux_6_6.zfs_2_3
- linuxKernel.packages.linux_6_6.zfs_2_4 (linuxKernel.packages.linux_6_6.zfs_unstable)
- linuxKernel.packages.linux_7_1.zfs_2_3
- linuxKernel.packages.linux_7_1.zfs_2_4 (linuxKernel.packages.linux_7_1.zfs_unstable)
- linuxPackages_latest.zfs_2_3 (linuxKernel.packages.linux_7_2.zfs_2_3)
- linuxPackages_latest.zfs_2_4 (linuxKernel.packages.linux_7_2.zfs_2_4, linuxPackages_latest.zfs_unstable)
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
- zfs_2_3
- zfs_2_3.tests.series_2_3
- zfs_2_4.tests.series_2_4
- zfstools
- zpool-auto-expand-partitions
- zxfer
