From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {libisofs,libburn,libisoburn}: adopt, modernize, cleanup
Date: Tue, 17 Nov 2026 17:19:31 +0000
Message-ID: <589558.c6955470364@nixpkgs.nixlore.dev>
In-Reply-To: <589558@nixpkgs.nixlore.dev>
References: <589558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589558#issuecomment-6955470364
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`272fbe1`](https://github.com/Defelo/nixpkgs-review-gha/commit/272fbe1ae308c5076fed59d02e08627e9e6fd39f))

Command: `nixpkgs-review pr 589558`
Commit: [`90605af0a78294a7e7d70df00da06c9ce613f948`](https://github.com/NixOS/nixpkgs/commit/90605af0a78294a7e7d70df00da06c9ce613f948) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/90605af0a78294a7e7d70df00da06c9ce613f948..pull/589558/head))
Merge: [`2d98639295012d84aaa20be1aee398afcc07189c`](https://github.com/NixOS/nixpkgs/commit/2d98639295012d84aaa20be1aee398afcc07189c)

Logs: https://github.com/ccicnce113424/nixpkgs-review-gha/actions/runs/44114842931/attempts/1

---
### `x86_64-linux`

  :x: 1 package failed to build:

- mgmt

  :white_check_mark: 48 packages built:

- appvm
- brasero-unwrapped
- brasero
- collectd
- OVMFFull
- field-monitor
- ipxe
- gnome-boxes
- kraft
- libburn
- libguestfs (python314Packages.guestfs)
- xorriso (libisoburn)
- libisofs
- librenms
- libvirt
- libvirt-dbus
- libvirt-glib
- libvmi
- minikube
- ocamlPackages.ocaml_libvirt (ocamlPackages_latest.ocaml_libvirt)
- kdePackages.k3b
- ocamlPackages.oxenstored (ocamlPackages_latest.oxenstored)
- perlPackages.SysVirt (perl5Packages.SysVirt)
- podman-bootc
- prometheus-libvirt-exporter
- pix
- python313Packages.guestfs
- python313Packages.libvirt-python
- python313Packages.xen
- python314Packages.libvirt-python
- xen (python314Packages.xen)
- qemu_xen
- quickemu
- proxmox-auto-install-assistant
- rhythmbox
- rubyPackages.ruby-libvirt (rubyPackages_3_4.ruby-libvirt)
- rubyPackages_4_0.ruby-libvirt
- sound-juicer
- vagrant
- virt-manager
- virt-top
- virt-v2v
- virt-viewer
- quickgui
- xen-guest-agent
- xfburn
- virtnbdbackup
- diffoscope

---
### `aarch64-linux`

  :white_check_mark: 15 packages built:

- brasero-unwrapped
- brasero
- ipxe
- libburn
- xorriso (libisoburn)
- libisofs
- OVMFFull
- podman-bootc
- pix
- rhythmbox
- sound-juicer
- virt-manager
- xfburn
- kdePackages.k3b
- proxmox-auto-install-assistant

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 6 packages built:

- OVMFFull
- libburn
- xorriso (libisoburn)
- libisofs
- podman-bootc
- virt-manager
