From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages: Plasma 6.5.2 -> 6.5.3
Date: Tue, 18 Nov 2025 13:11:24 +0000
Message-ID: <462891.patch.a363f16a2111@nixpkgs.nixlore.dev>
In-Reply-To: <462891@nixpkgs.nixlore.dev>
References: <462891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462891/commits/a363f16a21112cd61280227264d1b7d3fd7076de
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/generated/sources/plasma.json | 420 ++++++++++++-------------
 1 file changed, 210 insertions(+), 210 deletions(-)

diff --git a/pkgs/kde/generated/sources/plasma.json b/pkgs/kde/generated/sources/plasma.json
index 582b4288f10b..87da62de0c76 100644
--- a/pkgs/kde/generated/sources/plasma.json
+++ b/pkgs/kde/generated/sources/plasma.json
@@ -1,352 +1,352 @@
 {
   "aurorae": {
-    "version": "6.5.2",
-    "url": "mirror://kde/stable/plasma/6.5.2/aurorae-6.5.2.tar.xz",
-    "hash": "sha256-841YVc/6nXop+oA5NLunyKaEckPvdztV8iPoZLedmNM="
+    "version": "6.5.3",
+    "url": "mirror://kde/stable/plasma/6.5.3/aurorae-6.5.3.tar.xz",
+    "hash": "sha256-veKz6r6F9CQmsylkuSgqtoiKlckkmlc6aAoPJ751dHA="
   },
   "bluedevil": {
-    "version": "6.5.2",
-    "url": "mirror://kde/stable/plasma/6.5.2/bluedevil-6.5.2.tar.xz",
-    "hash": "sha256-SMO0a3mQpM+F+p0HAx5uZkIZA4hml3ki7khkt+fcQ7A="
+    "version": "6.5.3",
+    "url": "mirror://kde/stable/plasma/6.5.3/bluedevil-6.5.3.tar.xz",
+    "hash": "sha256-7kHZ+GTQSYH5ITSx+rke4jxZwW16f9x/hQqa+sfQBVo="
   },
   "breeze": {
-    "version": "6.5.2",
-    "url": "mirror://kde/stable/plasma/6.5.2/breeze-6.5.2.tar.xz",
-    "hash": "sha256-kHtfBYrKkT7INTeZ332c4MiNzaLRvLv0pTn4iGzweos="
+    "version": "6.5.3",
+    "url": "mirror://kde/stable/plasma/6.5.3/breeze-6.5.3.tar.xz",
+    "hash": "sha256-14KHWkUQwxQ1zNWq0gnrUZwKTd/bfaOS9U6uhjwuhpk="
   },
   "breeze-grub": {
-    "version": "6.5.2",
-    "url": "mirror://kde/stable/plasma/6.5.2/breeze-grub-6.5.2.tar.xz",
-    "hash": "sha256-cPqZ3+g1S8xo9Jdy/Yp2HEU8L444vocqSrxc0IQM6GA="
+    "version": "6.5.3",
+    "url": "mirror://kde/stable/plasma/6.5.3/breeze-grub-6.5.3.tar.xz",
+    "hash": "sha256-SFOW2Up8UGzeZlxr+4BuT208kOIxmU+d3EsBU3V2e+M="
   },
   "breeze-gtk": {
-    "version": "6.5.2",
-    "url": "mirror://kde/stable/plasma/6.5.2/breeze-gtk-6.5.2.tar.xz",
-    "hash": "sha256-xoLa9fYW0D24VleXiSeKocNjLy1U+xCPBOLMgamu/bk="
+    "version": "6.5.3",
+    "url": "mirror://kde/stable/plasma/6.5.3/breeze-gtk-6.5.3.tar.xz",
+    "hash": "sha256-0mpg9i/OwNq4IBeGP0tb64oHt6IcpIr0Rw5FC/nco6o="
   },
   "breeze-plymouth": {
-    "version": "6.5.2",
-    "url": "mirror://kde/stable/plasma/6.5.2/breeze-plymouth-6.5.2.tar.xz",
-    "hash": "sha256-l8x40alOENpET+Ne04RBucOIdER6RNy5z1NbQveJo3A="
+    "version": "6.5.3",
+    "url": "mirror://kde/stable/plasma/6.5.3/breeze-plymouth-6.5.3.tar.xz",
+    "hash": "sha256-5RVJfEOFu9vXFd05NHSURPtOAqN0Is5EicGIcF4FNpo="
   },
   "discover": {
-    "version": "6.5.2",
-    "url": "mirror://kde/stable/plasma/6.5.2/discover-6.5.2.tar.xz",
-    "hash": "sha256-GYgdD1yXUdlZ8uzvS09opwswSmyXy1V5+kqsl8uvJEo="
+    "version": "6.5.3",
+    "url": "mirror://kde/stable/plasma/6.5.3/discover-6.5.3.tar.xz",
+    "hash": "sha256-2FutPU1ugVREFgzZ1uG9NX3IOZUQ+0Uv77JVmqruiYI="
   },
   "drkonqi": {
-    "version": "6.5.2",
-    "url": "mirror://kde/stable/plasma/6.5.2/drkonqi-6.5.2.tar.xz",
-    "hash": "sha256-G5Gd4KutbzSMKCB6qfpGy6WZL1Gx00lNke6WukdVT+g="
+    "version": "6.5.3",
+    "url": "mirror://kde/stable/plasma/6.5.3/drkonqi-6.5.3.tar.xz",
+    "hash": "sha256-P361CnXx/geU4ipxV7w7Zjtn5E/tg2NRbxoYkwXf6v4="
   },
   "flatpak-kcm": {
-    "version": "6.5.2",
-    "url": "mirror://kde/stable/plasma/6.5.2/flatpak-kcm-6.5.2.tar.xz",
-    "hash": "sha256-HwsfFZ0kD1Cq+hs3xnZ4ukSrMI1gJAhKUEswyGIMrIU="
+    "version": "6.5.3",
+    "url": "mirror://kde/stable/plasma/6.5.3/flatpak-kcm-6.5.3.tar.xz",
+    "hash": "sha256-QnBULxIREYZSy1o7kZixsBGNSYHHaYe5g0JpKmvKAaE="
   },
   "kactivitymanagerd": {
-    "version": "6.5.2",
-    "url": "mirror://kde/stable/plasma/6.5.2/kactivitymanagerd-6.5.2.tar.xz",
-    "hash": "sha256-kzK18PyG+AakgLtFESaTqD35BtuOrdwkF0Wemm18320="
+    "version": "6.5.3",
+    "url": "mirror://kde/stable/plasma/6.5.3/kactivitymanagerd-6.5.3.tar.xz",
+    "hash": "sha256-rscEXnx5aZLiJneOnozXIOE7yI+f5CTf5wV0na98L+0="
   },
   "kde-cli-tools": {
-    "version": "6.5.2",
-    "url": "mirror://kde/stable/plasma/6.5.2/kde-cli-tools-6.5.2.tar.xz",
-    "hash": "sha256-g08dpx7G+estBWAhgICg8CoAzWYJye1UZAEXAMKKChw="
+    "version": "6.5.3",
+    "url": "mirror://kde/stable/plasma/6.5.3/kde-cli-tools-6.5.3.tar.xz",
+    "hash": "sha256-/VMsPfWm20FRgIK8lFw2kxyNqCkRfCE3+zC5ORrrY/w="
   },
   "kde-gtk-config": {
-    "version": "6.5.2",
-    "url": "mirror://kde/stable/plasma/6.5.2/kde-gtk-config-6.5.2.tar.xz",
-    "hash": "sha256-zDfNNAG+DOZ2ZjyLohQT96P7Msc7aE8i0XKmKt5OjSk="
+    "version": "6.5.3",
+    "url": "mirror://kde/stable/plasma/6.5.3/kde-gtk-config-6.5.3.tar.xz",
+    "hash": "sha256-jyRSFJWF4+BciP/tuC5D2sHsdmmgjmozwDutAzKJnz4="
   },
   "kdecoration": {
-    "version": "6.5.2",
-    "url": "mirror://kde/stable/plasma/6.5.2/kdecoration-6.5.2.tar.xz",
-    "hash": "sha256-KWPcRP8rHMfqRMuzgA01xNC86teDcoF5r9pQTMBhFXY="
+    "version": "6.5.3",
+    "url": "mirror://kde/stable/plasma/6.5.3/kdecoration-6.5.3.tar.xz",
+    "hash": "sha256-MjihNaZwNvhtlX81JHxR6xjktGYJJgR4pmMMrck0Sb0="
   },
   "kdeplasma-addons": {
-    "version": "6.5.2",
-    "url": "mirror://kde/stable/plasma/6.5.2/kdeplasma-addons-6.5.2.tar.xz",
-    "hash": "sha256-k1scookMqwPvm/DKzI+1pgRPpohIfUtg+XqyOaO5VoQ="
+    "version": "6.5.3",
+    "url": "mirror://kde/stable/plasma/6.5.3/kdeplasma-addons-6.5.3.tar.xz",
+    "hash": "sha256-hCZCmq8VvzPTx7f2GDfptWeem3znP2EiczmKepd8Yoc="
   },
   "kgamma": {
-    "version": "6.5.2",
-    "url": "mirror://kde/stable/plasma/6.5.2/kgamma-6.5.2.tar.xz",
-    "hash": "sha256-U4NT/837fm1m4WsaP6//pHiyk8fVdlbKcQFvKut4Lu4="
+    "version": "6.5.3",
+    "url": "mirror://kde/stable/plasma/6.5.3/kgamma-6.5.3.tar.xz",
+    "hash": "sha256-gfa5/TueYUXRHznfkUl1cLJF14welMPuHmHWL7gDlg0="
   },
   "kglobalacceld": {
-    "version": "6.5.2",
-    "url": "mirror://kde/stable/plasma/6.5.2/kglobalacceld-6.5.2.tar.xz",
-    "hash": "sha256-iVTHt1TiKv/X9570Bh9a4McXmPe8VTHqyMd4k2uk9fY="
+    "version": "6.5.3",
+    "url": "mirror://kde/stable/plasma/6.5.3/kglobalacceld-6.5.3.tar.xz",
+    "hash": "sha256-R6nJgVsd00/Z7HfygmzpWSFvASdYUzdZNkNPEtySh9I="
   },
   "kinfocenter": {
-    "version": "6.5.2",
-    "url": "mirror://kde/stable/plasma/6.5.2/kinfocenter-6.5.2.tar.xz",
-    "hash": "sha256-/+CaFpx2x5zlUe8rTu6XpuHYcm0LGi/CR/eNoYhgRkk="
+    "version": "6.5.3",
+    "url": "mirror://kde/stable/plasma/6.5.3/kinfocenter-6.5.3.tar.xz",
+    "hash": "sha256-wrRk7VgKCCPY0XH7LRpTOmqi2huItBQtNgRTwVKDQwQ="
   },
   "kmenuedit": {
-    "version": "6.5.2",
-    "url": "mirror://kde/stable/plasma/6.5.2/kmenuedit-6.5.2.tar.xz",
-    "hash": "sha256-jmHvx08nPw2UwejXgN/kqi9Qpr6a3qaJpDZ+DyLMy1U="
+    "version": "6.5.3",
+    "url": "mirror://kde/stable/plasma/6.5.3/kmenuedit-6.5.3.tar.xz",
+    "hash": "sha256-5QA00JFjVIb1Lo1De7ujg9DfAYWkFm0ZfTH4dl5bCuc="
   },
   "knighttime": {
-    "version": "6.5.2",
-    "url": "mirror://kde/stable/plasma/6.5.2/knighttime-6.5.2.tar.xz",
-    "hash": "sha256-z/zPpFuzAU5eAn3aqflUnIhAhHoGU5Qs7EIRS8XPnw0="
+    "version": "6.5.3",
+    "url": "mirror://kde/stable/plasma/6.5.3/knighttime-6.5.3.tar.xz",
+    "hash": "sha256-Gu+3bcfhD3IrrGwMQphajowi3EDs4eqG0SxE1taVa5k="
   },
   "kpipewire": {
-    "version": "6.5.2",
-    "url": "mirror://kde/stable/plasma/6.5.2/kpipewire-6.5.2.tar.xz",
-    "hash": "sha256-Wq9FfQj8Ut6iVOqlt+Bc8OkVABQR9P3W8vSqCxKQ/ok="
+    "version": "6.5.3",
+    "url": "mirror://kde/stable/plasma/6.5.3/kpipewire-6.5.3.tar.xz",
+    "hash": "sha256-Dw+IQFfHkCbOaak/LtltM1gUABVf7Ivdzi0ro7GX3MU="
   },
   "krdp": {
-    "version": "6.5.2",
-    "url": "mirror://kde/stable/plasma/6.5.2/krdp-6.5.2.tar.xz",
-    "hash": "sha256-IKsnIvIpcQZpIAw9/DWIjOxuKzw43OEguwW5nKN9WP8="
+    "version": "6.5.3",
+    "url": "mirror://kde/stable/plasma/6.5.3/krdp-6.5.3.tar.xz",
+    "hash": "sha256-W+z7fNiPdW31LU8g0/IytkUwPG4TLW1+33W2bhNC0ro="
   },
   "kscreen": {
-    "version": "6.5.2",
-    "url": "mirror://kde/stable/plasma/6.5.2/kscreen-6.5.2.tar.xz",
-    "hash": "sha256-nIFP1C+XMBlvwMnmIwqFv8gATA5XMrBIedNdtNe5xGg="
+    "version": "6.5.3",
+    "url": "mirror://kde/stable/plasma/6.5.3/kscreen-6.5.3.tar.xz",
+    "hash": "sha256-fwnvdUbO8khN/+CRhT1pKK2jindtX78LENR6yW3poMc="
   },
   "kscreenlocker": {
-    "version": "6.5.2",
-    "url": "mirror://kde/stable/plasma/6.5.2/kscreenlocker-6.5.2.tar.xz",
-    "hash": "sha256-0AmJSoiWSgxENw3dWoO3qV5k9qrS9Hsm/vfMiB0NBLY="
+    "version": "6.5.3",
+    "url": "mirror://kde/stable/plasma/6.5.3/kscreenlocker-6.5.3.tar.xz",
+    "hash": "sha256-JkZKRhNHMF8qLLOyjjoOj8YC/KbKirXSynE3O32dpo4="
   },
   "ksshaskpass": {
-    "version": "6.5.2",
-    "url": "mirror://kde/stable/plasma/6.5.2/ksshaskpass-6.5.2.tar.xz",
-    "hash": "sha256-4c2svd5GS3crwpvVIN3iUDtU9+JPasnKPv1+ycqdjGI="
+    "version": "6.5.3",
+    "url": "mirror://kde/stable/plasma/6.5.3/ksshaskpass-6.5.3.tar.xz",
+    "hash": "sha256-2vXSFN7Mz7Xyi5LhyLwQKL8FEbJa2fUBFoSPXavpbg4="
   },
   "ksystemstats": {
-    "version": "6.5.2",
-    "url": "mirror://kde/stable/plasma/6.5.2/ksystemstats-6.5.2.tar.xz",
-    "hash": "sha256-2MJyoyQv5dCTe54wUbMCM1sw68MijoLWVJwSpOWIb8o="
+    "version": "6.5.3",
+    "url": "mirror://kde/stable/plasma/6.5.3/ksystemstats-6.5.3.tar.xz",
+    "hash": "sha256-GbN+ASZI0n/ob6MA0s0s5lwhZy07ohRcplVbrw4qqRM="
   },
   "kwallet-pam": {
-    "version": "6.5.2",
-    "url": "mirror://kde/stable/plasma/6.5.2/kwallet-pam-6.5.2.tar.xz",
-    "hash": "sha256-X8P6pZQR7tdCg9aqVMLev8fmorMIjXBRrmL99iaK6HY="
+    "version": "6.5.3",
+    "url": "mirror://kde/stable/plasma/6.5.3/kwallet-pam-6.5.3.tar.xz",
+    "hash": "sha256-NvH4KbfonJdu7eN35sEhrp0bRAJcontVZW8lfRiNDHQ="
   },
   "kwayland": {
-    "version": "6.5.2",
-    "url": "mirror://kde/stable/plasma/6.5.2/kwayland-6.5.2.tar.xz",
-    "hash": "sha256-qmPjdT4kHzlV64Bq6Rrx85Y+QuxzHyuKIzARm2XLVXo="
+    "version": "6.5.3",
+    "url": "mirror://kde/stable/plasma/6.5.3/kwayland-6.5.3.tar.xz",
+    "hash": "sha256-5sE7ekgSckEC/i+C9QLkL4gSEUOBqCu4G4YT6lqzhyU="
   },
   "kwayland-integration": {
-    "version": "6.5.2",
-    "url": "mirror://kde/stable/plasma/6.5.2/kwayland-integration-6.5.2.tar.xz",
-    "hash": "sha256-TRCULpmoY3aEoT4b5HIeIFdEgrUr8b6yXRf99QG9XQY="
+    "version": "6.5.3",
+    "url": "mirror://kde/stable/plasma/6.5.3/kwayland-integration-6.5.3.tar.xz",
+    "hash": "sha256-FydO4DEBAM9/Ey+lN3ohFrTmjt9K2A0k4mppaBb+6nM="
   },
   "kwin": {
-    "version": "6.5.2",
-    "url": "mirror://kde/stable/plasma/6.5.2/kwin-6.5.2.tar.xz",
-    "hash": "sha256-O+DVaf40La3e6Fm6tq79oy1wVrYB6EA46K+SWT8UB3Q="
+    "version": "6.5.3",
+    "url": "mirror://kde/stable/plasma/6.5.3/kwin-6.5.3.tar.xz",
+    "hash": "sha256-kOr3TXczpZHl+RcLWaSe4ONoTelUq3Vv7wQhwDUUn3E="
   },
   "kwin-x11": {
-    "version": "6.5.2",
-    "url": "mirror://kde/stable/plasma/6.5.2/kwin-x11-6.5.2.tar.xz",
-    "hash": "sha256-Yy5rFMfTArbv7GKrCEJqkkynIMtvsgfw+SLln39oklY="
+    "version": "6.5.3",
+    "url": "mirror://kde/stable/plasma/6.5.3/kwin-x11-6.5.3.tar.xz",
+    "hash": "sha256-rnUVpZDXn4YT3DIrRBNyTLBGZ3EDaYb0fQEs7Oeem9k="
   },
   "kwrited": {
-    "version": "6.5.2",
-    "url": "mirror://kde/stable/plasma/6.5.2/kwrited-6.5.2.tar.xz",
-    "hash": "sha256-AJVfKaxwbM6qYDhz80NHQ5VtrERNHJDYUnqj87MrCYk="
+    "version": "6.5.3",
+    "url": "mirror://kde/stable/plasma/6.5.3/kwrited-6.5.3.tar.xz",
+    "hash": "sha256-HB9zeSc+qnmRio+r1hcIztxIJpxNNn8vpWQwnkHTcJw="
   },
   "layer-shell-qt": {
-    "version": "6.5.2",
-    "url": "mirror://kde/stable/plasma/6.5.2/layer-shell-qt-6.5.2.tar.xz",
-    "hash": "sha256-RTC7iOP7K2NYuoFpoMg5ItnbwzIQ+NjSt9BHndRJYz0="
+    "version": "6.5.3",
+    "url": "mirror://kde/stable/plasma/6.5.3/layer-shell-qt-6.5.3.tar.xz",
+    "hash": "sha256-lNfYVKFRw/UCh0jW6ojGiiimwdjHYQ02EHRdGI0nMEk="
   },
   "libkscreen": {
-    "version": "6.5.2",
-    "url": "mirror://kde/stable/plasma/6.5.2/libkscreen-6.5.2.tar.xz",
-    "hash": "sha256-KAmXVDSKfTr3TXm0Q9f96OaisyxuVJG1IBgNZdHhumE="
+    "version": "6.5.3",
+    "url": "mirror://kde/stable/plasma/6.5.3/libkscreen-6.5.3.tar.xz",
+    "hash": "sha256-HgA2xIhoJLvrMPPOVYueTRA3OIXmAIfW2RVT8nN00i8="
   },
   "libksysguard": {
-    "version": "6.5.2",
-    "url": "mirror://kde/stable/plasma/6.5.2/libksysguard-6.5.2.tar.xz",
-    "hash": "sha256-TSOiKHHKlHz2/Loh47xNGr0WqrsvchGZ36NP0z+JRfs="
+    "version": "6.5.3",
+    "url": "mirror://kde/stable/plasma/6.5.3/libksysguard-6.5.3.tar.xz",
+    "hash": "sha256-640B+89kEKnVrnjFODklJOILv03AqWGaNzKkcx1ecYc="
   },
   "libplasma": {
-    "version": "6.5.2",
-    "url": "mirror://kde/stable/plasma/6.5.2/libplasma-6.5.2.tar.xz",
-    "hash": "sha256-GU/P2XK3wIguiFKGA9iu9pqgpe8ZlzC/Wx4zAi8h5uE="
+    "version": "6.5.3",
+    "url": "mirror://kde/stable/plasma/6.5.3/libplasma-6.5.3.tar.xz",
+    "hash": "sha256-H+QPSIUBB43HAPPKAY5P9dTF00T7zUrbdqzoYmnHqfU="
   },
   "milou": {
-    "version": "6.5.2",
-    "url": "mirror://kde/stable/plasma/6.5.2/milou-6.5.2.tar.xz",
-    "hash": "sha256-hLN5xBoVTqJMAiPEbLf5HqVBDyejz/AStK7cOEHnm70="
+    "version": "6.5.3",
+    "url": "mirror://kde/stable/plasma/6.5.3/milou-6.5.3.tar.xz",
+    "hash": "sha256-cnOvFoA9eFGo+ObbZggWWvSbd9E6fsauPPiOjjZyHLc="
   },
   "ocean-sound-theme": {
-    "version": "6.5.2",
-    "url": "mirror://kde/stable/plasma/6.5.2/ocean-sound-theme-6.5.2.tar.xz",
-    "hash": "sha256-fju1kwnlT4qj5jA6cNrA66kWYuCgcJ0EH9Bzci8G7pE="
+    "version": "6.5.3",
+    "url": "mirror://kde/stable/plasma/6.5.3/ocean-sound-theme-6.5.3.tar.xz",
+    "hash": "sha256-QSmDsRVvICX8FYFQdfKbG5bzvC3hXFQM6iViRSEYQfY="
   },
   "oxygen": {
-    "version": "6.5.2",
-    "url": "mirror://kde/stable/plasma/6.5.2/oxygen-6.5.2.tar.xz",
-    "hash": "sha256-00nHko8GiYIze7RUgewZ2UKmj0fg8KJeuDnqL/NYVWo="
+    "version": "6.5.3",
+    "url": "mirror://kde/stable/plasma/6.5.3/oxygen-6.5.3.tar.xz",
+    "hash": "sha256-N5+Y252Cm5dbClmjilbZoyT+rEu2+V/CCl6loiA9bZQ="
   },
   "oxygen-sounds": {
-    "version": "6.5.2",
-    "url": "mirror://kde/stable/plasma/6.5.2/oxygen-sounds-6.5.2.tar.xz",
-    "hash": "sha256-EPWqgfxNIUhCKu6OBpKI1SJnISPjEId90hBUN7ai5hc="
+    "version": "6.5.3",
+    "url": "mirror://kde/stable/plasma/6.5.3/oxygen-sounds-6.5.3.tar.xz",
+    "hash": "sha256-mw4pp6gZ5q7qCb3TenQTQRX/ZnboK6dvOXuodsbxpyI="
   },
   "plasma-activities": {
-    "version": "6.5.2",
-    "url": "mirror://kde/stable/plasma/6.5.2/plasma-activities-6.5.2.tar.xz",
-    "hash": "sha256-OXg9Mk88A0BFIbSSZNNBNXVtALzq1GF3pLmJ+L6nRJo="
+    "version": "6.5.3",
+    "url": "mirror://kde/stable/plasma/6.5.3/plasma-activities-6.5.3.tar.xz",
+    "hash": "sha256-67KZCpUEhk7TMt6D+SlBkkr6dOV5udG0Brudh20O4h0="
   },
   "plasma-activities-stats": {
-    "version": "6.5.2",
-    "url": "mirror://kde/stable/plasma/6.5.2/plasma-activities-stats-6.5.2.tar.xz",
-    "hash": "sha256-uaZbFk7XowEhGOCJFnDKXoKHssuPQvVi3H9kmFL0kAA="
+    "version": "6.5.3",
+    "url": "mirror://kde/stable/plasma/6.5.3/plasma-activities-stats-6.5.3.tar.xz",
+    "hash": "sha256-3PMkaMumXscGfqY6rAz61BncJJdYBmmYk2mYFO45/NQ="
   },
   "plasma-browser-integration": {
-    "version": "6.5.2",
-    "url": "mirror://kde/stable/plasma/6.5.2/plasma-browser-integration-6.5.2.tar.xz",
-    "hash": "sha256-gVtIMUrwSqvnghJe+eut59UIedqe471+2yOEnNpmAqs="
+    "version": "6.5.3",
+    "url": "mirror://kde/stable/plasma/6.5.3/plasma-browser-integration-6.5.3.tar.xz",
+    "hash": "sha256-zE1y8l5CkRDCpa0q2AjeN+0TiVfjLe/cFdGcigv/3U4="
   },
   "plasma-desktop": {
-    "version": "6.5.2",
-    "url": "mirror://kde/stable/plasma/6.5.2/plasma-desktop-6.5.2.tar.xz",
-    "hash": "sha256-sLKzNR/I5vU/BnPnu04HctnfYg6dPeZeZR09cDBselg="
+    "version": "6.5.3",
+    "url": "mirror://kde/stable/plasma/6.5.3/plasma-desktop-6.5.3.tar.xz",
+    "hash": "sha256-u3ZKLJd0f54wJ0KUJwRnVPs6x9/2rIIXFRHHFvqk0Lc="
   },
   "plasma-dialer": {
-    "version": "6.5.2",
-    "url": "mirror://kde/stable/plasma/6.5.2/plasma-dialer-6.5.2.tar.xz",
-    "hash": "sha256-Sr/LxXutBI5pAv6s2uDtCGnLBr6fkgTQ89Mq4TrWeHg="
+    "version": "6.5.3",
+    "url": "mirror://kde/stable/plasma/6.5.3/plasma-dialer-6.5.3.tar.xz",
+    "hash": "sha256-ZbmtEPxJf3Bk+9bPBeFtCadTTspxcLW0Tky51RMoa6s="
   },
   "plasma-disks": {
-    "version": "6.5.2",
-    "url": "mirror://kde/stable/plasma/6.5.2/plasma-disks-6.5.2.tar.xz",
-    "hash": "sha256-msmFPznZ1Npyt/sP2FimSvmSuWprwl6BtVEZiN31HXs="
+    "version": "6.5.3",
+    "url": "mirror://kde/stable/plasma/6.5.3/plasma-disks-6.5.3.tar.xz",
+    "hash": "sha256-/6ismcPTQN/qCMedow34t2GOymN4NwjtG6ihBtr3m/w="
   },
   "plasma-firewall": {
-    "version": "6.5.2",
-    "url": "mirror://kde/stable/plasma/6.5.2/plasma-firewall-6.5.2.tar.xz",
-    "hash": "sha256-2hMkTe+ntKtu+1kHIQmo0zJ6fshR0V5Ho7wauhVaQd8="
+    "version": "6.5.3",
+    "url": "mirror://kde/stable/plasma/6.5.3/plasma-firewall-6.5.3.tar.xz",
+    "hash": "sha256-9b6VaxRJ+ZVq8tSg42+jwpHct2ywlQVz42Z7MsfuEGA="
   },
   "plasma-integration": {
-    "version": "6.5.2",
-    "url": "mirror://kde/stable/plasma/6.5.2/plasma-integration-6.5.2.tar.xz",
-    "hash": "sha256-ihP8/Vphz5/2g3VP5wE+JPIoW4859nmbod97ye5ffuQ="
+    "version": "6.5.3",
+    "url": "mirror://kde/stable/plasma/6.5.3/plasma-integration-6.5.3.tar.xz",
+    "hash": "sha256-qq/y0E4+f8KJNT9GTJvgsneCrjWWpTxmfO1Drmu53Lg="
   },
   "plasma-mobile": {
-    "version": "6.5.2",
-    "url": "mirror://kde/stable/plasma/6.5.2/plasma-mobile-6.5.2.tar.xz",
-    "hash": "sha256-bspdBG7Uas2u3GShUIwG6BzJogWgyhYJ6IqU6QeLgGc="
+    "version": "6.5.3",
+    "url": "mirror://kde/stable/plasma/6.5.3/plasma-mobile-6.5.3.tar.xz",
+    "hash": "sha256-a+TU1gevnBYbkg8TClUyuYyL8+4kMLi+IruyEQdbMFk="
   },
   "plasma-nano": {
-    "version": "6.5.2",
-    "url": "mirror://kde/stable/plasma/6.5.2/plasma-nano-6.5.2.tar.xz",
-    "hash": "sha256-wjzWhBCqU7CAmWhPDCg4RH24FhX79o2pN95uW4VUsgM="
+    "version": "6.5.3",
+    "url": "mirror://kde/stable/plasma/6.5.3/plasma-nano-6.5.3.tar.xz",
+    "hash": "sha256-4wECuW6/1MYdMMnPqA+a+ybWHvrt96UggNCKUOt8DLc="
   },
   "plasma-nm": {
-    "version": "6.5.2",
-    "url": "mirror://kde/stable/plasma/6.5.2/plasma-nm-6.5.2.tar.xz",
-    "hash": "sha256-58Ppw4m45tjerF2eOhA74JIRH8/o3sVxg1agf7p4f9w="
+    "version": "6.5.3",
+    "url": "mirror://kde/stable/plasma/6.5.3/plasma-nm-6.5.3.tar.xz",
+    "hash": "sha256-mtaWHwzmxNGE79bufP4mH7RKrulkTrTKdMja68RW78M="
   },
   "plasma-pa": {
-    "version": "6.5.2",
-    "url": "mirror://kde/stable/plasma/6.5.2/plasma-pa-6.5.2.tar.xz",
-    "hash": "sha256-hReGSd+zf2XYON5UFRsT8KFFxBesyHm1P2L0ptLwQaE="
+    "version": "6.5.3",
+    "url": "mirror://kde/stable/plasma/6.5.3/plasma-pa-6.5.3.tar.xz",
+    "hash": "sha256-Wyzwyyxq1nGji5ojJ4SVLKVhlzD3zeMA6uMpvFaosu4="
   },
   "plasma-sdk": {
-    "version": "6.5.2",
-    "url": "mirror://kde/stable/plasma/6.5.2/plasma-sdk-6.5.2.tar.xz",
-    "hash": "sha256-EgWo57nBxQ7LKjBWLEU6Mge9e/rmhufrzyCrkZOvIj0="
+    "version": "6.5.3",
+    "url": "mirror://kde/stable/plasma/6.5.3/plasma-sdk-6.5.3.tar.xz",
+    "hash": "sha256-DosLY3mbt4VVu82I4/gEUR3utWJ4WIVFRg6MeULeD98="
   },
   "plasma-systemmonitor": {
-    "version": "6.5.2",
-    "url": "mirror://kde/stable/plasma/6.5.2/plasma-systemmonitor-6.5.2.tar.xz",
-    "hash": "sha256-CjMpu9ex9MunQ000eJXH7hgUuwZD0SALv+D/HPi8yiE="
+    "version": "6.5.3",
+    "url": "mirror://kde/stable/plasma/6.5.3/plasma-systemmonitor-6.5.3.tar.xz",
+    "hash": "sha256-pPJKX+oGPMCyLT4ENvB80mxZ8qZy/KwZln/vOlOqHY0="
   },
   "plasma-thunderbolt": {
-    "version": "6.5.2",
-    "url": "mirror://kde/stable/plasma/6.5.2/plasma-thunderbolt-6.5.2.tar.xz",
-    "hash": "sha256-V23b746OP6RNCQwj3DvT5eclgkr5Ih/dU1rUj6J/l7A="
+    "version": "6.5.3",
+    "url": "mirror://kde/stable/plasma/6.5.3/plasma-thunderbolt-6.5.3.tar.xz",
+    "hash": "sha256-YCvRd/aYjKgB64XXNyLxfYEfQBy40lzCVHOhymusihE="
   },
   "plasma-vault": {
-    "version": "6.5.2",
-    "url": "mirror://kde/stable/plasma/6.5.2/plasma-vault-6.5.2.tar.xz",
-    "hash": "sha256-wFX4WGh+tvYibTjPhFW99VEG6e+mvbPXsDuQqf+mzmk="
+    "version": "6.5.3",
+    "url": "mirror://kde/stable/plasma/6.5.3/plasma-vault-6.5.3.tar.xz",
+    "hash": "sha256-5h5HULUzsofkAUAznD9d4gPmPpBgTyCkTgboHcpcK48="
   },
   "plasma-welcome": {
-    "version": "6.5.2",
-    "url": "mirror://kde/stable/plasma/6.5.2/plasma-welcome-6.5.2.tar.xz",
-    "hash": "sha256-gJhnSo+0yycl3DwHDol9hHBHaVk2FZsASNXV0aA2lWM="
+    "version": "6.5.3",
+    "url": "mirror://kde/stable/plasma/6.5.3/plasma-welcome-6.5.3.tar.xz",
+    "hash": "sha256-ZGgg/Gk7OI1wame2oet/RAlYUfa4fpQLywfM1UGqnzk="
   },
   "plasma-workspace": {
-    "version": "6.5.2",
-    "url": "mirror://kde/stable/plasma/6.5.2/plasma-workspace-6.5.2.tar.xz",
-    "hash": "sha256-i/f6U7M+J0SOKxUfX8CGzsxdf1FjxKnY8Th15WduC6Y="
+    "version": "6.5.3",
+    "url": "mirror://kde/stable/plasma/6.5.3/plasma-workspace-6.5.3.tar.xz",
+    "hash": "sha256-/2TLrcl0k+rw9jPLAJErz8IFNt2mhLq8+ks+7NSDyhc="
   },
   "plasma-workspace-wallpapers": {
-    "version": "6.5.2",
-    "url": "mirror://kde/stable/plasma/6.5.2/plasma-workspace-wallpapers-6.5.2.tar.xz",
-    "hash": "sha256-BawdOsYHVjvxjeXOxJ9sClv1HILmuL9EZohuDRnTWTs="
+    "version": "6.5.3",
+    "url": "mirror://kde/stable/plasma/6.5.3/plasma-workspace-wallpapers-6.5.3.tar.xz",
+    "hash": "sha256-RH06VnUNU/U84aJzXzUSRGY3bOPQiQtAIAvF+4jwHZc="
   },
   "plasma5support": {
-    "version": "6.5.2",
-    "url": "mirror://kde/stable/plasma/6.5.2/plasma5support-6.5.2.tar.xz",
-    "hash": "sha256-gRVRyYxL8EK3keJjWpAP52qvKw3HG1TeyA+cOH90uO8="
+    "version": "6.5.3",
+    "url": "mirror://kde/stable/plasma/6.5.3/plasma5support-6.5.3.tar.xz",
+    "hash": "sha256-tYu3vLWRTj88dtPekg2VPIeR8Pmo4tbrhBBRsYAJeX8="
   },
   "plymouth-kcm": {
-    "version": "6.5.2",
-    "url": "mirror://kde/stable/plasma/6.5.2/plymouth-kcm-6.5.2.tar.xz",
-    "hash": "sha256-CdRfq03ykcO/58b8FC4uomReON/UWZZ1zRpOzBRmOPA="
+    "version": "6.5.3",
+    "url": "mirror://kde/stable/plasma/6.5.3/plymouth-kcm-6.5.3.tar.xz",
+    "hash": "sha256-Y0uV8uUDNcuWgQt97Y2kV/RAad5JpR7AdrxcdFlEU0Q="
   },
   "polkit-kde-agent-1": {
-    "version": "6.5.2",
-    "url": "mirror://kde/stable/plasma/6.5.2/polkit-kde-agent-1-6.5.2.tar.xz",
-    "hash": "sha256-NRzNYj/uhzwdenD0DgoFv5hOrRR5HNkleyt73S3cBMw="
+    "version": "6.5.3",
+    "url": "mirror://kde/stable/plasma/6.5.3/polkit-kde-agent-1-6.5.3.tar.xz",
+    "hash": "sha256-CytHmBtRqVsWVaOsOYX/BM6rurNxfrQDjo+uao6wdZo="
   },
   "powerdevil": {
-    "version": "6.5.2",
-    "url": "mirror://kde/stable/plasma/6.5.2/powerdevil-6.5.2.tar.xz",
-    "hash": "sha256-fP6wi+s8xErGrlJWE830CFXdETcIOwUNxeZdN2TL9Ms="
+    "version": "6.5.3",
+    "url": "mirror://kde/stable/plasma/6.5.3/powerdevil-6.5.3.tar.xz",
+    "hash": "sha256-KZksuRClYnVIYjvOWjv1Hn+mggxM1lDqJVtNPdCKOGM="
   },
   "print-manager": {
-    "version": "6.5.2",
-    "url": "mirror://kde/stable/plasma/6.5.2/print-manager-6.5.2.tar.xz",
-    "hash": "sha256-Ti90yOpXgYRlJqQOwyE0UvRq+S0vsrL1vYel0OR/Eu0="
+    "version": "6.5.3",
+    "url": "mirror://kde/stable/plasma/6.5.3/print-manager-6.5.3.tar.xz",
+    "hash": "sha256-6+pmZL0fPNejAzufxvh5dkgiHF19c526VSQ9OnpHe+I="
   },
   "qqc2-breeze-style": {
-    "version": "6.5.2",
-    "url": "mirror://kde/stable/plasma/6.5.2/qqc2-breeze-style-6.5.2.tar.xz",
-    "hash": "sha256-1Ug9q2fFeCMMfnjJ+lS7kA2eGTVvkVBY5IKoTZGVbIE="
+    "version": "6.5.3",
+    "url": "mirror://kde/stable/plasma/6.5.3/qqc2-breeze-style-6.5.3.tar.xz",
+    "hash": "sha256-/zG01G47iypgAxpblk6on3wULN0zkr3mC0qA9i8mW9M="
   },
   "sddm-kcm": {
-    "version": "6.5.2",
-    "url": "mirror://kde/stable/plasma/6.5.2/sddm-kcm-6.5.2.tar.xz",
-    "hash": "sha256-w5E/2Z+vRLwdKKDmQxbHvfwBmzjNfrgIABRuDH811yk="
+    "version": "6.5.3",
+    "url": "mirror://kde/stable/plasma/6.5.3/sddm-kcm-6.5.3.tar.xz",
+    "hash": "sha256-f+4ZDdHK6g4ZP3BQMKl4qxhOBlGbTUUxO09+Oxk5QKM="
   },
   "spacebar": {
-    "version": "6.5.2",
-    "url": "mirror://kde/stable/plasma/6.5.2/spacebar-6.5.2.tar.xz",
-    "hash": "sha256-IxRtwvvg2AVzsVilWZOKiObVpEBdOVgrM2V6guMnUso="
+    "version": "6.5.3",
+    "url": "mirror://kde/stable/plasma/6.5.3/spacebar-6.5.3.tar.xz",
+    "hash": "sha256-5ambyJlQ9M4rZEIj0sgDz5O5NSnZzYuP2LUXRErlqWM="
   },
   "spectacle": {
-    "version": "6.5.2",
-    "url": "mirror://kde/stable/plasma/6.5.2/spectacle-6.5.2.tar.xz",
-    "hash": "sha256-RkH7Fk3bPP3vd1l9jbdSGODIt6tjwL38IMoMeiQgmS4="
+    "version": "6.5.3",
+    "url": "mirror://kde/stable/plasma/6.5.3/spectacle-6.5.3.tar.xz",
+    "hash": "sha256-zxUBZuzUtAwvp7O0dhzuIv8IssyNpoz4zW/8Dvx4yLc="
   },
   "systemsettings": {
-    "version": "6.5.2",
-    "url": "mirror://kde/stable/plasma/6.5.2/systemsettings-6.5.2.tar.xz",
-    "hash": "sha256-9vOyGSFg8IyCnAD+TAMV+cBiiNTE2vKHFB4R6D2KS84="
+    "version": "6.5.3",
+    "url": "mirror://kde/stable/plasma/6.5.3/systemsettings-6.5.3.tar.xz",
+    "hash": "sha256-lwLQeN/0+vrWpa+Mq5+GWcZF4d10x7n/firu7nKGf4o="
   },
   "wacomtablet": {
-    "version": "6.5.2",
-    "url": "mirror://kde/stable/plasma/6.5.2/wacomtablet-6.5.2.tar.xz",
-    "hash": "sha256-wA1Zo3rYbWim9fESCwm02Ub6HNjEjFddZnH4VmR5vGM="
+    "version": "6.5.3",
+    "url": "mirror://kde/stable/plasma/6.5.3/wacomtablet-6.5.3.tar.xz",
+    "hash": "sha256-RssHC6n02Lv0yfc1M/qllwFe3msk9tABHDok6L2tOx4="
   },
   "xdg-desktop-portal-kde": {
-    "version": "6.5.2",
-    "url": "mirror://kde/stable/plasma/6.5.2/xdg-desktop-portal-kde-6.5.2.tar.xz",
-    "hash": "sha256-ai6dwu0QV9+DaAI+o2mKzzCS5N7jHf/zC5X6gb16skk="
+    "version": "6.5.3",
+    "url": "mirror://kde/stable/plasma/6.5.3/xdg-desktop-portal-kde-6.5.3.tar.xz",
+    "hash": "sha256-HtvipF/LxiAbm9M8XTX0CQDTxAQb9bIvaEyztth94ZI="
   }
 }
\ No newline at end of file
