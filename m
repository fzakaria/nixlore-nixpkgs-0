From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: support zfs-mount-generator
Date: Tue, 15 Sep 2026 20:53:55 +0000
Message-ID: <517731.c5687937789@nixpkgs.nixlore.dev>
In-Reply-To: <517731@nixpkgs.nixlore.dev>
References: <517731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517731#issuecomment-5687937789
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 517731 --additional-package zfs_2_4.tests --additional-package zfs_2_3.tests`
Commit: `e54ae7be91e9149bb3a6e2d8eb5432e199dbfafb`

---
### `x86_64-linux`

  ⏩ 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  ❌ 1 package failed to build:

- zfs_2_3.tests.series_2_3

  ✅ 2 tests built:

- zfs_2_4.tests.series_2_4
- zfs_2_3.tests.installer (zfs_2_4.tests.installer)

  ✅ 47 packages built:

- booster
- appvm
- easysnap
- calamares
- facter
- calamares-nixos
- fastfetch
- fetch
- fastfetch-unwrapped
- kdePackages.kpmcore
- gnome-boxes
- kdePackages.partitionmanager
- field-monitor
- libvirt
- libvirt-dbus
- libvirt-glib
- libvmi
- mgmt
- minikube
- nagiosPlugins.check_zfs
- libguestfs (python314Packages.guestfs)
- ocamlPackages.ocaml_libvirt (ocamlPackages_latest.ocaml_libvirt)
- perlPackages.SysVirt (perl5Packages.SysVirt)
- podman-bootc
- prometheus-libvirt-exporter
- python313Packages.guestfs
- python313Packages.libvirt-python
- python314Packages.libvirt-python
- rubyPackages.ruby-libvirt (rubyPackages_3_4.ruby-libvirt)
- rubyPackages_3_3.ruby-libvirt
- sanoid
- rubyPackages_4_0.ruby-libvirt
- collectd
- tzpfms
- virt-manager
- virt-top
- librenms
- virt-viewer
- virt-v2v
- zfs (zfs_2_4, zfs_unstable)
- zfs_2_3
- virtnbdbackup
- vagrant
- zfstools
- zpool-auto-expand-partitions
- zxfer
- diffoscope

---
### `aarch64-linux`

  ⏩ 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  ✅ 2 tests built:

- zfs_2_3.tests.series_2_3
- zfs_2_4.tests.series_2_4

  ✅ 45 packages built:

- booster
- collectd
- easysnap
- facter
- fastfetch
- fastfetch-unwrapped
- fetch
- field-monitor
- gnome-boxes
- kdePackages.kpmcore
- appvm
- kdePackages.partitionmanager
- libguestfs (python314Packages.guestfs)
- libvirt
- libvirt-dbus
- libvirt-glib
- mgmt
- minikube
- nagiosPlugins.check_zfs
- librenms
- ocamlPackages.ocaml_libvirt (ocamlPackages_latest.ocaml_libvirt)
- perlPackages.SysVirt (perl5Packages.SysVirt)
- podman-bootc
- prometheus-libvirt-exporter
- calamares
- python313Packages.libvirt-python
- python314Packages.libvirt-python
- rubyPackages.ruby-libvirt (rubyPackages_3_4.ruby-libvirt)
- rubyPackages_3_3.ruby-libvirt
- rubyPackages_4_0.ruby-libvirt
- sanoid
- calamares-nixos
- tzpfms
- python313Packages.guestfs
- virt-manager
- virt-top
- virt-viewer
- virtnbdbackup
- zfs (zfs_2_4, zfs_unstable)
- zfs_2_3
- vagrant
- zfstools
- zpool-auto-expand-partitions
- zxfer
- diffoscope
