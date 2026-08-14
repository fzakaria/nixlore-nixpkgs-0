From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs_2_4: more backports
Date: Fri, 14 Aug 2026 01:24:39 +0000
Message-ID: <552221.c5288332965@nixpkgs.nixlore.dev>
In-Reply-To: <552221@nixpkgs.nixlore.dev>
References: <552221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552221#issuecomment-5288332965
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 552221 --additional-package zfs_2_4.tests --additional-package zfs_unstable.tests`
Commit: `0ca42be61b2f92abfda6689b610d325adfb2e262`

---
### `x86_64-linux`

  :white_check_mark: 57 packages built:

- appvm
- booster
- calamares
- calamares-nixos
- collectd
- diffoscope
- easysnap
- facter
- fastfetch
- fastfetch-unwrapped
- fetch
- field-monitor
- gnome-boxes
- kdePackages.kpmcore
- kdePackages.partitionmanager
- libguestfs (python314Packages.guestfs)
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
- ocamlPackages.ocaml_libvirt
- ocamlPackages_latest.ocaml_libvirt
- perlPackages.SysVirt (perl5Packages.SysVirt)
- podman-bootc
- prometheus-libvirt-exporter
- python313Packages.guestfs
- python313Packages.libvirt-python
- python314Packages.libvirt-python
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

  :white_check_mark: 53 packages built:

- appvm
- booster
- calamares
- calamares-nixos
- collectd
- diffoscope
- easysnap
- facter
- fastfetch
- fastfetch-unwrapped
- fetch
- field-monitor
- gnome-boxes
- kdePackages.kpmcore
- kdePackages.partitionmanager
- libguestfs (python314Packages.guestfs)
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
- ocamlPackages.ocaml_libvirt
- ocamlPackages_latest.ocaml_libvirt
- perlPackages.SysVirt (perl5Packages.SysVirt)
- podman-bootc
- prometheus-libvirt-exporter
- python313Packages.guestfs
- python313Packages.libvirt-python
- python314Packages.libvirt-python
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
