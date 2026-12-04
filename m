From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] zfs_2_4: 2.4.4 -> 2.4.5
Date: Fri, 04 Dec 2026 10:52:11 +0000
Message-ID: <597258.c7409300809@nixpkgs.nixlore.dev>
In-Reply-To: <597258@nixpkgs.nixlore.dev>
References: <597258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597258#issuecomment-7409300809
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 597258`
Commit: [`379dd002b492fa9f22837b9b251d9257d78f02b9`](https://github.com/NixOS/nixpkgs/commit/379dd002b492fa9f22837b9b251d9257d78f02b9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/379dd002b492fa9f22837b9b251d9257d78f02b9..pull/597258/head))
Merge: [`f808b4bf3e6cd7a7230f42527175dc4ee2fef233`](https://github.com/NixOS/nixpkgs/commit/f808b4bf3e6cd7a7230f42527175dc4ee2fef233)

Triggered by @n0099 (13030387)
Logs: https://github.com/n0099/nixpkgs-review-gha/actions/runs/47308002462/attempts/1

---
### `x86_64-linux`
:white_check_mark: 59 packages built:

- booster
- appvm
- calamares
- collectd
- calamares-nixos
- easysnap
- facter
- fastfetch
- fastfetch-unwrapped
- fetch
- durdraw
- gnome-boxes
- haskellPackages.libzfs
- kdePackages.kpmcore
- kdePackages.partitionmanager
- libguestfs (python314Packages.guestfs)
- librenms
- libvirt
- libvirt-dbus
- libvirt-glib
- libvmi
- field-monitor
- linuxKernel.packages.linux_6_12.zfs_2_4
- linuxKernel.packages.linux_6_1.zfs_2_4
- linuxPackages.zfs_2_4 (linuxKernel.packages.linux_6_18.zfs_2_4)
- linuxKernel.packages.linux_6_6.zfs_2_4
- linuxPackages_latest.zfs_2_4 (linuxKernel.packages.linux_7_3.zfs_2_4)
- linuxPackages_xanmod_latest.zfs_2_4 (linuxKernel.packages.linux_xanmod_latest.zfs_2_4, linuxPackages_xanmod_stable.zfs_2_4)
- linuxPackages_xanmod.zfs_2_4 (linuxKernel.packages.linux_xanmod.zfs_2_4)
- linuxPackages_zen.zfs_2_4 (linuxKernel.packages.linux_zen.zfs_2_4)
- minikube
- nagiosPlugins.check_zfs
- ocamlPackages.ocaml_libvirt (ocamlPackages_latest.ocaml_libvirt)
- perlPackages.SysVirt (perl5Packages.SysVirt)
- podman-bootc
- prometheus-libvirt-exporter
- mgmt
- python313Packages.guestfs
- python313Packages.libzfs
- python313Packages.pyzfs_2_4
- python314Packages.libvirt-python
- python313Packages.libvirt-python
- python314Packages.pyzfs_2_4
- rubyPackages.ruby-libvirt (rubyPackages_3_4.ruby-libvirt)
- python314Packages.libzfs
- sanoid
- rubyPackages_4_0.ruby-libvirt
- vagrant
- virt-manager
- tzpfms
- virt-top
- virt-viewer
- virtnbdbackup
- zfs (zfs_2_4)
- zfstools
- virt-v2v
- zxfer
- zpool-auto-expand-partitions
- diffoscope

---
### `aarch64-linux`
:white_check_mark: 54 packages built:

- booster
- appvm
- collectd
- calamares
- calamares-nixos
- easysnap
- durdraw
- fastfetch
- fastfetch-unwrapped
- fetch
- facter
- gnome-boxes
- haskellPackages.libzfs
- kdePackages.kpmcore
- kdePackages.partitionmanager
- field-monitor
- libguestfs (python314Packages.guestfs)
- libvirt
- libvirt-dbus
- libvirt-glib
- librenms
- linuxKernel.packages.linux_6_12.zfs_2_4
- linuxKernel.packages.linux_6_1.zfs_2_4
- linuxPackages.zfs_2_4 (linuxKernel.packages.linux_6_18.zfs_2_4)
- linuxKernel.packages.linux_6_6.zfs_2_4
- linuxPackages_latest.zfs_2_4 (linuxKernel.packages.linux_7_3.zfs_2_4)
- mgmt
- minikube
- nagiosPlugins.check_zfs
- ocamlPackages.ocaml_libvirt (ocamlPackages_latest.ocaml_libvirt)
- perlPackages.SysVirt (perl5Packages.SysVirt)
- prometheus-libvirt-exporter
- podman-bootc
- python313Packages.libvirt-python
- python313Packages.libzfs
- python313Packages.pyzfs_2_4
- python313Packages.guestfs
- python314Packages.libvirt-python
- python314Packages.libzfs
- python314Packages.pyzfs_2_4
- rubyPackages.ruby-libvirt (rubyPackages_3_4.ruby-libvirt)
- sanoid
- rubyPackages_4_0.ruby-libvirt
- tzpfms
- virt-manager
- virt-top
- virt-viewer
- vagrant
- zfs (zfs_2_4)
- zfstools
- zpool-auto-expand-partitions
- zxfer
- diffoscope
- virtnbdbackup
