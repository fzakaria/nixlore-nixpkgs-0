From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtools: split info & man outputs
Date: Fri, 23 Jan 2026 14:15:23 +0000
Message-ID: <483028.c3790453032@nixpkgs.nixlore.dev>
In-Reply-To: <483028@nixpkgs.nixlore.dev>
References: <483028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483028#issuecomment-3790453032
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 483028`
Commit: [`d26ab8f9a5c92f4418247224d0bd7af6488490c6`](https://github.com/NixOS/nixpkgs/commit/d26ab8f9a5c92f4418247224d0bd7af6488490c6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d26ab8f9a5c92f4418247224d0bd7af6488490c6..pull/483028/head))
Merge: [`564fbd887dd8046747141608fde6c15cf2add082`](https://github.com/NixOS/nixpkgs/commit/564fbd887dd8046747141608fde6c15cf2add082)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/21286906229

---
### `x86_64-linux`

  :white_check_mark: 90 packages built:

- OVMFFull
- OVMFFull.fd
- appvm
- bootiso
- collectd
- diffoscope
- diffoscope.dist
- diffoscope.man
- distrobuilder
- docker-machine-kvm2
- fdroidserver
- fdroidserver.dist
- field-monitor
- fwanalyzer
- fwup
- gnome-boxes
- gparted
- gparted-full
- ipxe
- kraft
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
- limine-full
- limine-full.dev
- limine-full.doc
- limine-full.man
- memtest86-efi
- mgmt
- minikube
- mtools
- mtools.info
- mtools.man
- ocamlPackages.ocaml_libvirt
- ocamlPackages_latest.ocaml_libvirt
- perlPackages.SysVirt (perl5Packages.SysVirt)
- perlPackages.SysVirt.devdoc (perl5Packages.SysVirt.devdoc)
- podman-bootc
- prometheus-libvirt-exporter
- python313Packages.libvirt
- python313Packages.libvirt.dist
- xen (python313Packages.xen)
- xen.boot (python313Packages.xen.boot)
- xen.dev (python313Packages.xen.dev)
- xen.doc (python313Packages.xen.doc)
- xen.man (python313Packages.xen.man)
- python314Packages.guestfs
- python314Packages.guestfs.guestfsd
- python314Packages.libvirt
- python314Packages.libvirt.dist
- python314Packages.xen
- python314Packages.xen.boot
- python314Packages.xen.dev
- python314Packages.xen.doc
- python314Packages.xen.man
- qemu_xen
- qemu_xen.debug
- qemu_xen.doc
- qemu_xen.ga
- quickemu
- quickgui
- quickgui.debug
- quickgui.pubcache
- rubyPackages.ruby-libvirt (rubyPackages_3_3.ruby-libvirt)
- rubyPackages_3_4.ruby-libvirt
- rubyPackages_4_0.ruby-libvirt
- solo5
- solo5.debug
- syslinux
- ubports-pdk
- unetbootin
- vagrant
- virt-manager
- virt-top
- virt-v2v
- virt-viewer
- virtnbdbackup
- virtnbdbackup.dist
- wimlib
- woeusb
- xen-guest-agent

---
### `aarch64-linux`

  :white_check_mark: 18 packages built:

- OVMFFull
- OVMFFull.fd
- fwanalyzer
- fwup
- gnome-boxes
- gparted
- gparted-full
- ipxe
- limine-full
- limine-full.dev
- limine-full.doc
- limine-full.man
- memtest86-efi
- mtools
- mtools.info
- mtools.man
- quickemu
- ubports-pdk

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 7 packages built:

- OVMFFull
- OVMFFull.fd
- mtools
- mtools.info
- mtools.man
- quickemu
- wimlib

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- mtools
- mtools.info
- mtools.man
- wimlib
