From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtools: 4.0.49 -> 4.0.50
Date: Mon, 02 Nov 2026 02:57:04 +0000
Message-ID: <581950.c6567949790@nixpkgs.nixlore.dev>
In-Reply-To: <581950@nixpkgs.nixlore.dev>
References: <581950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581950#issuecomment-6567949790
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`49eb906`](https://github.com/Defelo/nixpkgs-review-gha/commit/49eb906bd8207a0a80613f963fbd9cc908518754))

Command: `nixpkgs-review pr 581950`
Commit: [`4e68f6396de2c8ed64b19b1bd57da45133970b1c`](https://github.com/NixOS/nixpkgs/commit/4e68f6396de2c8ed64b19b1bd57da45133970b1c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4e68f6396de2c8ed64b19b1bd57da45133970b1c..pull/581950/head))
Merge: [`30d6e08de11e95a73dbb2919320eeb887fbe535d`](https://github.com/NixOS/nixpkgs/commit/30d6e08de11e95a73dbb2919320eeb887fbe535d)

Triggered by @quantenzitrone (74491719)
Logs: https://github.com/quantenzitrone/nixpkgs-review-gha/actions/runs/41372616815/attempts/1

---
### `x86_64-linux`
:white_check_mark: 50 packages built:

- bootiso
- collectd
- distrobuilder
- appvm
- fwanalyzer
- fwup
- gnome-boxes
- gparted
- OVMFFull
- impression
- ipxe
- gparted-full
- kraft
- libvirt
- libvirt-dbus
- libvirt-glib
- libvmi
- limine-full
- memtest86-efi
- field-monitor
- minikube
- mtools
- ocamlPackages.ocaml-solo5 (ocamlPackages_latest.ocaml-solo5)
- ocamlPackages.ocaml_libvirt (ocamlPackages_latest.ocaml_libvirt)
- mgmt
- librenms
- perlPackages.SysVirt (perl5Packages.SysVirt)
- podman-bootc
- prometheus-libvirt-exporter
- ocamlPackages.oxenstored (ocamlPackages_latest.oxenstored)
- python314Packages.libvirt-python
- xen (python314Packages.xen)
- qemu_xen
- python313Packages.xen
- quickemu
- rubyPackages.ruby-libvirt (rubyPackages_3_4.ruby-libvirt)
- rubyPackages_4_0.ruby-libvirt
- solo5
- syslinux
- ubports-pdk
- python313Packages.libvirt-python
- virt-manager
- virt-top
- virt-viewer
- unetbootin
- wimlib
- woeusb
- xen-guest-agent
- virtnbdbackup
- quickgui

---
### `aarch64-linux`
:x: 6 packages failed to build:

- gparted
- gparted-full
- limine-full
- memtest86-efi
- gnome-boxes
- OVMFFull
:white_check_mark: 5 packages built:

- fwup
- fwanalyzer
- ipxe
- mtools
- ubports-pdk

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 3 packages built:

- OVMFFull
- mtools
- wimlib
