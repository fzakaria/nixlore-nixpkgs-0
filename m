From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages: Plasma 6.6.4 -> 6.6.5
Date: Wed, 13 May 2026 07:36:30 +0000
Message-ID: <519678.patch.01ec3d535d6e@nixpkgs.nixlore.dev>
In-Reply-To: <519678@nixpkgs.nixlore.dev>
References: <519678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519678/commits/01ec3d535d6e95213a78cce1b13345af74201b9d
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/generated/sources/plasma.json | 438 ++++++++++++-------------
 1 file changed, 219 insertions(+), 219 deletions(-)

diff --git a/pkgs/kde/generated/sources/plasma.json b/pkgs/kde/generated/sources/plasma.json
index 873f8c824f10..991bcead5d2c 100644
--- a/pkgs/kde/generated/sources/plasma.json
+++ b/pkgs/kde/generated/sources/plasma.json
@@ -1,367 +1,367 @@
 {
   "aurorae": {
-    "version": "6.6.4",
-    "url": "mirror://kde/stable/plasma/6.6.4/aurorae-6.6.4.tar.xz",
-    "hash": "sha256-99vILeBqU90sP/VK5UI1FIXNWyfgcfraW7f8h5EQVPM="
+    "version": "6.6.5",
+    "url": "mirror://kde/stable/plasma/6.6.5/aurorae-6.6.5.tar.xz",
+    "hash": "sha256-58PecQp1+Z34xPgKdB49HpDlxcra5Eo9GAhh0PXJ3Pk="
   },
   "bluedevil": {
-    "version": "6.6.4",
-    "url": "mirror://kde/stable/plasma/6.6.4/bluedevil-6.6.4.tar.xz",
-    "hash": "sha256-10o2fEUgja7Qwvryr+6qfOCmcgnILwU4XMQ+d+jDf78="
+    "version": "6.6.5",
+    "url": "mirror://kde/stable/plasma/6.6.5/bluedevil-6.6.5.tar.xz",
+    "hash": "sha256-Q5ZEeoO12rXEhnaQgkGAw29POSIQdGNyL+1CIC2KRf8="
   },
   "breeze": {
-    "version": "6.6.4",
-    "url": "mirror://kde/stable/plasma/6.6.4/breeze-6.6.4.tar.xz",
-    "hash": "sha256-FeyYxb2uXLdiwWKiquh2BVMeIM+Ap+vqo26NaUAY/9o="
+    "version": "6.6.5",
+    "url": "mirror://kde/stable/plasma/6.6.5/breeze-6.6.5.tar.xz",
+    "hash": "sha256-BsTD5GbNA6jB5BGjiwR1a24UWHmlYFNLL8RGZtQTMPQ="
   },
   "breeze-grub": {
-    "version": "6.6.4",
-    "url": "mirror://kde/stable/plasma/6.6.4/breeze-grub-6.6.4.tar.xz",
-    "hash": "sha256-BKTB0WebO6b5/wnS8o/7IvrvRY84kEuSIu8lK34VElg="
+    "version": "6.6.5",
+    "url": "mirror://kde/stable/plasma/6.6.5/breeze-grub-6.6.5.tar.xz",
+    "hash": "sha256-Ww6HUYdDOwyBDFb732sTpeYPcXdBIqYZNwmc63MPpUY="
   },
   "breeze-gtk": {
-    "version": "6.6.4",
-    "url": "mirror://kde/stable/plasma/6.6.4/breeze-gtk-6.6.4.tar.xz",
-    "hash": "sha256-XuMyoxxehtbdCju3zZpD4XatwlgvLjt9XgwvqbkOl3Q="
+    "version": "6.6.5",
+    "url": "mirror://kde/stable/plasma/6.6.5/breeze-gtk-6.6.5.tar.xz",
+    "hash": "sha256-dsqtTKLjzosCrh6+DAaBAbsH21HaR/iPo6QM3OOTq/Y="
   },
   "breeze-plymouth": {
-    "version": "6.6.4",
-    "url": "mirror://kde/stable/plasma/6.6.4/breeze-plymouth-6.6.4.tar.xz",
-    "hash": "sha256-UqTMsq9dY8bQRsYghIURj421Hq9Rxrh19z8mbTkwLxo="
+    "version": "6.6.5",
+    "url": "mirror://kde/stable/plasma/6.6.5/breeze-plymouth-6.6.5.tar.xz",
+    "hash": "sha256-0QLuiuPG/pNTVTqPxPxfFSwSh+UEws6XXCxyHzwsiBo="
   },
   "discover": {
-    "version": "6.6.4",
-    "url": "mirror://kde/stable/plasma/6.6.4/discover-6.6.4.tar.xz",
-    "hash": "sha256-3Wc6/q0wBU90kqiCouWKrWywxSBW+LUDoCe85eBO9No="
+    "version": "6.6.5",
+    "url": "mirror://kde/stable/plasma/6.6.5/discover-6.6.5.tar.xz",
+    "hash": "sha256-DRRxrfSws7+SrJMiXi5IYEk2d/P7mgLb9EsZOufBU1c="
   },
   "drkonqi": {
-    "version": "6.6.4",
-    "url": "mirror://kde/stable/plasma/6.6.4/drkonqi-6.6.4.tar.xz",
-    "hash": "sha256-bMq+potxeMa2r0uYozLxrnslbTiousOE+j5Zujlyo+U="
+    "version": "6.6.5",
+    "url": "mirror://kde/stable/plasma/6.6.5/drkonqi-6.6.5.tar.xz",
+    "hash": "sha256-srEE1fMCJLyogoAkbKmQrDFNgcsb8NOFdhP/aD25LYI="
   },
   "flatpak-kcm": {
-    "version": "6.6.4",
-    "url": "mirror://kde/stable/plasma/6.6.4/flatpak-kcm-6.6.4.tar.xz",
-    "hash": "sha256-sx07bHsnxZeshSkUHK/gFt9JP+QmBZY3sPcfSICNOUs="
+    "version": "6.6.5",
+    "url": "mirror://kde/stable/plasma/6.6.5/flatpak-kcm-6.6.5.tar.xz",
+    "hash": "sha256-BhN3wGTCrAb3fShQ5xGGfpF2jDyDM9/7jysLohgDsBo="
   },
   "kactivitymanagerd": {
-    "version": "6.6.4",
-    "url": "mirror://kde/stable/plasma/6.6.4/kactivitymanagerd-6.6.4.tar.xz",
-    "hash": "sha256-tAWvDEitR+5PLHD9Kirvnu5SESDBXKw/eJRb0OD7MWY="
+    "version": "6.6.5",
+    "url": "mirror://kde/stable/plasma/6.6.5/kactivitymanagerd-6.6.5.tar.xz",
+    "hash": "sha256-hZu456bvtCEKglEqvsTXtuqaxviDorHbTT3lyhFFIiQ="
   },
   "kde-cli-tools": {
-    "version": "6.6.4",
-    "url": "mirror://kde/stable/plasma/6.6.4/kde-cli-tools-6.6.4.tar.xz",
-    "hash": "sha256-DXzdeHWpcHaPChc3SNbjARV63Kwux7a2Iz95IndJdwQ="
+    "version": "6.6.5",
+    "url": "mirror://kde/stable/plasma/6.6.5/kde-cli-tools-6.6.5.tar.xz",
+    "hash": "sha256-F+ygLPPVDSZshfREv+87fBwHpZss3r9sok5v2BuA0SI="
   },
   "kde-gtk-config": {
-    "version": "6.6.4",
-    "url": "mirror://kde/stable/plasma/6.6.4/kde-gtk-config-6.6.4.tar.xz",
-    "hash": "sha256-qCNHoucZ4AQJ9z8tD8e096xEMt0x/sDhMte/EtBtp98="
+    "version": "6.6.5",
+    "url": "mirror://kde/stable/plasma/6.6.5/kde-gtk-config-6.6.5.tar.xz",
+    "hash": "sha256-KQKgErqF0tIB+HnRfwtPUZEOQ6HLDXYXiLBjsMF9exA="
   },
   "kdecoration": {
-    "version": "6.6.4",
-    "url": "mirror://kde/stable/plasma/6.6.4/kdecoration-6.6.4.tar.xz",
-    "hash": "sha256-INlCSgGPq79imHvBOHQQaK4jhPMSimHyPZBv9PQqVQU="
+    "version": "6.6.5",
+    "url": "mirror://kde/stable/plasma/6.6.5/kdecoration-6.6.5.tar.xz",
+    "hash": "sha256-BujtBLjzzc0wV6ni0jKR70Gjl2+W/Iz5F0eSGIcaqf0="
   },
   "kdeplasma-addons": {
-    "version": "6.6.4",
-    "url": "mirror://kde/stable/plasma/6.6.4/kdeplasma-addons-6.6.4.tar.xz",
-    "hash": "sha256-vZefq1AhAK9eOVAaamj9q6y3R/9/RqnSKgEITKAJPK4="
+    "version": "6.6.5",
+    "url": "mirror://kde/stable/plasma/6.6.5/kdeplasma-addons-6.6.5.tar.xz",
+    "hash": "sha256-SP2ufPqiYEKlkCf76N+DeJsXJFi8KvCiOgFaBLgHGvk="
   },
   "kgamma": {
-    "version": "6.6.4",
-    "url": "mirror://kde/stable/plasma/6.6.4/kgamma-6.6.4.tar.xz",
-    "hash": "sha256-p9PfFOXgFjmeMOBpI8BHiixAo6kV4Gq/BwvZfpOB8aM="
+    "version": "6.6.5",
+    "url": "mirror://kde/stable/plasma/6.6.5/kgamma-6.6.5.tar.xz",
+    "hash": "sha256-+rcERciMmM6QfoltjHHL93cQRIgLXvEW/ulphj5TNgo="
   },
   "kglobalacceld": {
-    "version": "6.6.4",
-    "url": "mirror://kde/stable/plasma/6.6.4/kglobalacceld-6.6.4.tar.xz",
-    "hash": "sha256-wKfrxCDBEgb/wL6hzEtRZU/C0jWwfMs8XwrpcTBJ0Sw="
+    "version": "6.6.5",
+    "url": "mirror://kde/stable/plasma/6.6.5/kglobalacceld-6.6.5.tar.xz",
+    "hash": "sha256-M8lft7PN2rV2bgywY6chr195ayhBEUGDpiRuDvVX7cM="
   },
   "kinfocenter": {
-    "version": "6.6.4",
-    "url": "mirror://kde/stable/plasma/6.6.4/kinfocenter-6.6.4.tar.xz",
-    "hash": "sha256-JH9Y3SXQj6loq4O0LLjcdnEKzsVJad/zExOnVWYiaoI="
+    "version": "6.6.5",
+    "url": "mirror://kde/stable/plasma/6.6.5/kinfocenter-6.6.5.tar.xz",
+    "hash": "sha256-m3d/hw8SCTnjdCFc4s7TiVcdS9609vAJLJCLjC4ML9Y="
   },
   "kmenuedit": {
-    "version": "6.6.4",
-    "url": "mirror://kde/stable/plasma/6.6.4/kmenuedit-6.6.4.tar.xz",
-    "hash": "sha256-sJjBdmI+nYSOgMdpwYV7pzCRh+JwTlPlbF7/hNyJdg8="
+    "version": "6.6.5",
+    "url": "mirror://kde/stable/plasma/6.6.5/kmenuedit-6.6.5.tar.xz",
+    "hash": "sha256-HCTxXhPRatnAZD6ioISUIDKf0Qti/SYrSM2t5ngnSCg="
   },
   "knighttime": {
-    "version": "6.6.4",
-    "url": "mirror://kde/stable/plasma/6.6.4/knighttime-6.6.4.tar.xz",
-    "hash": "sha256-ltQ87a0fHUgZp8dBik647SbMILR6F62oZf+w8lci7ns="
+    "version": "6.6.5",
+    "url": "mirror://kde/stable/plasma/6.6.5/knighttime-6.6.5.tar.xz",
+    "hash": "sha256-XyZpKoZFQLmTNREG9Uaf0Xk5vVXnn5Mcj5c5XZxagJ0="
   },
   "kpipewire": {
-    "version": "6.6.4",
-    "url": "mirror://kde/stable/plasma/6.6.4/kpipewire-6.6.4.tar.xz",
-    "hash": "sha256-G57yiQvgDulspDl3Cj94QvVKyQHGpH7dPWiv+FwaOo8="
+    "version": "6.6.5",
+    "url": "mirror://kde/stable/plasma/6.6.5/kpipewire-6.6.5.tar.xz",
+    "hash": "sha256-eu1/chxboF8ggS6ozeBH3MbjN1ulIbvd2CwlkVq/M00="
   },
   "krdp": {
-    "version": "6.6.4",
-    "url": "mirror://kde/stable/plasma/6.6.4/krdp-6.6.4.tar.xz",
-    "hash": "sha256-wT+7ejlpRyGHcc3ECZDWyN4dnRm+5D9DLaM4DQVCKbQ="
+    "version": "6.6.5",
+    "url": "mirror://kde/stable/plasma/6.6.5/krdp-6.6.5.tar.xz",
+    "hash": "sha256-heNRMfZAwmn422svhY+wQ/b2JmsfZQMBKdEQwK3LgGE="
   },
   "kscreen": {
-    "version": "6.6.4",
-    "url": "mirror://kde/stable/plasma/6.6.4/kscreen-6.6.4.tar.xz",
-    "hash": "sha256-LxI2kawl2n9RZolOut3alhXduvlJ67tsmCkZawYVwlA="
+    "version": "6.6.5",
+    "url": "mirror://kde/stable/plasma/6.6.5/kscreen-6.6.5.tar.xz",
+    "hash": "sha256-dT68AM91NZwue6OquyD/NZbQ+74vC20+1gmNJygqMnY="
   },
   "kscreenlocker": {
-    "version": "6.6.4",
-    "url": "mirror://kde/stable/plasma/6.6.4/kscreenlocker-6.6.4.tar.xz",
-    "hash": "sha256-xUlSSiC2l5aMu3S3pes9Tr2OGiPylnPlWiW1toWwkrA="
+    "version": "6.6.5",
+    "url": "mirror://kde/stable/plasma/6.6.5/kscreenlocker-6.6.5.tar.xz",
+    "hash": "sha256-m6Cu4yNkBR7rIT1I3TwgiuDOcGIZCjD4VXNbpO/jicw="
   },
   "ksshaskpass": {
-    "version": "6.6.4",
-    "url": "mirror://kde/stable/plasma/6.6.4/ksshaskpass-6.6.4.tar.xz",
-    "hash": "sha256-RvNgbBWRmGCR2bKJxJFRLowFghanHyDM3K0y1bAqQ5M="
+    "version": "6.6.5",
+    "url": "mirror://kde/stable/plasma/6.6.5/ksshaskpass-6.6.5.tar.xz",
+    "hash": "sha256-sOiKJUajmiaVeO7e9eooFJpxmnrJdXAZ6f8/klTXWkI="
   },
   "ksystemstats": {
-    "version": "6.6.4",
-    "url": "mirror://kde/stable/plasma/6.6.4/ksystemstats-6.6.4.tar.xz",
-    "hash": "sha256-Mb3ynmugvF15DRoEyw+p+Su3/fndjhRv4G7rsmZKe0Q="
+    "version": "6.6.5",
+    "url": "mirror://kde/stable/plasma/6.6.5/ksystemstats-6.6.5.tar.xz",
+    "hash": "sha256-a14vKmqq6XSJ51gY5/g8JYZXgCJ2CCHGd83rzvpULjY="
   },
   "kwallet-pam": {
-    "version": "6.6.4",
-    "url": "mirror://kde/stable/plasma/6.6.4/kwallet-pam-6.6.4.tar.xz",
-    "hash": "sha256-cx3vlWVvVRFOalCE5MpyLi6UmdQ/thP0ykAZBKR1c+c="
+    "version": "6.6.5",
+    "url": "mirror://kde/stable/plasma/6.6.5/kwallet-pam-6.6.5.tar.xz",
+    "hash": "sha256-VDSlD0IYZ/wRGQOJvevENAS2TK3MfYex8I/5XvGZhT4="
   },
   "kwayland": {
-    "version": "6.6.4",
-    "url": "mirror://kde/stable/plasma/6.6.4/kwayland-6.6.4.tar.xz",
-    "hash": "sha256-dcStZ0Nke0qXN/3a4u3bewhXr77zYua5ZGXM+xfIX4c="
+    "version": "6.6.5",
+    "url": "mirror://kde/stable/plasma/6.6.5/kwayland-6.6.5.tar.xz",
+    "hash": "sha256-r7zVPKil+1AQOEFfFHPD0RVW61btj2U+zgP3fXmcrQE="
   },
   "kwayland-integration": {
-    "version": "6.6.4",
-    "url": "mirror://kde/stable/plasma/6.6.4/kwayland-integration-6.6.4.tar.xz",
-    "hash": "sha256-Yy9admRbtPHNqkDvUHeiO88DzI508HpLVN01xg5mGmU="
+    "version": "6.6.5",
+    "url": "mirror://kde/stable/plasma/6.6.5/kwayland-integration-6.6.5.tar.xz",
+    "hash": "sha256-JyB2THOWP+Br144uyjKeumH7Yl3/bT3PSmjsFndmzm4="
   },
   "kwin": {
-    "version": "6.6.4",
-    "url": "mirror://kde/stable/plasma/6.6.4/kwin-6.6.4.tar.xz",
-    "hash": "sha256-P5Q5dgWAqXfQGNr0s1ti5aFwDe97Icjfv8eJ0hN4160="
+    "version": "6.6.5",
+    "url": "mirror://kde/stable/plasma/6.6.5/kwin-6.6.5.tar.xz",
+    "hash": "sha256-bBh856VQYJC0OO+QAQODb6BTdnTd6LMeW0l+8yFkPLQ="
   },
   "kwin-x11": {
-    "version": "6.6.4",
-    "url": "mirror://kde/stable/plasma/6.6.4/kwin-x11-6.6.4.tar.xz",
-    "hash": "sha256-gRBti4n6KpyTQ05BqtwED/LXr7O0aT9COkWFOAaDbpg="
+    "version": "6.6.5",
+    "url": "mirror://kde/stable/plasma/6.6.5/kwin-x11-6.6.5.tar.xz",
+    "hash": "sha256-1RcnctW53W7w8yMMtfinjfkUjdBwGdjygqCTHK2UayQ="
   },
   "kwrited": {
-    "version": "6.6.4",
-    "url": "mirror://kde/stable/plasma/6.6.4/kwrited-6.6.4.tar.xz",
-    "hash": "sha256-IlQ/VuEk52yWZm4WK3DYjZ39r0AA5zL8o//DSi7TYZY="
+    "version": "6.6.5",
+    "url": "mirror://kde/stable/plasma/6.6.5/kwrited-6.6.5.tar.xz",
+    "hash": "sha256-ud9jS+KqFELYJH1iUKh9ffsczW+bzQHA5iEC1atpNqc="
   },
   "layer-shell-qt": {
-    "version": "6.6.4",
-    "url": "mirror://kde/stable/plasma/6.6.4/layer-shell-qt-6.6.4.tar.xz",
-    "hash": "sha256-cxr3oiK8Gh6H/ZkwYO2PpRW0s4y8KUBjtwDsh0UeAT8="
+    "version": "6.6.5",
+    "url": "mirror://kde/stable/plasma/6.6.5/layer-shell-qt-6.6.5.tar.xz",
+    "hash": "sha256-6MFFVFrEnVMl8W/3ELUh3qtuW5dF/MGKtDElIiSo+YI="
   },
   "libkscreen": {
-    "version": "6.6.4",
-    "url": "mirror://kde/stable/plasma/6.6.4/libkscreen-6.6.4.tar.xz",
-    "hash": "sha256-GPjPZfzHiKcYjXKhfW4PEH4ETgdiPVwBLQY9kB1ntZ0="
+    "version": "6.6.5",
+    "url": "mirror://kde/stable/plasma/6.6.5/libkscreen-6.6.5.tar.xz",
+    "hash": "sha256-8v0R8vZf+cpP87ULmVMBipKbG/MmOzLsFxxCmORmIUk="
   },
   "libksysguard": {
-    "version": "6.6.4",
-    "url": "mirror://kde/stable/plasma/6.6.4/libksysguard-6.6.4.tar.xz",
-    "hash": "sha256-ndClqNPxLWU1H6uMEyNl3WXw+ZdtaDFZjOMOu/opGok="
+    "version": "6.6.5",
+    "url": "mirror://kde/stable/plasma/6.6.5/libksysguard-6.6.5.tar.xz",
+    "hash": "sha256-8IiFSgIQKLew9qc1yJ6apTvRPpA68R7RaknJROM7AN8="
   },
   "libplasma": {
-    "version": "6.6.4",
-    "url": "mirror://kde/stable/plasma/6.6.4/libplasma-6.6.4.tar.xz",
-    "hash": "sha256-zH39kLTKuksrTaHrXWx6qiC3K5dw9RHLxDPq3MW45IM="
+    "version": "6.6.5",
+    "url": "mirror://kde/stable/plasma/6.6.5/libplasma-6.6.5.tar.xz",
+    "hash": "sha256-guArIJj0uskPKM3U+dOk2kVXRA7INHIg2P7ik8H5jYs="
   },
   "milou": {
-    "version": "6.6.4",
-    "url": "mirror://kde/stable/plasma/6.6.4/milou-6.6.4.tar.xz",
-    "hash": "sha256-IzBTgxQZJ3d76U6VQqDPg5z4lJKG/wceCDRqqOFaZ3g="
+    "version": "6.6.5",
+    "url": "mirror://kde/stable/plasma/6.6.5/milou-6.6.5.tar.xz",
+    "hash": "sha256-P2KF5ftqncdjQ1K7Ov+ALcORBA6SzTx/G5YB3Z1cVNA="
   },
   "ocean-sound-theme": {
-    "version": "6.6.4",
-    "url": "mirror://kde/stable/plasma/6.6.4/ocean-sound-theme-6.6.4.tar.xz",
-    "hash": "sha256-P20CYE6r+M4IT6R9/6HtHchnKOlw/ZQboFiqUFNItUE="
+    "version": "6.6.5",
+    "url": "mirror://kde/stable/plasma/6.6.5/ocean-sound-theme-6.6.5.tar.xz",
+    "hash": "sha256-RrdhYOaZjgOzmQxmnW2hZr14XaNWhBGT61SLNYEdxt8="
   },
   "oxygen": {
-    "version": "6.6.4",
-    "url": "mirror://kde/stable/plasma/6.6.4/oxygen-6.6.4.tar.xz",
-    "hash": "sha256-1CUi08NBOFg/Oraj2Ad/vHfLh6QTIF/tNanV/u+QCc0="
+    "version": "6.6.5",
+    "url": "mirror://kde/stable/plasma/6.6.5/oxygen-6.6.5.tar.xz",
+    "hash": "sha256-QDSMe+uRHsYcuWxMu16i5hHhifr05MnSspgTvCj3K0o="
   },
   "oxygen-sounds": {
-    "version": "6.6.4",
-    "url": "mirror://kde/stable/plasma/6.6.4/oxygen-sounds-6.6.4.tar.xz",
-    "hash": "sha256-/9Nt/nw9FieTNnjUW2JsTRWhGUCWv2a1FF376HPuEFE="
+    "version": "6.6.5",
+    "url": "mirror://kde/stable/plasma/6.6.5/oxygen-sounds-6.6.5.tar.xz",
+    "hash": "sha256-TGSFVf58y5vPRvsLRFLahcWCEgFEXrcuxFtdleV5QvY="
   },
   "plasma-activities": {
-    "version": "6.6.4",
-    "url": "mirror://kde/stable/plasma/6.6.4/plasma-activities-6.6.4.tar.xz",
-    "hash": "sha256-oZc4IXl8cDF31R5pj4q/2ClHlqk5YxZECxTcqVi7V+U="
+    "version": "6.6.5",
+    "url": "mirror://kde/stable/plasma/6.6.5/plasma-activities-6.6.5.tar.xz",
+    "hash": "sha256-VNBqIqV2WqHpKDSIXQKrx84b+Na9qVM7s0ctT+9XVWI="
   },
   "plasma-activities-stats": {
-    "version": "6.6.4",
-    "url": "mirror://kde/stable/plasma/6.6.4/plasma-activities-stats-6.6.4.tar.xz",
-    "hash": "sha256-ixpqk6/uaHbVBQ2HSSeRLzLlLGD/PGe83tR39PfJzUU="
+    "version": "6.6.5",
+    "url": "mirror://kde/stable/plasma/6.6.5/plasma-activities-stats-6.6.5.tar.xz",
+    "hash": "sha256-k6929cQXHQic2aT1ArumOmXyo3GqGoPAxs+wAhpe+6Y="
   },
   "plasma-browser-integration": {
-    "version": "6.6.4",
-    "url": "mirror://kde/stable/plasma/6.6.4/plasma-browser-integration-6.6.4.tar.xz",
-    "hash": "sha256-nMx2G2L13tmf5KZ7bininjuH9XlKjQhHe61BuSt9bLg="
+    "version": "6.6.5",
+    "url": "mirror://kde/stable/plasma/6.6.5/plasma-browser-integration-6.6.5.tar.xz",
+    "hash": "sha256-PFS/Fc1wxI8mu2Xm14egE6hvI3XY/v0sCsq2ULN4Rvk="
   },
   "plasma-desktop": {
-    "version": "6.6.4",
-    "url": "mirror://kde/stable/plasma/6.6.4/plasma-desktop-6.6.4.tar.xz",
-    "hash": "sha256-4tuJknTFLolfCdzs1cUCN0zyTelVsxrrjCcPFx74ETg="
+    "version": "6.6.5",
+    "url": "mirror://kde/stable/plasma/6.6.5/plasma-desktop-6.6.5.tar.xz",
+    "hash": "sha256-HXWN/8xC4dP7v+oFAACdPceVzxMTuTtXTag2JBdwhfM="
   },
   "plasma-dialer": {
-    "version": "6.6.4",
-    "url": "mirror://kde/stable/plasma/6.6.4/plasma-dialer-6.6.4.tar.xz",
-    "hash": "sha256-uhGYJKOPml5N0VLSeYPH8L77H2I3m7ziRDFgXWricPM="
+    "version": "6.6.5",
+    "url": "mirror://kde/stable/plasma/6.6.5/plasma-dialer-6.6.5.tar.xz",
+    "hash": "sha256-LfdMa2g78IA06CyvYLquTV26VB9U2Lp/44r8eomprK0="
   },
   "plasma-disks": {
-    "version": "6.6.4",
-    "url": "mirror://kde/stable/plasma/6.6.4/plasma-disks-6.6.4.tar.xz",
-    "hash": "sha256-6IHODKd8MylrQBh4C9YEUaZ39qG0haW7QYSRPgTTzXY="
+    "version": "6.6.5",
+    "url": "mirror://kde/stable/plasma/6.6.5/plasma-disks-6.6.5.tar.xz",
+    "hash": "sha256-ZgYJofSJwZfTVBmurLwI7HJMXhNTinNus9gawzG59jk="
   },
   "plasma-firewall": {
-    "version": "6.6.4",
-    "url": "mirror://kde/stable/plasma/6.6.4/plasma-firewall-6.6.4.tar.xz",
-    "hash": "sha256-XZlovgGK8R2jKgaLvkeKb0KOm+oW2u5kgETeEdmt3qw="
+    "version": "6.6.5",
+    "url": "mirror://kde/stable/plasma/6.6.5/plasma-firewall-6.6.5.tar.xz",
+    "hash": "sha256-1KytApwk6qqY8wfl/zmQOqanLzc8gPOjwX7e36RQ+Ow="
   },
   "plasma-integration": {
-    "version": "6.6.4",
-    "url": "mirror://kde/stable/plasma/6.6.4/plasma-integration-6.6.4.tar.xz",
-    "hash": "sha256-oxtmbSqjp6TyOcFB4WymZhf7lDiBB8yu6Oj/HwIFoWw="
+    "version": "6.6.5",
+    "url": "mirror://kde/stable/plasma/6.6.5/plasma-integration-6.6.5.tar.xz",
+    "hash": "sha256-woSC3I0zh7mncP3Jmd0TSAsUcUVoOVyNhr1WiwGBkgo="
   },
   "plasma-keyboard": {
-    "version": "6.6.4",
-    "url": "mirror://kde/stable/plasma/6.6.4/plasma-keyboard-6.6.4.tar.xz",
-    "hash": "sha256-DA7DG/YsAShVy2nRN0ubXRucwmOKGzAGA240qCkwLm0="
+    "version": "6.6.5",
+    "url": "mirror://kde/stable/plasma/6.6.5/plasma-keyboard-6.6.5.tar.xz",
+    "hash": "sha256-O7i+EJzESa9U0D8ozBwank1BUMsBua+RalUW7WR0BnE="
   },
   "plasma-login-manager": {
-    "version": "6.6.4",
-    "url": "mirror://kde/stable/plasma/6.6.4/plasma-login-manager-6.6.4.tar.xz",
-    "hash": "sha256-O0o4OEWQERFal6RWO+IJBwcMrOkbqWedx/pD3O1EzR4="
+    "version": "6.6.5",
+    "url": "mirror://kde/stable/plasma/6.6.5/plasma-login-manager-6.6.5.tar.xz",
+    "hash": "sha256-F1jwAAMTMmXUljravgaPVXAotTWPQx/ESPWL7txND38="
   },
   "plasma-mobile": {
-    "version": "6.6.4",
-    "url": "mirror://kde/stable/plasma/6.6.4/plasma-mobile-6.6.4.tar.xz",
-    "hash": "sha256-FlrWDooWHqeu401ePfxrahFvGgAwet07o3xcEunxKpY="
+    "version": "6.6.5",
+    "url": "mirror://kde/stable/plasma/6.6.5/plasma-mobile-6.6.5.tar.xz",
+    "hash": "sha256-FkOApuHXXcb7ByCQyqPE5fuAu7PxiNMFvOdnyQueRgA="
   },
   "plasma-nano": {
-    "version": "6.6.4",
-    "url": "mirror://kde/stable/plasma/6.6.4/plasma-nano-6.6.4.tar.xz",
-    "hash": "sha256-SI/UspjtHfR46T8NcBMmPvjYb6/3wt14PqIbsKycTTo="
+    "version": "6.6.5",
+    "url": "mirror://kde/stable/plasma/6.6.5/plasma-nano-6.6.5.tar.xz",
+    "hash": "sha256-5RQ97bvNDXW73ktEJ4DMfzeSRw7ngvxFX8sVGQpXllg="
   },
   "plasma-nm": {
-    "version": "6.6.4",
-    "url": "mirror://kde/stable/plasma/6.6.4/plasma-nm-6.6.4.tar.xz",
-    "hash": "sha256-OSvc9E1cst82NSWCImw/AYyXVGH1eDnzX3ceFY9bPk8="
+    "version": "6.6.5",
+    "url": "mirror://kde/stable/plasma/6.6.5/plasma-nm-6.6.5.tar.xz",
+    "hash": "sha256-yS0J0peNu+a1yJe+rIIs0FPBdHPx1hUG4VK/y0a3C5s="
   },
   "plasma-pa": {
-    "version": "6.6.4",
-    "url": "mirror://kde/stable/plasma/6.6.4/plasma-pa-6.6.4.tar.xz",
-    "hash": "sha256-5wYrhucoAzsRJccR7FuyhdICjGQvl3U0diShYH9pR5M="
+    "version": "6.6.5",
+    "url": "mirror://kde/stable/plasma/6.6.5/plasma-pa-6.6.5.tar.xz",
+    "hash": "sha256-tjwBmB6g0yn9CAE+/ySyR7YJIqvhSXvgEjRmDBXLOCY="
   },
   "plasma-sdk": {
-    "version": "6.6.4",
-    "url": "mirror://kde/stable/plasma/6.6.4/plasma-sdk-6.6.4.tar.xz",
-    "hash": "sha256-uaRpu8oCUGVsMudUmJqF63H06G42G834Ma8sw7kmYyY="
+    "version": "6.6.5",
+    "url": "mirror://kde/stable/plasma/6.6.5/plasma-sdk-6.6.5.tar.xz",
+    "hash": "sha256-7VQKi9oaYziB/KQfff6WrhfJplS3E3SnnobPVH78yVk="
   },
   "plasma-setup": {
-    "version": "6.6.4",
-    "url": "mirror://kde/stable/plasma/6.6.4/plasma-setup-6.6.4.tar.xz",
-    "hash": "sha256-ZKPs84VKH+tHO55JDXxWwVUUiznQlaLg7P6qXAaGzjY="
+    "version": "6.6.5",
+    "url": "mirror://kde/stable/plasma/6.6.5/plasma-setup-6.6.5.tar.xz",
+    "hash": "sha256-z756OF13wLUHaJXJ/N3BPHFYBebvEWxzkRNlQGTXxe8="
   },
   "plasma-systemmonitor": {
-    "version": "6.6.4",
-    "url": "mirror://kde/stable/plasma/6.6.4/plasma-systemmonitor-6.6.4.tar.xz",
-    "hash": "sha256-W+DCFKTUjIVggWnAYDxNVodVPJi8G0XHNTvpP2bNixI="
+    "version": "6.6.5",
+    "url": "mirror://kde/stable/plasma/6.6.5/plasma-systemmonitor-6.6.5.tar.xz",
+    "hash": "sha256-tuv3web3pCyRoLURlx/WcEHU2bYX7cOk/AsIr0oOx48="
   },
   "plasma-thunderbolt": {
-    "version": "6.6.4",
-    "url": "mirror://kde/stable/plasma/6.6.4/plasma-thunderbolt-6.6.4.tar.xz",
-    "hash": "sha256-DQSVgg1dyX+cpiL7RLehwatVXt03zV5uiq9EpZ/oyPU="
+    "version": "6.6.5",
+    "url": "mirror://kde/stable/plasma/6.6.5/plasma-thunderbolt-6.6.5.tar.xz",
+    "hash": "sha256-VuOigzCWJ5w6nsHbtLU6X6S8NrNWnj9+wZHwAvQL9x8="
   },
   "plasma-vault": {
-    "version": "6.6.4",
-    "url": "mirror://kde/stable/plasma/6.6.4/plasma-vault-6.6.4.tar.xz",
-    "hash": "sha256-Z7z52pAhNpr5VbSyXQvPl4kVfGmv/BZAWqhLU5vmmIY="
+    "version": "6.6.5",
+    "url": "mirror://kde/stable/plasma/6.6.5/plasma-vault-6.6.5.tar.xz",
+    "hash": "sha256-aKTjzRYNsVZGiCxaQK7Dqj63CXAaO0J00Ctjk/6rsmg="
   },
   "plasma-welcome": {
-    "version": "6.6.4",
-    "url": "mirror://kde/stable/plasma/6.6.4/plasma-welcome-6.6.4.tar.xz",
-    "hash": "sha256-8FxTuuMX5IL7sUG7YaithosIqT9iVZnCKJzfsLecH7o="
+    "version": "6.6.5",
+    "url": "mirror://kde/stable/plasma/6.6.5/plasma-welcome-6.6.5.tar.xz",
+    "hash": "sha256-vJQn1znNyLp/Sf5i0CpxY1Gnct8bK2lsbB8IaVxBJqI="
   },
   "plasma-workspace": {
-    "version": "6.6.4",
-    "url": "mirror://kde/stable/plasma/6.6.4/plasma-workspace-6.6.4.tar.xz",
-    "hash": "sha256-xopw8zs/Y47MzNUfhCSRzEWrxvFD9crkoUsYC5SoPqI="
+    "version": "6.6.5",
+    "url": "mirror://kde/stable/plasma/6.6.5/plasma-workspace-6.6.5.tar.xz",
+    "hash": "sha256-ZNdTyty5zeasCe7t9rAuxczfvQFyLF6fJTP9CZOw2FQ="
   },
   "plasma-workspace-wallpapers": {
-    "version": "6.6.4",
-    "url": "mirror://kde/stable/plasma/6.6.4/plasma-workspace-wallpapers-6.6.4.tar.xz",
-    "hash": "sha256-USzxyalEDaX5tJFeUVp9TrUwuznaGzIYSNjVz7NE0a0="
+    "version": "6.6.5",
+    "url": "mirror://kde/stable/plasma/6.6.5/plasma-workspace-wallpapers-6.6.5.tar.xz",
+    "hash": "sha256-SgIdvadh2nqvcZLo0DiqHyMFpXalfyOE9UvI7ZBzFBg="
   },
   "plasma5support": {
-    "version": "6.6.4",
-    "url": "mirror://kde/stable/plasma/6.6.4/plasma5support-6.6.4.tar.xz",
-    "hash": "sha256-MLTB8XuO8p5P9Rl0hpDMJUW7th1xs7yRsd3u6YH5T9g="
+    "version": "6.6.5",
+    "url": "mirror://kde/stable/plasma/6.6.5/plasma5support-6.6.5.tar.xz",
+    "hash": "sha256-X0Vofi0oHN/AZmoK13et/Lu7JTQoTKZFDTqn1wC592M="
   },
   "plymouth-kcm": {
-    "version": "6.6.4",
-    "url": "mirror://kde/stable/plasma/6.6.4/plymouth-kcm-6.6.4.tar.xz",
-    "hash": "sha256-6fzpEelurBTTebM26Jw+GFOms1Da3oZdFMFLdpcE/70="
+    "version": "6.6.5",
+    "url": "mirror://kde/stable/plasma/6.6.5/plymouth-kcm-6.6.5.tar.xz",
+    "hash": "sha256-eUbJGS4+/JCLtHH+ZCSHgNyBQk2Fs3N60q9o+l5Br6o="
   },
   "polkit-kde-agent-1": {
-    "version": "6.6.4",
-    "url": "mirror://kde/stable/plasma/6.6.4/polkit-kde-agent-1-6.6.4.tar.xz",
-    "hash": "sha256-WjlE4ZZYy/+dj8SxUlLKGUfGrK2cQXItS8BfnOjW8iY="
+    "version": "6.6.5",
+    "url": "mirror://kde/stable/plasma/6.6.5/polkit-kde-agent-1-6.6.5.tar.xz",
+    "hash": "sha256-kZkLnNE/IFqZY/iP5gWUK56LbunpEDQxIWv1EZRM4Sc="
   },
   "powerdevil": {
-    "version": "6.6.4",
-    "url": "mirror://kde/stable/plasma/6.6.4/powerdevil-6.6.4.tar.xz",
-    "hash": "sha256-hSNOHIQC6RnzPIWSr3HqPIvhxM2TwiwJtLizhGfdvwU="
+    "version": "6.6.5",
+    "url": "mirror://kde/stable/plasma/6.6.5/powerdevil-6.6.5.tar.xz",
+    "hash": "sha256-sSX2TnPMjc+ePn4/FU9P67RAZCZZfK1uu+jEgzLjXns="
   },
   "print-manager": {
-    "version": "6.6.4",
-    "url": "mirror://kde/stable/plasma/6.6.4/print-manager-6.6.4.tar.xz",
-    "hash": "sha256-7ESCLdKy7PXybDb5pG1cuz7gHQt1ygoq2V+YpT2Tzm4="
+    "version": "6.6.5",
+    "url": "mirror://kde/stable/plasma/6.6.5/print-manager-6.6.5.tar.xz",
+    "hash": "sha256-ZeHm9VlBGZXGhRb0XF57f8JCv6K2hxHmIEsxmYGjrm0="
   },
   "qqc2-breeze-style": {
-    "version": "6.6.4",
-    "url": "mirror://kde/stable/plasma/6.6.4/qqc2-breeze-style-6.6.4.tar.xz",
-    "hash": "sha256-JOVKG3L19tL1pfQcTjMcj4Mk8S/d9rIA0uBOo3jkYTI="
+    "version": "6.6.5",
+    "url": "mirror://kde/stable/plasma/6.6.5/qqc2-breeze-style-6.6.5.tar.xz",
+    "hash": "sha256-jSeflmkDIZchlB6p9BaBYw3BT6RXadnGcsV0k/bJlgM="
   },
   "sddm-kcm": {
-    "version": "6.6.4",
-    "url": "mirror://kde/stable/plasma/6.6.4/sddm-kcm-6.6.4.tar.xz",
-    "hash": "sha256-s4xgGGxKgQiT31VOlKy7Why8bE+LpXqs1CGQ3He1d8k="
+    "version": "6.6.5",
+    "url": "mirror://kde/stable/plasma/6.6.5/sddm-kcm-6.6.5.tar.xz",
+    "hash": "sha256-RJgRgj8faK3ZZC6uISfiqh8HYc+M48N9t8J+YW6L/9g="
   },
   "spacebar": {
-    "version": "6.6.4",
-    "url": "mirror://kde/stable/plasma/6.6.4/spacebar-6.6.4.tar.xz",
-    "hash": "sha256-aJQ2gdvQ2mmh+Lf83ISnX2R1QGrqlMQe0aoJI4xMEQo="
+    "version": "6.6.5",
+    "url": "mirror://kde/stable/plasma/6.6.5/spacebar-6.6.5.tar.xz",
+    "hash": "sha256-wULqeA4Qp0QjK2dKAlFvJ4KJ2SBON3VxJgmNKBio4fQ="
   },
   "spectacle": {
-    "version": "6.6.4",
-    "url": "mirror://kde/stable/plasma/6.6.4/spectacle-6.6.4.tar.xz",
-    "hash": "sha256-Hm1m86RzHGNfar0UTxuwAicbEmJsyzjobwTnnH4a0uY="
+    "version": "6.6.5",
+    "url": "mirror://kde/stable/plasma/6.6.5/spectacle-6.6.5.tar.xz",
+    "hash": "sha256-o333cxpryJvCOsCK0fmVzp8e+zMPPrrZv5Jtym67X8c="
   },
   "systemsettings": {
-    "version": "6.6.4",
-    "url": "mirror://kde/stable/plasma/6.6.4/systemsettings-6.6.4.tar.xz",
-    "hash": "sha256-GNKqtC8/POF8XmNiOMLXoZCBUvIgP1IdbYRBU30+3wQ="
+    "version": "6.6.5",
+    "url": "mirror://kde/stable/plasma/6.6.5/systemsettings-6.6.5.tar.xz",
+    "hash": "sha256-YTNO/2RWetIJ4nn2DG0asTtnD5owD96UgP6TWWIyqYY="
   },
   "wacomtablet": {
-    "version": "6.6.4",
-    "url": "mirror://kde/stable/plasma/6.6.4/wacomtablet-6.6.4.tar.xz",
-    "hash": "sha256-APd+JAwiWUcG4b6ygqsPVEf0IteoMO+mQLeThoAkPJo="
+    "version": "6.6.5",
+    "url": "mirror://kde/stable/plasma/6.6.5/wacomtablet-6.6.5.tar.xz",
+    "hash": "sha256-RLZfANmwMjbTm64P5BPZ9TE32cuWrpabRxDg+xFKDx4="
   },
   "xdg-desktop-portal-kde": {
-    "version": "6.6.4",
-    "url": "mirror://kde/stable/plasma/6.6.4/xdg-desktop-portal-kde-6.6.4.tar.xz",
-    "hash": "sha256-2ZvcI2q/yuSXcn1eSOe7zGJkFwDvsN8oSv7yIe+HhRg="
+    "version": "6.6.5",
+    "url": "mirror://kde/stable/plasma/6.6.5/xdg-desktop-portal-kde-6.6.5.tar.xz",
+    "hash": "sha256-IdaZWFKUBk/OfHTe5oXCCT73PdCVeXkT5o7xR4CFayc="
   }
 }
\ No newline at end of file
