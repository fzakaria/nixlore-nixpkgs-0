From: "not-mln" <not-mln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: keyboard backlight no work out off hibernate !
Date: Sat, 27 Sep 2025 07:39:32 +0000
Message-ID: <446562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446562
X-GitHub-Login: not-mln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After exiting the hibernation mode, the keyboard backlight stops working - it lights up at full power, does not respond to keyboard shortcuts and commands from the terminal!
Tested on lts, latest, and cachyos kernels!
There are no such problems in Fedora 42 with kernel 6.14!!!

asus rog flow x13 GV302XA laptop


 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.9-cachyos, NixOS, 25.11 (Xantusia), 25.11.20250924.e643668`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/ns30sqxb36k8jrds8z18rv96bpnwc60d-source`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/446562
