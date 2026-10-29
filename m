From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: enable libudev support in userspace
Date: Thu, 29 Oct 2026 20:39:34 +0000
Message-ID: <578121.c6507799326@nixpkgs.nixlore.dev>
In-Reply-To: <578121@nixpkgs.nixlore.dev>
References: <578121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578121#issuecomment-6507799326
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 578121 --additional-package zfs_2_4.tests --additional-package zfs_2_3.tests`
Commit: `fb689dccad95876f65c279c735168ce4f1e79a36`

---
### `x86_64-linux`

  ⏩ 6 packages marked as broken and skipped:

- libguestfs
- python313Packages.guestfs
- python314Packages.guestfs
- virt-v2v
- vagrant
- diffoscope

  ✅ 3 tests built:

- zfs_2_3.tests.series_2_3
- zfs_2_4.tests.series_2_4
- zfs_2_4.tests.installer (zfs_2_3.tests.installer)

  ✅ 44 packages built:

- booster
- collectd
- appvm
- easysnap
- facter
- fastfetch
- fastfetch-unwrapped
- fetch
- durdraw
- calamares
- kdePackages.kpmcore
- kdePackages.partitionmanager
- calamares-nixos
- libvirt
- libvirt-dbus
- libvirt-glib
- gnome-boxes
- mgmt
- minikube
- libvmi
- ocamlPackages.ocaml_libvirt (ocamlPackages_latest.ocaml_libvirt)
- perlPackages.SysVirt (perl5Packages.SysVirt)
- podman-bootc
- prometheus-libvirt-exporter
- nagiosPlugins.check_zfs
- python313Packages.libvirt-python
- python314Packages.libvirt-python
- python314Packages.py-libzfs
- field-monitor
- python313Packages.py-libzfs
- rubyPackages.ruby-libvirt (rubyPackages_3_4.ruby-libvirt)
- rubyPackages_4_0.ruby-libvirt
- sanoid
- virt-manager
- virt-top
- virt-viewer
- tzpfms
- zfs (zfs_2_4, zfs_unstable)
- zfs_2_3
- librenms
- virtnbdbackup
- zfstools
- zpool-auto-expand-partitions
- zxfer
