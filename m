From: "andrew-isakov" <andrew-isakov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] citrix_workspace: 25.05 -> 25.08.10
Date: Fri, 05 Dec 2025 05:01:49 +0000
Message-ID: <464965.c3615317928@nixpkgs.nixlore.dev>
In-Reply-To: <464965@nixpkgs.nixlore.dev>
References: <464965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464965#issuecomment-3615317928
X-GitHub-Login: andrew-isakov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/464965#issuecomment-3614818816
my selfservice only expresses such displeasure:
```bash
 selfservice 
Gtk-Message: 07:59:43.887: Failed to load module "appmenu-gtk-module": 'gtk_module_display_init': /run/current-system/sw/lib/gtk-3.0/modules/libwindow-decorations-gtk-module.so: undefined symbol: gtk_module_display_init
(selfservice:181098): Gtk-WARNING **: 07:59:44.751: Theme directory 16/16 of theme Infinity has no size field
(selfservice:181098): Gtk-WARNING **: 07:59:44.751: Theme directory actions/apps of theme Infinity has no size field
(selfservice:181098): Gtk-WARNING **: 07:59:44.751: Theme directory 16/categories of theme Infinity has no size field
(selfservice:181098): Gtk-WARNING **: 07:59:44.751: Theme directory 16/devices of theme Infinity has no size field
(selfservice:181098): Gtk-WARNING **: 07:59:44.751: Theme directory 16/emblems of theme Infinity has no size field
(selfservice:181098): Gtk-WARNING **: 07:59:44.751: Theme directory 16/emotes of theme Infinity has no size field
(selfservice:181098): Gtk-WARNING **: 07:59:44.752: Theme directory 16/legacy of theme Infinity has no size field
(selfservice:181098): Gtk-WARNING **: 07:59:44.752: Theme directory 16/mimetypes of theme Infinity has no size field
(selfservice:181098): Gtk-WARNING **: 07:59:44.752: Theme directory 16/places of theme Infinity has no size field
(selfservice:181098): Gtk-WARNING **: 07:59:44.752: Theme directory 16/status of theme Infinity has no size field
(selfservice:181098): Gtk-WARNING **: 07:59:44.752: Theme directory 16/256 of theme Infinity has no size field
(selfservice:181098): Gtk-WARNING **: 07:59:44.752: Theme directory categories/16 of theme Infinity has no size field
(selfservice:181098): Gtk-WARNING **: 07:59:44.752: Theme directory devices/32 of theme Infinity has no size field
(selfservice:181098): Gtk-WARNING **: 07:59:44.752: Theme directory devices/8 of theme Infinity has no size field
(selfservice:181098): Gtk-WARNING **: 07:59:44.752: Theme directory status/ui of theme Infinity has no size field
```
kde+wayland
https://github.com/user-attachments/assets/0b27569e-2bda-484f-9720-eba08dc903f2
I'm not sure if citrix was interested in how it would work in COSMIC/SWAY.
