From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simdutf: 7.6.0 -> 7.7.0
Date: Sat, 22 Nov 2025 15:59:04 +0000
Message-ID: <463994.c3566831358@nixpkgs.nixlore.dev>
In-Reply-To: <463994@nixpkgs.nixlore.dev>
References: <463994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463994#issuecomment-3566831358
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 463994`
Commit: `67fe3faca7ead2b6754a327980e2fe2b065b2720`

---
### `x86_64-linux`

  :fast_forward: 13 packages marked as broken and skipped:

- haskellPackages.manatee-all
- haskellPackages.manatee-terminal
- haskellPackages.manatee-terminal.data
- haskellPackages.manatee-terminal.doc
- haskellPackages.termonad
- haskellPackages.termonad.doc
- haskellPackages.vte
- haskellPackages.vte.data
- haskellPackages.vte.doc
- haskellPackages.vtegtk3
- haskellPackages.vtegtk3.data
- haskellPackages.vtegtk3.doc
- termonad

  :x: 5 packages failed to build:

- multipass
- qemu_full
- qemu_full.debug
- qemu_full.doc
- qemu_full.ga

  :white_check_mark: 127 packages built:

- OVMFFull
- OVMFFull.fd
- alpaca
- appvm
- apx-gui
- blackbox-terminal
- budgie-control-center
- budgie-control-center.debug
- cherrytree
- cinnamon-gsettings-overrides
- colima
- cot (python313Packages.cot)
- cot.dist (python313Packages.cot.dist)
- debos
- diffoscope
- diffoscope.dist
- diffoscope.man
- envision
- envision-unwrapped
- gamt
- geany-with-vte
- germinal
- gnome-boxes
- gnome-builder
- gnome-builder.devdoc
- gnome-color-manager
- gnome-console
- gnome-control-center
- gnome-control-center.debug
- gnome-terminal
- gnomeExtensions.ddterm
- gnomeExtensions.drop-down-terminal
- goldboot
- gtkd
- gtkdialog
- gtkterm
- guake
- guestfs-tools
- haskellPackages.gi-vte
- haskellPackages.gi-vte.doc
- ivyterm
- kata-runtime
- kermit-terminal
- kermit-terminal.man
- ladybird
- libguestfs (python313Packages.guestfs)
- libguestfs-with-appliance
- libguestfs-with-appliance.guestfsd
- libguestfs.guestfsd (python313Packages.guestfs.guestfsd)
- lima
- lxterminal
- mate.mate-terminal
- mkosi-full
- mkosi-full.dist
- mkosi-full.man
- mlterm
- mlterm-wayland
- nemiver
- nemu
- neovim-gtk
- newelle
- nixpkgs-manual
- open-watcom-bin
- open-watcom-bin-unwrapped
- orbiton
- out-of-tree
- pantheon-tweaks
- pantheon.elementary-code
- pantheon.elementary-terminal
- phosh
- phosh-mobile-settings
- pods
- ptyxis
- python312Packages.cot
- python312Packages.cot.dist
- python312Packages.guestfs
- python312Packages.guestfs.guestfsd
- qemu
- qemu.debug
- qemu.doc
- qemu.ga
- qemu_kvm
- qemu_kvm.debug
- qemu_kvm.doc
- qemu_kvm.ga
- qtemu
- quickemu
- quickgui
- quickgui.debug
- quickgui.pubcache
- remmina
- roxterm
- sakura
- seabird
- simdutf
- stupidterm
- terminator
- terminator.dist
- termite (termite-unwrapped)
- termite.terminfo (termite-unwrapped.terminfo)
- themechanger
- tilda
- tilix
- timeshift
- timeshift-minimal
- timeshift-minimal.man
- timeshift-unwrapped
- timeshift-unwrapped.man
- timeshift.man
- tym
- vagrant
- vala-language-server
- virt-manager
- virt-v2v
- virt-viewer
- vmctl
- vscode-extensions.prince781.vala
- vte
- vte-gtk4
- vte-gtk4.dev
- vte-gtk4.devdoc
- vte.dev
- vte.devdoc
- xemu
- xemu.debug
- xfce.xfce4-terminal
- zepp-simulator
