From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages: Plasma 6.8.1 -> 6.8.2
Date: Tue, 27 Oct 2026 13:00:19 +0000
Message-ID: <579649.patch.a6d77cc7f855@nixpkgs.nixlore.dev>
In-Reply-To: <579649@nixpkgs.nixlore.dev>
References: <579649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579649/commits/a6d77cc7f85582fb967b0f169c8bb154d29714a5
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/generated/sources/plasma.json | 438 ++++++++++++-------------
 1 file changed, 219 insertions(+), 219 deletions(-)

diff --git a/pkgs/kde/generated/sources/plasma.json b/pkgs/kde/generated/sources/plasma.json
index 8249be21aa1d..f981f2da589d 100644
--- a/pkgs/kde/generated/sources/plasma.json
+++ b/pkgs/kde/generated/sources/plasma.json
@@ -1,367 +1,367 @@
 {
   "aurorae": {
-    "version": "6.8.1",
-    "url": "mirror://kde/stable/plasma/6.8.1/aurorae-6.8.1.tar.xz",
-    "hash": "sha256-P/1jge9fLrtAAZcLoK56Nllt2uc4P6PMGZ+UMOcu8oE="
+    "version": "6.8.2",
+    "url": "mirror://kde/stable/plasma/6.8.2/aurorae-6.8.2.tar.xz",
+    "hash": "sha256-0XIk38KW8fzLUYDm/NKvJbdjIBXNZc2otEu/MPxYyqw="
   },
   "bluedevil": {
-    "version": "6.8.1",
-    "url": "mirror://kde/stable/plasma/6.8.1/bluedevil-6.8.1.tar.xz",
-    "hash": "sha256-bB8kI5Px2y5H/xKoWyBws+iikrVNMHG23yDajzmr0Gg="
+    "version": "6.8.2",
+    "url": "mirror://kde/stable/plasma/6.8.2/bluedevil-6.8.2.tar.xz",
+    "hash": "sha256-EZZH7pZhneqe8QM5mEJGNn9Eg1lBzOtyVIOWThE/dbo="
   },
   "breeze": {
-    "version": "6.8.1",
-    "url": "mirror://kde/stable/plasma/6.8.1/breeze-6.8.1.tar.xz",
-    "hash": "sha256-tApjyyl/qm0PsuXxJ11m8Q+GivkyfvT+xpN++X9MGSQ="
+    "version": "6.8.2",
+    "url": "mirror://kde/stable/plasma/6.8.2/breeze-6.8.2.tar.xz",
+    "hash": "sha256-1kk8WrvLJ7axvELi5WHWQhgTPs0u1Wv8QrHiXZfiFrw="
   },
   "breeze-grub": {
-    "version": "6.8.1",
-    "url": "mirror://kde/stable/plasma/6.8.1/breeze-grub-6.8.1.tar.xz",
-    "hash": "sha256-9Nd4poxQl2z9nhiL7Gq9BFSXeLvzAtKZkcjpZnhkhNo="
+    "version": "6.8.2",
+    "url": "mirror://kde/stable/plasma/6.8.2/breeze-grub-6.8.2.tar.xz",
+    "hash": "sha256-zpjSSK6mNNL5wuXLKgAht7DAQfZfYh/g9bgPRM3ThzI="
   },
   "breeze-gtk": {
-    "version": "6.8.1",
-    "url": "mirror://kde/stable/plasma/6.8.1/breeze-gtk-6.8.1.tar.xz",
-    "hash": "sha256-VSzQ7MNX6kfRkO1pEJO/MpYnlf66mkyOmT+vDdHIBVc="
+    "version": "6.8.2",
+    "url": "mirror://kde/stable/plasma/6.8.2/breeze-gtk-6.8.2.tar.xz",
+    "hash": "sha256-ZiM3uWvj+2f17PkDu9aFuJS2uJlGSCLgkxH2UqmLxN0="
   },
   "breeze-plymouth": {
-    "version": "6.8.1",
-    "url": "mirror://kde/stable/plasma/6.8.1/breeze-plymouth-6.8.1.tar.xz",
-    "hash": "sha256-PEHlimBJrlVH6DhiDMonnr4Kcnc+7npIJ+JlDY9R3+U="
+    "version": "6.8.2",
+    "url": "mirror://kde/stable/plasma/6.8.2/breeze-plymouth-6.8.2.tar.xz",
+    "hash": "sha256-tcGAvOwSL01Vx5bc5y3mlqsyu5JVARenRyigsbrk1XU="
   },
   "discover": {
-    "version": "6.8.1",
-    "url": "mirror://kde/stable/plasma/6.8.1/discover-6.8.1.tar.xz",
-    "hash": "sha256-jiySAE3uaWoI2q+yY2LIRGj6LlqB/N86YsiKwqonqKc="
+    "version": "6.8.2",
+    "url": "mirror://kde/stable/plasma/6.8.2/discover-6.8.2.tar.xz",
+    "hash": "sha256-K8coAVWtsANJijsxgXvogVZzzGZbQkuYuCUMyX3/W8Y="
   },
   "drkonqi": {
-    "version": "6.8.1",
-    "url": "mirror://kde/stable/plasma/6.8.1/drkonqi-6.8.1.tar.xz",
-    "hash": "sha256-1/Sp0RbV9kkDUqmcebXVcAMIQvS4fjmu6zDmljSQVOM="
+    "version": "6.8.2",
+    "url": "mirror://kde/stable/plasma/6.8.2/drkonqi-6.8.2.tar.xz",
+    "hash": "sha256-DPl11AeLD3icNKgebfRVTwUFOb2KfJMb+CPY0l2974Y="
   },
   "flatpak-kcm": {
-    "version": "6.8.1",
-    "url": "mirror://kde/stable/plasma/6.8.1/flatpak-kcm-6.8.1.tar.xz",
-    "hash": "sha256-CF9UW0dXG00L1vbxW3hACqzpLU6HEYZGgQt0zAQwLRM="
+    "version": "6.8.2",
+    "url": "mirror://kde/stable/plasma/6.8.2/flatpak-kcm-6.8.2.tar.xz",
+    "hash": "sha256-zbokTxKvcyRBYsKm+VECy3DPOOGLX+7XbtnXtlmslHI="
   },
   "kactivitymanagerd": {
-    "version": "6.8.1",
-    "url": "mirror://kde/stable/plasma/6.8.1/kactivitymanagerd-6.8.1.tar.xz",
-    "hash": "sha256-SccHQ7KTduppgYBI0syPiujLLeqq3b0AP783xydeCtI="
+    "version": "6.8.2",
+    "url": "mirror://kde/stable/plasma/6.8.2/kactivitymanagerd-6.8.2.tar.xz",
+    "hash": "sha256-KUElPA7QrV/2KG53Lei+syC17tL8Jjg9x8Va2olGymI="
   },
   "kde-cli-tools": {
-    "version": "6.8.1",
-    "url": "mirror://kde/stable/plasma/6.8.1/kde-cli-tools-6.8.1.tar.xz",
-    "hash": "sha256-5IB5SFXEy/xik1Lc+E4VVhAEzHOsW5YkZyVpUgn36Cg="
+    "version": "6.8.2",
+    "url": "mirror://kde/stable/plasma/6.8.2/kde-cli-tools-6.8.2.tar.xz",
+    "hash": "sha256-SwSoCGowSaJO+et4Rds802IEzGVvlYlN6pNZ6ZvTHR0="
   },
   "kde-gtk-config": {
-    "version": "6.8.1",
-    "url": "mirror://kde/stable/plasma/6.8.1/kde-gtk-config-6.8.1.tar.xz",
-    "hash": "sha256-ByxeheJs6lexNoPnJBM7aIb0lH/OKfZd7Ez1a71Z9Nc="
+    "version": "6.8.2",
+    "url": "mirror://kde/stable/plasma/6.8.2/kde-gtk-config-6.8.2.tar.xz",
+    "hash": "sha256-iDp8XySRwYDQziYxIX0gykUP5q0Vh6LPonGlGhAM1jg="
   },
   "kdecoration": {
-    "version": "6.8.1",
-    "url": "mirror://kde/stable/plasma/6.8.1/kdecoration-6.8.1.tar.xz",
-    "hash": "sha256-LsIIX0pGxtsZ/x860bq3uVRTeK86G+mmghaBAaHwTiU="
+    "version": "6.8.2",
+    "url": "mirror://kde/stable/plasma/6.8.2/kdecoration-6.8.2.tar.xz",
+    "hash": "sha256-n4i+0kQIJER4f9qcCLTHM3lto9dYYaveDCX+abUhazU="
   },
   "kdeplasma-addons": {
-    "version": "6.8.1",
-    "url": "mirror://kde/stable/plasma/6.8.1/kdeplasma-addons-6.8.1.tar.xz",
-    "hash": "sha256-uFD5o9Bx5OSgKBT/cx2WgYWAEIraNvBcBTMYW9DPb/U="
+    "version": "6.8.2",
+    "url": "mirror://kde/stable/plasma/6.8.2/kdeplasma-addons-6.8.2.tar.xz",
+    "hash": "sha256-iUWLsYwtBV9YJGfZIMQTcSqltjlASjbTdkNHWyK782Q="
   },
   "kglobalacceld": {
-    "version": "6.8.1",
-    "url": "mirror://kde/stable/plasma/6.8.1/kglobalacceld-6.8.1.tar.xz",
-    "hash": "sha256-M8oGrvsX7mYygv5gptLXIR1YMlFdHwpDh6d4WL2t8hk="
+    "version": "6.8.2",
+    "url": "mirror://kde/stable/plasma/6.8.2/kglobalacceld-6.8.2.tar.xz",
+    "hash": "sha256-ru3YVGsl45B0l+67BB8a08pQRNmJO1zGVBAKAxLsw/Y="
   },
   "kinfocenter": {
-    "version": "6.8.1",
-    "url": "mirror://kde/stable/plasma/6.8.1/kinfocenter-6.8.1.tar.xz",
-    "hash": "sha256-wcX6jdmgPyr3dJNQdq8jAYSfMVrIQwkBbUec9qZU8Ds="
+    "version": "6.8.2",
+    "url": "mirror://kde/stable/plasma/6.8.2/kinfocenter-6.8.2.tar.xz",
+    "hash": "sha256-J4L/ZjiBJFKaXcTs/yi0xp8t7Ex2WKNcIFkyzWTgZxY="
   },
   "kmenuedit": {
-    "version": "6.8.1",
-    "url": "mirror://kde/stable/plasma/6.8.1/kmenuedit-6.8.1.tar.xz",
-    "hash": "sha256-0XuxakbcZuapmOdKzTi028PRMXs9/cShyqFITzUg9Vw="
+    "version": "6.8.2",
+    "url": "mirror://kde/stable/plasma/6.8.2/kmenuedit-6.8.2.tar.xz",
+    "hash": "sha256-Vu6Npl6h7jhJMMUY/KKaUWvOzKhOIkrT1gbUK7N945g="
   },
   "knighttime": {
-    "version": "6.8.1",
-    "url": "mirror://kde/stable/plasma/6.8.1/knighttime-6.8.1.tar.xz",
-    "hash": "sha256-1sXU2sTHyb94Edrnm3tq2Za3vsm2iMS/zwHx/+XGBHo="
+    "version": "6.8.2",
+    "url": "mirror://kde/stable/plasma/6.8.2/knighttime-6.8.2.tar.xz",
+    "hash": "sha256-JKe7oft5iga03sUkm3LU3/lNAd9uK936ZmXBIqGreyg="
   },
   "kpipewire": {
-    "version": "6.8.1",
-    "url": "mirror://kde/stable/plasma/6.8.1/kpipewire-6.8.1.tar.xz",
-    "hash": "sha256-5RUzlJH5VRp9i94RndVDRbZIRF2XQNJPNxq+X31Bl90="
+    "version": "6.8.2",
+    "url": "mirror://kde/stable/plasma/6.8.2/kpipewire-6.8.2.tar.xz",
+    "hash": "sha256-gNW7OpUBj2f3R2VwrIqtkYchiM8uZTbPgek0e0rf7+w="
   },
   "krdp": {
-    "version": "6.8.1",
-    "url": "mirror://kde/stable/plasma/6.8.1/krdp-6.8.1.tar.xz",
-    "hash": "sha256-MsM1HKOWqhWAGWGk22KitFLzW6uKkfsMhizpnU0dSiM="
+    "version": "6.8.2",
+    "url": "mirror://kde/stable/plasma/6.8.2/krdp-6.8.2.tar.xz",
+    "hash": "sha256-1OZRrKefg9bacd4bNuh9OLEj+o/PBmwilKVaQ7NnXeQ="
   },
   "kscreen": {
-    "version": "6.8.1",
-    "url": "mirror://kde/stable/plasma/6.8.1/kscreen-6.8.1.tar.xz",
-    "hash": "sha256-NAK3kWhTuxlM/q/yiGISbfBjDbVlEUPht8d/OGHTECw="
+    "version": "6.8.2",
+    "url": "mirror://kde/stable/plasma/6.8.2/kscreen-6.8.2.tar.xz",
+    "hash": "sha256-F4QfKcUEYPSJI7U32sAeONZLwvPzSRXyV7SUG/8AfiY="
   },
   "kscreenlocker": {
-    "version": "6.8.1",
-    "url": "mirror://kde/stable/plasma/6.8.1/kscreenlocker-6.8.1.tar.xz",
-    "hash": "sha256-ZmI3AJGlx4QntiB8q35Hdi08rnW3ZGrWjQbzBcEwCkU="
+    "version": "6.8.2",
+    "url": "mirror://kde/stable/plasma/6.8.2/kscreenlocker-6.8.2.tar.xz",
+    "hash": "sha256-JFOO29tyhAu/r15OT85A8lAppG3Q41J3MXvpUhH3+Wg="
   },
   "ksshaskpass": {
-    "version": "6.8.1",
-    "url": "mirror://kde/stable/plasma/6.8.1/ksshaskpass-6.8.1.tar.xz",
-    "hash": "sha256-q7w60QzRzevv0gva2HIkt9wwXAm4hjtukMbIOL88MSI="
+    "version": "6.8.2",
+    "url": "mirror://kde/stable/plasma/6.8.2/ksshaskpass-6.8.2.tar.xz",
+    "hash": "sha256-fsW7fbLaAACXU2/+QIECiWcomvT8Vk9Az/VBAJZuVEU="
   },
   "ksystemstats": {
-    "version": "6.8.1",
-    "url": "mirror://kde/stable/plasma/6.8.1/ksystemstats-6.8.1.tar.xz",
-    "hash": "sha256-1QnnlyPAUM/cxw1015e1AZuNYykEXIMv/HQJQH/wTgM="
+    "version": "6.8.2",
+    "url": "mirror://kde/stable/plasma/6.8.2/ksystemstats-6.8.2.tar.xz",
+    "hash": "sha256-KnH6ErPditSmwx/q4lOx0e1/sN3UTI0noytjWD+LSIk="
   },
   "kup": {
-    "version": "6.8.1",
-    "url": "mirror://kde/stable/plasma/6.8.1/kup-6.8.1.tar.xz",
-    "hash": "sha256-hnSDNhcgs4n6nUIZ53/VFIYVfh/UEFh6hqtYsYBgenc="
+    "version": "6.8.2",
+    "url": "mirror://kde/stable/plasma/6.8.2/kup-6.8.2.tar.xz",
+    "hash": "sha256-QT1e3r1VkNR6J08m2KXpK7F4CCY+JeeP1v4LKMoJI/I="
   },
   "kwallet-pam": {
-    "version": "6.8.1",
-    "url": "mirror://kde/stable/plasma/6.8.1/kwallet-pam-6.8.1.tar.xz",
-    "hash": "sha256-ifgjPJ0tl5PBRsrCtex944q14zdrkI+cDdcMvnCsIhc="
+    "version": "6.8.2",
+    "url": "mirror://kde/stable/plasma/6.8.2/kwallet-pam-6.8.2.tar.xz",
+    "hash": "sha256-hYAl4iK6HM5mWR06DPTUHWCRfntVQYhAQicSkQqFMCI="
   },
   "kwayland": {
-    "version": "6.8.1",
-    "url": "mirror://kde/stable/plasma/6.8.1/kwayland-6.8.1.tar.xz",
-    "hash": "sha256-ymX95EpIHqPhRV6xTF9N1mUmepJWcxlJiKs5/PSumPk="
+    "version": "6.8.2",
+    "url": "mirror://kde/stable/plasma/6.8.2/kwayland-6.8.2.tar.xz",
+    "hash": "sha256-mO5s6eA7mHKoUDrrxgMIsf656THlPe5glIkEBypN+NM="
   },
   "kwayland-integration": {
-    "version": "6.8.1",
-    "url": "mirror://kde/stable/plasma/6.8.1/kwayland-integration-6.8.1.tar.xz",
-    "hash": "sha256-8FDYDvzdvAOs9h3/BOcfGgaL3fqt9tgoli/Fo9zFzqo="
+    "version": "6.8.2",
+    "url": "mirror://kde/stable/plasma/6.8.2/kwayland-integration-6.8.2.tar.xz",
+    "hash": "sha256-Lf/Si4kqyQ1FxAfIunIjKx3wSxPwMaDkSeG2GQ75uy4="
   },
   "kwin": {
-    "version": "6.8.1",
-    "url": "mirror://kde/stable/plasma/6.8.1/kwin-6.8.1.tar.xz",
-    "hash": "sha256-89cl+BBhwbqX/e+K6yEBpcXgPHfxHpoquqHf7USJ07Y="
+    "version": "6.8.2",
+    "url": "mirror://kde/stable/plasma/6.8.2/kwin-6.8.2.tar.xz",
+    "hash": "sha256-6l5o2VfH1wq+2XIipZLURF/aKRKeIJQmWLrdIk7hOLQ="
   },
   "kwrited": {
-    "version": "6.8.1",
-    "url": "mirror://kde/stable/plasma/6.8.1/kwrited-6.8.1.tar.xz",
-    "hash": "sha256-mz6MUrM8Wbzq8RxhZGYnVyvUr3YBmH7UHwc5UnZPAnA="
+    "version": "6.8.2",
+    "url": "mirror://kde/stable/plasma/6.8.2/kwrited-6.8.2.tar.xz",
+    "hash": "sha256-tKX9T4B+w5S+pbSdjwB5FDGDrB5GKBgrrCVKi3rTFlA="
   },
   "layer-shell-qt": {
-    "version": "6.8.1",
-    "url": "mirror://kde/stable/plasma/6.8.1/layer-shell-qt-6.8.1.tar.xz",
-    "hash": "sha256-yBQaxkb7iuDzTknEwdAFG5qQrlvXrx70WFOU2J9StQ4="
+    "version": "6.8.2",
+    "url": "mirror://kde/stable/plasma/6.8.2/layer-shell-qt-6.8.2.tar.xz",
+    "hash": "sha256-iGZQSDTkcn4wyjZ0IHeB3Jo6xQyPBCu7yNjP3y7OMqE="
   },
   "libkscreen": {
-    "version": "6.8.1",
-    "url": "mirror://kde/stable/plasma/6.8.1/libkscreen-6.8.1.tar.xz",
-    "hash": "sha256-CB45vH+3sLiUpx3BWJeiAirQ+LeKjhvsFjzVZvpnEvs="
+    "version": "6.8.2",
+    "url": "mirror://kde/stable/plasma/6.8.2/libkscreen-6.8.2.tar.xz",
+    "hash": "sha256-Yim7zedmShT5y/Hk4kHj3YgYapYpUATCdJvdC+vWJ+M="
   },
   "libksysguard": {
-    "version": "6.8.1",
-    "url": "mirror://kde/stable/plasma/6.8.1/libksysguard-6.8.1.tar.xz",
-    "hash": "sha256-3dFEMIaXHiiY76il8c37BsZ7Q/lU7F1BrhfJpy/qcbM="
+    "version": "6.8.2",
+    "url": "mirror://kde/stable/plasma/6.8.2/libksysguard-6.8.2.tar.xz",
+    "hash": "sha256-udvc9z8yuIv2ran/n9uQ176k7bZs5wirsQfrZPrSaj8="
   },
   "libplasma": {
-    "version": "6.8.1",
-    "url": "mirror://kde/stable/plasma/6.8.1/libplasma-6.8.1.tar.xz",
-    "hash": "sha256-xP6tFpYfjwHr/Uk5ThqZpyG2NPa+9dA3WphXKJBs3cM="
+    "version": "6.8.2",
+    "url": "mirror://kde/stable/plasma/6.8.2/libplasma-6.8.2.tar.xz",
+    "hash": "sha256-1jonC1qrphRMHd0hXVCf87NQ09egrAjlOdWKBDsGGyk="
   },
   "milou": {
-    "version": "6.8.1",
-    "url": "mirror://kde/stable/plasma/6.8.1/milou-6.8.1.tar.xz",
-    "hash": "sha256-UC1r1uS8qlhrZi7PYTVaweoD9kPHcrzLz+gcjhRXdx8="
+    "version": "6.8.2",
+    "url": "mirror://kde/stable/plasma/6.8.2/milou-6.8.2.tar.xz",
+    "hash": "sha256-j8o9kFdEdscNJY8wua+XFKceVycFNOziA/37W6i8rhU="
   },
   "ocean-sound-theme": {
-    "version": "6.8.1",
-    "url": "mirror://kde/stable/plasma/6.8.1/ocean-sound-theme-6.8.1.tar.xz",
-    "hash": "sha256-pRV81DFAZyhrVNZKDrJgsISwffWNzU3tmJPOPAWq/DQ="
+    "version": "6.8.2",
+    "url": "mirror://kde/stable/plasma/6.8.2/ocean-sound-theme-6.8.2.tar.xz",
+    "hash": "sha256-NU8Of/e/frkN79TgYJs6R9I0l0Sqt8sjirjhJmjDYxY="
   },
   "oxygen": {
-    "version": "6.8.1",
-    "url": "mirror://kde/stable/plasma/6.8.1/oxygen-6.8.1.tar.xz",
-    "hash": "sha256-ieMC+hdO2v/j9AEuE9mfzw7Kq6B2ASm4fXRyFLSfysE="
+    "version": "6.8.2",
+    "url": "mirror://kde/stable/plasma/6.8.2/oxygen-6.8.2.tar.xz",
+    "hash": "sha256-SHrHRBxSQuW1/UJZv694kg9WM4uksHHSom43dQImtlw="
   },
   "oxygen-sounds": {
-    "version": "6.8.1",
-    "url": "mirror://kde/stable/plasma/6.8.1/oxygen-sounds-6.8.1.tar.xz",
-    "hash": "sha256-7vTOvd3FB1Pg6qfkCbBR2nDYgEdEuX4bEt3Oj9q3leU="
+    "version": "6.8.2",
+    "url": "mirror://kde/stable/plasma/6.8.2/oxygen-sounds-6.8.2.tar.xz",
+    "hash": "sha256-ic+tSyQ83W4DFzlWZpPfd//ceinO3BDa0LllB6Kz6mI="
   },
   "plasma-activities": {
-    "version": "6.8.1",
-    "url": "mirror://kde/stable/plasma/6.8.1/plasma-activities-6.8.1.tar.xz",
-    "hash": "sha256-aUGe3dtvDt9HY8otzkpfyqlu22FivK/yVTcpmN1ZHCg="
+    "version": "6.8.2",
+    "url": "mirror://kde/stable/plasma/6.8.2/plasma-activities-6.8.2.tar.xz",
+    "hash": "sha256-Xftax2WMAxXyb+i9POxKvVx0uh2zT27BfEnMJGRpOPQ="
   },
   "plasma-activities-stats": {
-    "version": "6.8.1",
-    "url": "mirror://kde/stable/plasma/6.8.1/plasma-activities-stats-6.8.1.tar.xz",
-    "hash": "sha256-VhwNKPTtPVNM+U+tDGIVnVVr86TtI5YoS+BvE9yAKQc="
+    "version": "6.8.2",
+    "url": "mirror://kde/stable/plasma/6.8.2/plasma-activities-stats-6.8.2.tar.xz",
+    "hash": "sha256-bGQfL6oIx3cjlROlpsBZALX24jc1DJ5Xr0KCXOJgmM4="
   },
   "plasma-bigscreen": {
-    "version": "6.8.1",
-    "url": "mirror://kde/stable/plasma/6.8.1/plasma-bigscreen-6.8.1.tar.xz",
-    "hash": "sha256-pGTuq36ex9RxuvNwUoBrGFWt+qoxhZ3UfKBIZBIFvIo="
+    "version": "6.8.2",
+    "url": "mirror://kde/stable/plasma/6.8.2/plasma-bigscreen-6.8.2.tar.xz",
+    "hash": "sha256-93DIecHYhODzWWP5MyEO5w8VASLYtNG/Ke0SJLQpqIo="
   },
   "plasma-browser-integration": {
-    "version": "6.8.1",
-    "url": "mirror://kde/stable/plasma/6.8.1/plasma-browser-integration-6.8.1.tar.xz",
-    "hash": "sha256-L7Rf4uhMLuEsgbE/2d9JEUxWWmI1nDXjNgu9OiEqQ+o="
+    "version": "6.8.2",
+    "url": "mirror://kde/stable/plasma/6.8.2/plasma-browser-integration-6.8.2.tar.xz",
+    "hash": "sha256-jWyfxCIr4TBw/iDLaQ8iprHADanMHhl4IRJ9m/AyFQc="
   },
   "plasma-desktop": {
-    "version": "6.8.1",
-    "url": "mirror://kde/stable/plasma/6.8.1/plasma-desktop-6.8.1.tar.xz",
-    "hash": "sha256-EtK45EYm9ZuWAu4Vsr2EcDOGbkpBS59NiBmZSzXY9m8="
+    "version": "6.8.2",
+    "url": "mirror://kde/stable/plasma/6.8.2/plasma-desktop-6.8.2.tar.xz",
+    "hash": "sha256-//YXfSF+YKt0fLNONe8kmvq0HHK71eph00ce+IhkvYA="
   },
   "plasma-dialer": {
-    "version": "6.8.1",
-    "url": "mirror://kde/stable/plasma/6.8.1/plasma-dialer-6.8.1.tar.xz",
-    "hash": "sha256-nImbBGZc4GkmO86GBZbHua3bhfRq3dW5CoWkEtP9iLE="
+    "version": "6.8.2",
+    "url": "mirror://kde/stable/plasma/6.8.2/plasma-dialer-6.8.2.tar.xz",
+    "hash": "sha256-xL0rLWVUK76Pi8IMISIa2Wt0jv0BiiAWbXFVg/h+CZA="
   },
   "plasma-disks": {
-    "version": "6.8.1",
-    "url": "mirror://kde/stable/plasma/6.8.1/plasma-disks-6.8.1.tar.xz",
-    "hash": "sha256-tKrwxKeo4jAFi4cGUrc8AWRR9skC/xnRfvXW5WrAhoc="
+    "version": "6.8.2",
+    "url": "mirror://kde/stable/plasma/6.8.2/plasma-disks-6.8.2.tar.xz",
+    "hash": "sha256-NDIZhBPIZ0Xg/fVRNhxVsmaEtYDOURagXZz5c765Kig="
   },
   "plasma-firewall": {
-    "version": "6.8.1",
-    "url": "mirror://kde/stable/plasma/6.8.1/plasma-firewall-6.8.1.tar.xz",
-    "hash": "sha256-6953CaXfbNHbIMV6UDIDtw053LC9v14qn7Rt89SuPF8="
+    "version": "6.8.2",
+    "url": "mirror://kde/stable/plasma/6.8.2/plasma-firewall-6.8.2.tar.xz",
+    "hash": "sha256-9uVaxLvQaxH3m16uFikwzZ7TNaxRaMrexUgIvbM8Fac="
   },
   "plasma-integration": {
-    "version": "6.8.1",
-    "url": "mirror://kde/stable/plasma/6.8.1/plasma-integration-6.8.1.tar.xz",
-    "hash": "sha256-zXPp6KmXEB2p5XIFmkMPyylroO9q2+8rK9hjzxJjmwE="
+    "version": "6.8.2",
+    "url": "mirror://kde/stable/plasma/6.8.2/plasma-integration-6.8.2.tar.xz",
+    "hash": "sha256-IQeoJHVTz3pU+HARkcexz+gC9T0POLPizpCBNQNcbII="
   },
   "plasma-keyboard": {
-    "version": "6.8.1",
-    "url": "mirror://kde/stable/plasma/6.8.1/plasma-keyboard-6.8.1.tar.xz",
-    "hash": "sha256-Wh7NPpc3svXS7M1tQOa5DYSZBblxlawRtyyWHI+CRwA="
+    "version": "6.8.2",
+    "url": "mirror://kde/stable/plasma/6.8.2/plasma-keyboard-6.8.2.tar.xz",
+    "hash": "sha256-Skj5ehqhxY+p8a4xYPdw9aIj9z1ms+cwbAExiipWJHk="
   },
   "plasma-login-manager": {
-    "version": "6.8.1",
-    "url": "mirror://kde/stable/plasma/6.8.1/plasma-login-manager-6.8.1.tar.xz",
-    "hash": "sha256-ySKBRtJoeKLSNq5vw0YOByLPTWK/ht33rh1QEcjX19c="
+    "version": "6.8.2",
+    "url": "mirror://kde/stable/plasma/6.8.2/plasma-login-manager-6.8.2.tar.xz",
+    "hash": "sha256-Sm4rZbXUYvz0Oypb48PmJE9HlFG23PoA3L8z+8XNCTo="
   },
   "plasma-mobile": {
-    "version": "6.8.1",
-    "url": "mirror://kde/stable/plasma/6.8.1/plasma-mobile-6.8.1.tar.xz",
-    "hash": "sha256-mz+vVrnBw/GgP0qBcoVcMw8UdIWNmU9FbaY17bEdXus="
+    "version": "6.8.2",
+    "url": "mirror://kde/stable/plasma/6.8.2/plasma-mobile-6.8.2.tar.xz",
+    "hash": "sha256-O3q+3ZATHTp5kXxJSnRDQysmGfSVqLGuKs+sFKnwEho="
   },
   "plasma-nano": {
-    "version": "6.8.1",
-    "url": "mirror://kde/stable/plasma/6.8.1/plasma-nano-6.8.1.tar.xz",
-    "hash": "sha256-3IYNfgcEBQHqx+GTZb4WzsnwVjCLFEBAUhO7wUwyuuI="
+    "version": "6.8.2",
+    "url": "mirror://kde/stable/plasma/6.8.2/plasma-nano-6.8.2.tar.xz",
+    "hash": "sha256-DJmyXGSY5a/gYI+pqrMgj/SQbIQrwmyPac0GAfxWRow="
   },
   "plasma-nm": {
-    "version": "6.8.1",
-    "url": "mirror://kde/stable/plasma/6.8.1/plasma-nm-6.8.1.tar.xz",
-    "hash": "sha256-HMal/7NdjxG+L/To9MVY3gdBAIif7LAEwH7reMoWmkw="
+    "version": "6.8.2",
+    "url": "mirror://kde/stable/plasma/6.8.2/plasma-nm-6.8.2.tar.xz",
+    "hash": "sha256-4bQUM78tTm1g9j9sbj1GbCQrW+Rvh/7MF43g/oRcEqA="
   },
   "plasma-pa": {
-    "version": "6.8.1",
-    "url": "mirror://kde/stable/plasma/6.8.1/plasma-pa-6.8.1.tar.xz",
-    "hash": "sha256-9IC+/tPz0RwTJnOgI3k9nkP6z+AMJkTJ9jjFj+qPfWY="
+    "version": "6.8.2",
+    "url": "mirror://kde/stable/plasma/6.8.2/plasma-pa-6.8.2.tar.xz",
+    "hash": "sha256-DJWlqNPk9C9a3TyGVMqASlirMD3egijc+X/CVhWcbds="
   },
   "plasma-sdk": {
-    "version": "6.8.1",
-    "url": "mirror://kde/stable/plasma/6.8.1/plasma-sdk-6.8.1.tar.xz",
-    "hash": "sha256-UvCq/0s2x4ADAvxY6MFnHIhFa8yUSzq2VwBOLKMEuJU="
+    "version": "6.8.2",
+    "url": "mirror://kde/stable/plasma/6.8.2/plasma-sdk-6.8.2.tar.xz",
+    "hash": "sha256-E1/+L47VPhiOKDu/2Jdno5uRho9IHckDzhciUtaW17c="
   },
   "plasma-setup": {
-    "version": "6.8.1",
-    "url": "mirror://kde/stable/plasma/6.8.1/plasma-setup-6.8.1.tar.xz",
-    "hash": "sha256-WAh87PZR36TLtD+W36CGbN828j/CXIirlFdKV3+Q0ow="
+    "version": "6.8.2",
+    "url": "mirror://kde/stable/plasma/6.8.2/plasma-setup-6.8.2.tar.xz",
+    "hash": "sha256-0Qwtdm4rGjr6pwwplfCryOuf8toZyaTnlK6eiYWXWNc="
   },
   "plasma-systemmonitor": {
-    "version": "6.8.1",
-    "url": "mirror://kde/stable/plasma/6.8.1/plasma-systemmonitor-6.8.1.tar.xz",
-    "hash": "sha256-P2cY/i7HqHO+4EWil1aCz0iLgUhApVHjH3H57fVEhqA="
+    "version": "6.8.2",
+    "url": "mirror://kde/stable/plasma/6.8.2/plasma-systemmonitor-6.8.2.tar.xz",
+    "hash": "sha256-09eV7dcFealn8LFGhkYQwstYN58oM1bqrdGP1+V+RSQ="
   },
   "plasma-thunderbolt": {
-    "version": "6.8.1",
-    "url": "mirror://kde/stable/plasma/6.8.1/plasma-thunderbolt-6.8.1.tar.xz",
-    "hash": "sha256-R/o9IljPKVJ8yjymeueW2yXhGhd0EHVSb0F4LMvAkuA="
+    "version": "6.8.2",
+    "url": "mirror://kde/stable/plasma/6.8.2/plasma-thunderbolt-6.8.2.tar.xz",
+    "hash": "sha256-JiNOZll4L8P8fKzsFWwbdCuY4hXfIDwhYWqj/SmAVgE="
   },
   "plasma-vault": {
-    "version": "6.8.1",
-    "url": "mirror://kde/stable/plasma/6.8.1/plasma-vault-6.8.1.tar.xz",
-    "hash": "sha256-DaehXOIi01KzT5AcYzF3GlS+DS7PPBpTKkNzshLSb3Q="
+    "version": "6.8.2",
+    "url": "mirror://kde/stable/plasma/6.8.2/plasma-vault-6.8.2.tar.xz",
+    "hash": "sha256-rMQWfvj4cBr0Q3N4eXxBxXPSf3VzNB/zmhR2kwQG9yk="
   },
   "plasma-welcome": {
-    "version": "6.8.1",
-    "url": "mirror://kde/stable/plasma/6.8.1/plasma-welcome-6.8.1.tar.xz",
-    "hash": "sha256-STxNjIgQfePWS0LrPGsfeXhoIa4DbEU2U5jOTwkq5nE="
+    "version": "6.8.2",
+    "url": "mirror://kde/stable/plasma/6.8.2/plasma-welcome-6.8.2.tar.xz",
+    "hash": "sha256-Fs7VRdyjZaA+QoZ64zY02Mm7D+Dj+puhLrNgB3SHPZw="
   },
   "plasma-workspace": {
-    "version": "6.8.1",
-    "url": "mirror://kde/stable/plasma/6.8.1/plasma-workspace-6.8.1.tar.xz",
-    "hash": "sha256-4qu35bX8jVn+Np06tOp3bhBoSvD7GooydenfZO/5fSA="
+    "version": "6.8.2",
+    "url": "mirror://kde/stable/plasma/6.8.2/plasma-workspace-6.8.2.tar.xz",
+    "hash": "sha256-Ur7imtusFdDi+NuY5kQNSuBC/Dg0BCPtc2rCAYl3i2Q="
   },
   "plasma-workspace-wallpapers": {
-    "version": "6.8.1",
-    "url": "mirror://kde/stable/plasma/6.8.1/plasma-workspace-wallpapers-6.8.1.tar.xz",
-    "hash": "sha256-qa44mxLFuctE/bQFsTw6KstFiHnCM0PmyvUKIt7wK7A="
+    "version": "6.8.2",
+    "url": "mirror://kde/stable/plasma/6.8.2/plasma-workspace-wallpapers-6.8.2.tar.xz",
+    "hash": "sha256-jygeKyxvIlnww458amvgtTATwlWT59IU175WOnr+3Dc="
   },
   "plasma5support": {
-    "version": "6.8.1",
-    "url": "mirror://kde/stable/plasma/6.8.1/plasma5support-6.8.1.tar.xz",
-    "hash": "sha256-uDR2C/UytfR5k4xVAJPSfvK3d4yrpuXj4IF5I0GtfFo="
+    "version": "6.8.2",
+    "url": "mirror://kde/stable/plasma/6.8.2/plasma5support-6.8.2.tar.xz",
+    "hash": "sha256-bZhgPW7AgmvR+3NIoV5z2QEf0gNfA72l+OVSENYrJO0="
   },
   "plymouth-kcm": {
-    "version": "6.8.1",
-    "url": "mirror://kde/stable/plasma/6.8.1/plymouth-kcm-6.8.1.tar.xz",
-    "hash": "sha256-WJu6OiJwB/7+TcEgqaiBVg+ur9or9myz4QtzSC4OZoY="
+    "version": "6.8.2",
+    "url": "mirror://kde/stable/plasma/6.8.2/plymouth-kcm-6.8.2.tar.xz",
+    "hash": "sha256-8H3b7b3wFPdWBDuuzLVERZloDvDd8xPqpHiFcVp1uWA="
   },
   "polkit-kde-agent-1": {
-    "version": "6.8.1",
-    "url": "mirror://kde/stable/plasma/6.8.1/polkit-kde-agent-1-6.8.1.tar.xz",
-    "hash": "sha256-zkoxIotktLjnNf6R4TAKICxxLhMAr6hhGyAz6IC+iVo="
+    "version": "6.8.2",
+    "url": "mirror://kde/stable/plasma/6.8.2/polkit-kde-agent-1-6.8.2.tar.xz",
+    "hash": "sha256-i0FZYMTSsOfH6CGOMYbtC3sFnwmwoEH2ALSgaPKIsJQ="
   },
   "powerdevil": {
-    "version": "6.8.1",
-    "url": "mirror://kde/stable/plasma/6.8.1/powerdevil-6.8.1.tar.xz",
-    "hash": "sha256-r8x4XryQZsspiOqeK9zTj6yZQ4Pkm1yy5k2z+qNgN0Q="
+    "version": "6.8.2",
+    "url": "mirror://kde/stable/plasma/6.8.2/powerdevil-6.8.2.tar.xz",
+    "hash": "sha256-xmM1Wtz9+v6YJPSKoViBZ5/XGwsWhjpgOmLsC85ijUo="
   },
   "print-manager": {
-    "version": "6.8.1",
-    "url": "mirror://kde/stable/plasma/6.8.1/print-manager-6.8.1.tar.xz",
-    "hash": "sha256-9CIb5CokDuwjxKZTpDPZfZvMqQnrZW6Q2/DHT6hsyls="
+    "version": "6.8.2",
+    "url": "mirror://kde/stable/plasma/6.8.2/print-manager-6.8.2.tar.xz",
+    "hash": "sha256-ZI3CmGK0n8nrYuC9qJAW7Gt24SNvAoXzRQyOqcWgDPU="
   },
   "qqc2-breeze-style": {
-    "version": "6.8.1",
-    "url": "mirror://kde/stable/plasma/6.8.1/qqc2-breeze-style-6.8.1.tar.xz",
-    "hash": "sha256-KEWvcyIzd7ORI/M3S81WrFO1Q4WzzAMutsctlsiorIA="
+    "version": "6.8.2",
+    "url": "mirror://kde/stable/plasma/6.8.2/qqc2-breeze-style-6.8.2.tar.xz",
+    "hash": "sha256-8nUos9qSq+/j638wLCRwcnmHFESZbJ8YaMlvsNBA5qA="
   },
   "sddm-kcm": {
-    "version": "6.8.1",
-    "url": "mirror://kde/stable/plasma/6.8.1/sddm-kcm-6.8.1.tar.xz",
-    "hash": "sha256-9n6SoAFDHU9NMacva85sIRaAT2FfsdeSfKW1HuqHL88="
+    "version": "6.8.2",
+    "url": "mirror://kde/stable/plasma/6.8.2/sddm-kcm-6.8.2.tar.xz",
+    "hash": "sha256-3NLN8SEOEuqtePiIGdNqIeBVc5OfF2VVLE9XR30QAD4="
   },
   "spacebar": {
-    "version": "6.8.1",
-    "url": "mirror://kde/stable/plasma/6.8.1/spacebar-6.8.1.tar.xz",
-    "hash": "sha256-sDGd5WPJnTFKkbXRjvQcuzORGjaJQkUJzBGt6JKhIPg="
+    "version": "6.8.2",
+    "url": "mirror://kde/stable/plasma/6.8.2/spacebar-6.8.2.tar.xz",
+    "hash": "sha256-NoQJH0iGAswXyLHhCJMYJmBnayzw6MhbKdliHPpovr0="
   },
   "spectacle": {
-    "version": "6.8.1",
-    "url": "mirror://kde/stable/plasma/6.8.1/spectacle-6.8.1.tar.xz",
-    "hash": "sha256-Q3UazBY9OIeZoKCdv4Rt72Rw/RxoRt0oYxkrbhbqPBs="
+    "version": "6.8.2",
+    "url": "mirror://kde/stable/plasma/6.8.2/spectacle-6.8.2.tar.xz",
+    "hash": "sha256-lXhfr5qXxQBZVv94/IEqMqNzW2o8G4VDyyHlg4y4sj8="
   },
   "systemsettings": {
-    "version": "6.8.1",
-    "url": "mirror://kde/stable/plasma/6.8.1/systemsettings-6.8.1.tar.xz",
-    "hash": "sha256-RsikJGM0tL04KgiscMpndPtyMPnmSoCFhbeVHqVeMIQ="
+    "version": "6.8.2",
+    "url": "mirror://kde/stable/plasma/6.8.2/systemsettings-6.8.2.tar.xz",
+    "hash": "sha256-/Sxg/Afm6Jfg3D7DV9XQNQpYH/Ju6zJBxItZAe60EKU="
   },
   "union": {
-    "version": "6.8.1",
-    "url": "mirror://kde/stable/plasma/6.8.1/union-6.8.1.tar.xz",
-    "hash": "sha256-q+pBPHn+mlIzepuKUO6Pspvn7Ti9dk63VV1yTpmznwA="
+    "version": "6.8.2",
+    "url": "mirror://kde/stable/plasma/6.8.2/union-6.8.2.tar.xz",
+    "hash": "sha256-qHts2eBMeUHWMcsPJDJ3qoR5Vzg4PlFTdQoK0WWeA1M="
   },
   "xdg-desktop-portal-kde": {
-    "version": "6.8.1",
-    "url": "mirror://kde/stable/plasma/6.8.1/xdg-desktop-portal-kde-6.8.1.tar.xz",
-    "hash": "sha256-HrjWQZXzwHpa/sBQ1R4DG4BUJaVgwGFVLBE47igdvQU="
+    "version": "6.8.2",
+    "url": "mirror://kde/stable/plasma/6.8.2/xdg-desktop-portal-kde-6.8.2.tar.xz",
+    "hash": "sha256-9n4rf+4HqUGw3mKUM12HmpvAtdx907SGVN3jc8Z6nrY="
   }
 }
\ No newline at end of file
