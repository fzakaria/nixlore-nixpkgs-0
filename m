From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages: Plasma 6.8.0 -> 6.8.1
Date: Tue, 20 Oct 2026 15:26:13 +0000
Message-ID: <576446.patch.1d18ca877316@nixpkgs.nixlore.dev>
In-Reply-To: <576446@nixpkgs.nixlore.dev>
References: <576446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576446/commits/1d18ca877316049fcbe4252da0c5f7fe0726a698
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/generated/sources/plasma.json | 438 ++++++++++++-------------
 1 file changed, 219 insertions(+), 219 deletions(-)

diff --git a/pkgs/kde/generated/sources/plasma.json b/pkgs/kde/generated/sources/plasma.json
index acfed3b8beb2..8249be21aa1d 100644
--- a/pkgs/kde/generated/sources/plasma.json
+++ b/pkgs/kde/generated/sources/plasma.json
@@ -1,367 +1,367 @@
 {
   "aurorae": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/plasma/6.8.0/aurorae-6.8.0.tar.xz",
-    "hash": "sha256-sBLjiU6xz+jLC/IOy0iqwYzWVTWZQaU4f1IeO7naK5E="
+    "version": "6.8.1",
+    "url": "mirror://kde/stable/plasma/6.8.1/aurorae-6.8.1.tar.xz",
+    "hash": "sha256-P/1jge9fLrtAAZcLoK56Nllt2uc4P6PMGZ+UMOcu8oE="
   },
   "bluedevil": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/plasma/6.8.0/bluedevil-6.8.0.tar.xz",
-    "hash": "sha256-Is+AubHrbhA5xkad2j9pMoM/GS9ATUt+ffR/GFQgCi8="
+    "version": "6.8.1",
+    "url": "mirror://kde/stable/plasma/6.8.1/bluedevil-6.8.1.tar.xz",
+    "hash": "sha256-bB8kI5Px2y5H/xKoWyBws+iikrVNMHG23yDajzmr0Gg="
   },
   "breeze": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/plasma/6.8.0/breeze-6.8.0.tar.xz",
-    "hash": "sha256-a9sFRxJsoln4i7KIaEIjZMbgrj57EDR5+sDfg1/94oc="
+    "version": "6.8.1",
+    "url": "mirror://kde/stable/plasma/6.8.1/breeze-6.8.1.tar.xz",
+    "hash": "sha256-tApjyyl/qm0PsuXxJ11m8Q+GivkyfvT+xpN++X9MGSQ="
   },
   "breeze-grub": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/plasma/6.8.0/breeze-grub-6.8.0.tar.xz",
-    "hash": "sha256-7BI4I9DcU6cWenEPJyLP2isdvE+bYH2V1tTYEM0qrLw="
+    "version": "6.8.1",
+    "url": "mirror://kde/stable/plasma/6.8.1/breeze-grub-6.8.1.tar.xz",
+    "hash": "sha256-9Nd4poxQl2z9nhiL7Gq9BFSXeLvzAtKZkcjpZnhkhNo="
   },
   "breeze-gtk": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/plasma/6.8.0/breeze-gtk-6.8.0.tar.xz",
-    "hash": "sha256-YgRrlTjlQqNoLhlaw0CWBcuqFvA//HjRt3Fd4qHiQJw="
+    "version": "6.8.1",
+    "url": "mirror://kde/stable/plasma/6.8.1/breeze-gtk-6.8.1.tar.xz",
+    "hash": "sha256-VSzQ7MNX6kfRkO1pEJO/MpYnlf66mkyOmT+vDdHIBVc="
   },
   "breeze-plymouth": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/plasma/6.8.0/breeze-plymouth-6.8.0.tar.xz",
-    "hash": "sha256-BlT1UPrVZX1PzP+c/Y10qQjfl8WUw+FmCmK6INE/c0w="
+    "version": "6.8.1",
+    "url": "mirror://kde/stable/plasma/6.8.1/breeze-plymouth-6.8.1.tar.xz",
+    "hash": "sha256-PEHlimBJrlVH6DhiDMonnr4Kcnc+7npIJ+JlDY9R3+U="
   },
   "discover": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/plasma/6.8.0/discover-6.8.0.tar.xz",
-    "hash": "sha256-239FU4Uub7vK9Un8d/wsCFbl5yF3Rczxq4tHPh1a1uQ="
+    "version": "6.8.1",
+    "url": "mirror://kde/stable/plasma/6.8.1/discover-6.8.1.tar.xz",
+    "hash": "sha256-jiySAE3uaWoI2q+yY2LIRGj6LlqB/N86YsiKwqonqKc="
   },
   "drkonqi": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/plasma/6.8.0/drkonqi-6.8.0.tar.xz",
-    "hash": "sha256-J6QdxBgd86CvUyKWFUFpLYAgurgpRidtq1f5JGY8768="
+    "version": "6.8.1",
+    "url": "mirror://kde/stable/plasma/6.8.1/drkonqi-6.8.1.tar.xz",
+    "hash": "sha256-1/Sp0RbV9kkDUqmcebXVcAMIQvS4fjmu6zDmljSQVOM="
   },
   "flatpak-kcm": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/plasma/6.8.0/flatpak-kcm-6.8.0.tar.xz",
-    "hash": "sha256-yc1Kw12j/LMdMhDMO2QcqqjMMkq7nZVxQ3rsrWrJJXU="
+    "version": "6.8.1",
+    "url": "mirror://kde/stable/plasma/6.8.1/flatpak-kcm-6.8.1.tar.xz",
+    "hash": "sha256-CF9UW0dXG00L1vbxW3hACqzpLU6HEYZGgQt0zAQwLRM="
   },
   "kactivitymanagerd": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/plasma/6.8.0/kactivitymanagerd-6.8.0.tar.xz",
-    "hash": "sha256-PqFfPOY8vnSyBvW17JY7CIpkB8eYjiL1VElMj41Yc/A="
+    "version": "6.8.1",
+    "url": "mirror://kde/stable/plasma/6.8.1/kactivitymanagerd-6.8.1.tar.xz",
+    "hash": "sha256-SccHQ7KTduppgYBI0syPiujLLeqq3b0AP783xydeCtI="
   },
   "kde-cli-tools": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/plasma/6.8.0/kde-cli-tools-6.8.0.tar.xz",
-    "hash": "sha256-CxlIRs1zh4IEiupoNA15Ee46Gyumj2yFOtfApJAIieY="
+    "version": "6.8.1",
+    "url": "mirror://kde/stable/plasma/6.8.1/kde-cli-tools-6.8.1.tar.xz",
+    "hash": "sha256-5IB5SFXEy/xik1Lc+E4VVhAEzHOsW5YkZyVpUgn36Cg="
   },
   "kde-gtk-config": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/plasma/6.8.0/kde-gtk-config-6.8.0.tar.xz",
-    "hash": "sha256-tJVlgV74hyiIFpF54RDuzcUtip1cn0eFuAtRwMDFB3w="
+    "version": "6.8.1",
+    "url": "mirror://kde/stable/plasma/6.8.1/kde-gtk-config-6.8.1.tar.xz",
+    "hash": "sha256-ByxeheJs6lexNoPnJBM7aIb0lH/OKfZd7Ez1a71Z9Nc="
   },
   "kdecoration": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/plasma/6.8.0/kdecoration-6.8.0.tar.xz",
-    "hash": "sha256-OdRsSV4JTvcMvNL1H62vXZb658NfPaY/McY4pDkSz3g="
+    "version": "6.8.1",
+    "url": "mirror://kde/stable/plasma/6.8.1/kdecoration-6.8.1.tar.xz",
+    "hash": "sha256-LsIIX0pGxtsZ/x860bq3uVRTeK86G+mmghaBAaHwTiU="
   },
   "kdeplasma-addons": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/plasma/6.8.0/kdeplasma-addons-6.8.0.tar.xz",
-    "hash": "sha256-+NYAD7TLDOfxcr2b/k29R2MgC3HzbIfDkAUYkHWvdIY="
+    "version": "6.8.1",
+    "url": "mirror://kde/stable/plasma/6.8.1/kdeplasma-addons-6.8.1.tar.xz",
+    "hash": "sha256-uFD5o9Bx5OSgKBT/cx2WgYWAEIraNvBcBTMYW9DPb/U="
   },
   "kglobalacceld": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/plasma/6.8.0/kglobalacceld-6.8.0.tar.xz",
-    "hash": "sha256-Ama756LODH+Fml59FR3xjtzVu2v7EWgfMr+C5YOyCc0="
+    "version": "6.8.1",
+    "url": "mirror://kde/stable/plasma/6.8.1/kglobalacceld-6.8.1.tar.xz",
+    "hash": "sha256-M8oGrvsX7mYygv5gptLXIR1YMlFdHwpDh6d4WL2t8hk="
   },
   "kinfocenter": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/plasma/6.8.0/kinfocenter-6.8.0.tar.xz",
-    "hash": "sha256-VsozQooUx5Y+db4cOQJeYrcCU7Dg/cUAByo435QRp2E="
+    "version": "6.8.1",
+    "url": "mirror://kde/stable/plasma/6.8.1/kinfocenter-6.8.1.tar.xz",
+    "hash": "sha256-wcX6jdmgPyr3dJNQdq8jAYSfMVrIQwkBbUec9qZU8Ds="
   },
   "kmenuedit": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/plasma/6.8.0/kmenuedit-6.8.0.tar.xz",
-    "hash": "sha256-EVjips/dgUXpk+YF2Si+rlbXrDbo257DkPNTw2Mcd34="
+    "version": "6.8.1",
+    "url": "mirror://kde/stable/plasma/6.8.1/kmenuedit-6.8.1.tar.xz",
+    "hash": "sha256-0XuxakbcZuapmOdKzTi028PRMXs9/cShyqFITzUg9Vw="
   },
   "knighttime": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/plasma/6.8.0/knighttime-6.8.0.tar.xz",
-    "hash": "sha256-66E0N9XMdp5di39Paap9C67gFu6cosjVOfwGOt+ZByo="
+    "version": "6.8.1",
+    "url": "mirror://kde/stable/plasma/6.8.1/knighttime-6.8.1.tar.xz",
+    "hash": "sha256-1sXU2sTHyb94Edrnm3tq2Za3vsm2iMS/zwHx/+XGBHo="
   },
   "kpipewire": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/plasma/6.8.0/kpipewire-6.8.0.tar.xz",
-    "hash": "sha256-ydqPxSFuvUX4YDNb/PnaNrtguj7JQW6/kyIXXbMKJWA="
+    "version": "6.8.1",
+    "url": "mirror://kde/stable/plasma/6.8.1/kpipewire-6.8.1.tar.xz",
+    "hash": "sha256-5RUzlJH5VRp9i94RndVDRbZIRF2XQNJPNxq+X31Bl90="
   },
   "krdp": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/plasma/6.8.0/krdp-6.8.0.tar.xz",
-    "hash": "sha256-oID3lvTpGWPpE3CO4U9D1t6xWP6cy4ZHaZSgxlMsz7Q="
+    "version": "6.8.1",
+    "url": "mirror://kde/stable/plasma/6.8.1/krdp-6.8.1.tar.xz",
+    "hash": "sha256-MsM1HKOWqhWAGWGk22KitFLzW6uKkfsMhizpnU0dSiM="
   },
   "kscreen": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/plasma/6.8.0/kscreen-6.8.0.tar.xz",
-    "hash": "sha256-LAocguWwUN4cyp7B4CTdCdjrN9wbGKbUtZEk4uTKK8g="
+    "version": "6.8.1",
+    "url": "mirror://kde/stable/plasma/6.8.1/kscreen-6.8.1.tar.xz",
+    "hash": "sha256-NAK3kWhTuxlM/q/yiGISbfBjDbVlEUPht8d/OGHTECw="
   },
   "kscreenlocker": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/plasma/6.8.0/kscreenlocker-6.8.0.tar.xz",
-    "hash": "sha256-rsK050HYtqaYU/scsO/WoOn00qDrFPI3EpGAlqBt708="
+    "version": "6.8.1",
+    "url": "mirror://kde/stable/plasma/6.8.1/kscreenlocker-6.8.1.tar.xz",
+    "hash": "sha256-ZmI3AJGlx4QntiB8q35Hdi08rnW3ZGrWjQbzBcEwCkU="
   },
   "ksshaskpass": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/plasma/6.8.0/ksshaskpass-6.8.0.tar.xz",
-    "hash": "sha256-PTglTk6YLqkS4tzVmeGfIH6uD400v9sbdwmAsBaObx8="
+    "version": "6.8.1",
+    "url": "mirror://kde/stable/plasma/6.8.1/ksshaskpass-6.8.1.tar.xz",
+    "hash": "sha256-q7w60QzRzevv0gva2HIkt9wwXAm4hjtukMbIOL88MSI="
   },
   "ksystemstats": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/plasma/6.8.0/ksystemstats-6.8.0.tar.xz",
-    "hash": "sha256-dZ5gRhjmDXRgjSZ/hlzORGfbQdbVjLDIImBgBmoV0N4="
+    "version": "6.8.1",
+    "url": "mirror://kde/stable/plasma/6.8.1/ksystemstats-6.8.1.tar.xz",
+    "hash": "sha256-1QnnlyPAUM/cxw1015e1AZuNYykEXIMv/HQJQH/wTgM="
   },
   "kup": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/plasma/6.8.0/kup-6.8.0.tar.xz",
-    "hash": "sha256-CHmo7bO+ytNGE9uNdcuFTK9EpgUaU7z6TR+1nQ9RDVw="
+    "version": "6.8.1",
+    "url": "mirror://kde/stable/plasma/6.8.1/kup-6.8.1.tar.xz",
+    "hash": "sha256-hnSDNhcgs4n6nUIZ53/VFIYVfh/UEFh6hqtYsYBgenc="
   },
   "kwallet-pam": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/plasma/6.8.0/kwallet-pam-6.8.0.tar.xz",
-    "hash": "sha256-nPgw6e5mL41QD18xT4tjlBXZF8HPvrfBUhrAkykuQQ4="
+    "version": "6.8.1",
+    "url": "mirror://kde/stable/plasma/6.8.1/kwallet-pam-6.8.1.tar.xz",
+    "hash": "sha256-ifgjPJ0tl5PBRsrCtex944q14zdrkI+cDdcMvnCsIhc="
   },
   "kwayland": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/plasma/6.8.0/kwayland-6.8.0.tar.xz",
-    "hash": "sha256-QOQKHiMjnsjC1m3yhqa+c67Tbr95eiszgS47oH3kGrU="
+    "version": "6.8.1",
+    "url": "mirror://kde/stable/plasma/6.8.1/kwayland-6.8.1.tar.xz",
+    "hash": "sha256-ymX95EpIHqPhRV6xTF9N1mUmepJWcxlJiKs5/PSumPk="
   },
   "kwayland-integration": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/plasma/6.8.0/kwayland-integration-6.8.0.tar.xz",
-    "hash": "sha256-N3aaqbzUeqBKUQy88NUXAQ/bsXweH3B925Aoc6F/iQM="
+    "version": "6.8.1",
+    "url": "mirror://kde/stable/plasma/6.8.1/kwayland-integration-6.8.1.tar.xz",
+    "hash": "sha256-8FDYDvzdvAOs9h3/BOcfGgaL3fqt9tgoli/Fo9zFzqo="
   },
   "kwin": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/plasma/6.8.0/kwin-6.8.0.tar.xz",
-    "hash": "sha256-S/rzHimo+f3yMdw7u5sJsM4Hyun+56Ac/IZCXs55Ylg="
+    "version": "6.8.1",
+    "url": "mirror://kde/stable/plasma/6.8.1/kwin-6.8.1.tar.xz",
+    "hash": "sha256-89cl+BBhwbqX/e+K6yEBpcXgPHfxHpoquqHf7USJ07Y="
   },
   "kwrited": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/plasma/6.8.0/kwrited-6.8.0.tar.xz",
-    "hash": "sha256-1IdwulO0Fxw6ZUfv5ubkpPXE7C2IfIQ2lTKr6JMZufI="
+    "version": "6.8.1",
+    "url": "mirror://kde/stable/plasma/6.8.1/kwrited-6.8.1.tar.xz",
+    "hash": "sha256-mz6MUrM8Wbzq8RxhZGYnVyvUr3YBmH7UHwc5UnZPAnA="
   },
   "layer-shell-qt": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/plasma/6.8.0/layer-shell-qt-6.8.0.tar.xz",
-    "hash": "sha256-kc7VYYYvDYSDatSuXDSRS7UyV2yIYHuvTsLJV7iVtB0="
+    "version": "6.8.1",
+    "url": "mirror://kde/stable/plasma/6.8.1/layer-shell-qt-6.8.1.tar.xz",
+    "hash": "sha256-yBQaxkb7iuDzTknEwdAFG5qQrlvXrx70WFOU2J9StQ4="
   },
   "libkscreen": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/plasma/6.8.0/libkscreen-6.8.0.tar.xz",
-    "hash": "sha256-CaMCQq0CeXgzP0dzrmQB+aZmxtv4D6JfdMi+LersuUk="
+    "version": "6.8.1",
+    "url": "mirror://kde/stable/plasma/6.8.1/libkscreen-6.8.1.tar.xz",
+    "hash": "sha256-CB45vH+3sLiUpx3BWJeiAirQ+LeKjhvsFjzVZvpnEvs="
   },
   "libksysguard": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/plasma/6.8.0/libksysguard-6.8.0.tar.xz",
-    "hash": "sha256-dC+g8Kk0ROYvpPshkG0jcWuGPx1GCwpKgu8fWAJdBbo="
+    "version": "6.8.1",
+    "url": "mirror://kde/stable/plasma/6.8.1/libksysguard-6.8.1.tar.xz",
+    "hash": "sha256-3dFEMIaXHiiY76il8c37BsZ7Q/lU7F1BrhfJpy/qcbM="
   },
   "libplasma": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/plasma/6.8.0/libplasma-6.8.0.tar.xz",
-    "hash": "sha256-tUffEU6llSYLPGyLBZNco4nwgoQmddksOFnyVR8U3Hc="
+    "version": "6.8.1",
+    "url": "mirror://kde/stable/plasma/6.8.1/libplasma-6.8.1.tar.xz",
+    "hash": "sha256-xP6tFpYfjwHr/Uk5ThqZpyG2NPa+9dA3WphXKJBs3cM="
   },
   "milou": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/plasma/6.8.0/milou-6.8.0.tar.xz",
-    "hash": "sha256-BzjISMpI2Q9S1Byeg3FoZBXm9H/4z5X7TBTepJlly0A="
+    "version": "6.8.1",
+    "url": "mirror://kde/stable/plasma/6.8.1/milou-6.8.1.tar.xz",
+    "hash": "sha256-UC1r1uS8qlhrZi7PYTVaweoD9kPHcrzLz+gcjhRXdx8="
   },
   "ocean-sound-theme": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/plasma/6.8.0/ocean-sound-theme-6.8.0.tar.xz",
-    "hash": "sha256-3V5dJU+qkAVOLMPpMl24ICqWXCRZKSHVL2jNX8o3Gk4="
+    "version": "6.8.1",
+    "url": "mirror://kde/stable/plasma/6.8.1/ocean-sound-theme-6.8.1.tar.xz",
+    "hash": "sha256-pRV81DFAZyhrVNZKDrJgsISwffWNzU3tmJPOPAWq/DQ="
   },
   "oxygen": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/plasma/6.8.0/oxygen-6.8.0.tar.xz",
-    "hash": "sha256-43MCpyGc+t/bRir1mSrrB/0wrjlqXMbpqPGg4K4mgTY="
+    "version": "6.8.1",
+    "url": "mirror://kde/stable/plasma/6.8.1/oxygen-6.8.1.tar.xz",
+    "hash": "sha256-ieMC+hdO2v/j9AEuE9mfzw7Kq6B2ASm4fXRyFLSfysE="
   },
   "oxygen-sounds": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/plasma/6.8.0/oxygen-sounds-6.8.0.tar.xz",
-    "hash": "sha256-dhYKOmPPYVuE6as1S9F1KovaLwC0A8WLDlHeZcus7kY="
+    "version": "6.8.1",
+    "url": "mirror://kde/stable/plasma/6.8.1/oxygen-sounds-6.8.1.tar.xz",
+    "hash": "sha256-7vTOvd3FB1Pg6qfkCbBR2nDYgEdEuX4bEt3Oj9q3leU="
   },
   "plasma-activities": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/plasma/6.8.0/plasma-activities-6.8.0.tar.xz",
-    "hash": "sha256-MrRulOMDf0JgYYfUKWT7hBABQQigHSna6/FKGqY3UEM="
+    "version": "6.8.1",
+    "url": "mirror://kde/stable/plasma/6.8.1/plasma-activities-6.8.1.tar.xz",
+    "hash": "sha256-aUGe3dtvDt9HY8otzkpfyqlu22FivK/yVTcpmN1ZHCg="
   },
   "plasma-activities-stats": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/plasma/6.8.0/plasma-activities-stats-6.8.0.tar.xz",
-    "hash": "sha256-arGJBG2bvkTEyKS7fq8vlZPAxpKqF9Dj6CB6f2WM7Ww="
+    "version": "6.8.1",
+    "url": "mirror://kde/stable/plasma/6.8.1/plasma-activities-stats-6.8.1.tar.xz",
+    "hash": "sha256-VhwNKPTtPVNM+U+tDGIVnVVr86TtI5YoS+BvE9yAKQc="
   },
   "plasma-bigscreen": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/plasma/6.8.0/plasma-bigscreen-6.8.0.tar.xz",
-    "hash": "sha256-uThWEPkPGboJhvxQFl0ESdyAK8A2qVfY3VA6bf4eRm4="
+    "version": "6.8.1",
+    "url": "mirror://kde/stable/plasma/6.8.1/plasma-bigscreen-6.8.1.tar.xz",
+    "hash": "sha256-pGTuq36ex9RxuvNwUoBrGFWt+qoxhZ3UfKBIZBIFvIo="
   },
   "plasma-browser-integration": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/plasma/6.8.0/plasma-browser-integration-6.8.0.tar.xz",
-    "hash": "sha256-rFRrnMyQiUv3CbqjC3Oi4QygVoEcVdiuiBucWZoi23E="
+    "version": "6.8.1",
+    "url": "mirror://kde/stable/plasma/6.8.1/plasma-browser-integration-6.8.1.tar.xz",
+    "hash": "sha256-L7Rf4uhMLuEsgbE/2d9JEUxWWmI1nDXjNgu9OiEqQ+o="
   },
   "plasma-desktop": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/plasma/6.8.0/plasma-desktop-6.8.0.tar.xz",
-    "hash": "sha256-YnLsOdn0Zhyo0EOjPC+3HMB5acmikFWRJrK+0QcTQ6o="
+    "version": "6.8.1",
+    "url": "mirror://kde/stable/plasma/6.8.1/plasma-desktop-6.8.1.tar.xz",
+    "hash": "sha256-EtK45EYm9ZuWAu4Vsr2EcDOGbkpBS59NiBmZSzXY9m8="
   },
   "plasma-dialer": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/plasma/6.8.0/plasma-dialer-6.8.0.tar.xz",
-    "hash": "sha256-zeOR4ml6HYGswzidyh4JNzGUdrxZ4Me24XnkC9S6bi4="
+    "version": "6.8.1",
+    "url": "mirror://kde/stable/plasma/6.8.1/plasma-dialer-6.8.1.tar.xz",
+    "hash": "sha256-nImbBGZc4GkmO86GBZbHua3bhfRq3dW5CoWkEtP9iLE="
   },
   "plasma-disks": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/plasma/6.8.0/plasma-disks-6.8.0.tar.xz",
-    "hash": "sha256-A/bgLdwwSwrudMpCrmA5qA+6USEQOaVcg5YyBByYzNM="
+    "version": "6.8.1",
+    "url": "mirror://kde/stable/plasma/6.8.1/plasma-disks-6.8.1.tar.xz",
+    "hash": "sha256-tKrwxKeo4jAFi4cGUrc8AWRR9skC/xnRfvXW5WrAhoc="
   },
   "plasma-firewall": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/plasma/6.8.0/plasma-firewall-6.8.0.tar.xz",
-    "hash": "sha256-c0xOAIwCBAX8iJ0+TdBWyjftWnu+5TxiZUTH9OkIkDA="
+    "version": "6.8.1",
+    "url": "mirror://kde/stable/plasma/6.8.1/plasma-firewall-6.8.1.tar.xz",
+    "hash": "sha256-6953CaXfbNHbIMV6UDIDtw053LC9v14qn7Rt89SuPF8="
   },
   "plasma-integration": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/plasma/6.8.0/plasma-integration-6.8.0.tar.xz",
-    "hash": "sha256-EhsLyIBZ9hxFQV2rEu/70kWltbub6IVmA/NSw/k6mts="
+    "version": "6.8.1",
+    "url": "mirror://kde/stable/plasma/6.8.1/plasma-integration-6.8.1.tar.xz",
+    "hash": "sha256-zXPp6KmXEB2p5XIFmkMPyylroO9q2+8rK9hjzxJjmwE="
   },
   "plasma-keyboard": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/plasma/6.8.0/plasma-keyboard-6.8.0.tar.xz",
-    "hash": "sha256-e9FP5byTC4nKBhw0+rRM4VY4p8h0ZqpFsbq54NUEPGo="
+    "version": "6.8.1",
+    "url": "mirror://kde/stable/plasma/6.8.1/plasma-keyboard-6.8.1.tar.xz",
+    "hash": "sha256-Wh7NPpc3svXS7M1tQOa5DYSZBblxlawRtyyWHI+CRwA="
   },
   "plasma-login-manager": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/plasma/6.8.0/plasma-login-manager-6.8.0.tar.xz",
-    "hash": "sha256-aegp9J/fQKagIMfV2GA+tQoc12/riMdwzwYR94ydmBg="
+    "version": "6.8.1",
+    "url": "mirror://kde/stable/plasma/6.8.1/plasma-login-manager-6.8.1.tar.xz",
+    "hash": "sha256-ySKBRtJoeKLSNq5vw0YOByLPTWK/ht33rh1QEcjX19c="
   },
   "plasma-mobile": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/plasma/6.8.0/plasma-mobile-6.8.0.tar.xz",
-    "hash": "sha256-gyNSWkDI56P7+fsAK8llViftU80wI5H77l1UPbTzkK8="
+    "version": "6.8.1",
+    "url": "mirror://kde/stable/plasma/6.8.1/plasma-mobile-6.8.1.tar.xz",
+    "hash": "sha256-mz+vVrnBw/GgP0qBcoVcMw8UdIWNmU9FbaY17bEdXus="
   },
   "plasma-nano": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/plasma/6.8.0/plasma-nano-6.8.0.tar.xz",
-    "hash": "sha256-i0qOPQcYS/I5mRJ0oBnI5PA+79s3RoTTnwQ4J+vMrlg="
+    "version": "6.8.1",
+    "url": "mirror://kde/stable/plasma/6.8.1/plasma-nano-6.8.1.tar.xz",
+    "hash": "sha256-3IYNfgcEBQHqx+GTZb4WzsnwVjCLFEBAUhO7wUwyuuI="
   },
   "plasma-nm": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/plasma/6.8.0/plasma-nm-6.8.0.tar.xz",
-    "hash": "sha256-Wn+a6UkgV55eruYBMjulcj98xjheGJrlcdxsklIRcow="
+    "version": "6.8.1",
+    "url": "mirror://kde/stable/plasma/6.8.1/plasma-nm-6.8.1.tar.xz",
+    "hash": "sha256-HMal/7NdjxG+L/To9MVY3gdBAIif7LAEwH7reMoWmkw="
   },
   "plasma-pa": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/plasma/6.8.0/plasma-pa-6.8.0.tar.xz",
-    "hash": "sha256-7xWm0LL/l7E72C82ll6NJlpEOOm2hVR2dP+nLiFgzKQ="
+    "version": "6.8.1",
+    "url": "mirror://kde/stable/plasma/6.8.1/plasma-pa-6.8.1.tar.xz",
+    "hash": "sha256-9IC+/tPz0RwTJnOgI3k9nkP6z+AMJkTJ9jjFj+qPfWY="
   },
   "plasma-sdk": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/plasma/6.8.0/plasma-sdk-6.8.0.tar.xz",
-    "hash": "sha256-3IqgmXqhjU18inFKM6bkzPqEHGYiwFEUoH4/nZTOzvU="
+    "version": "6.8.1",
+    "url": "mirror://kde/stable/plasma/6.8.1/plasma-sdk-6.8.1.tar.xz",
+    "hash": "sha256-UvCq/0s2x4ADAvxY6MFnHIhFa8yUSzq2VwBOLKMEuJU="
   },
   "plasma-setup": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/plasma/6.8.0/plasma-setup-6.8.0.tar.xz",
-    "hash": "sha256-5NAGFJefWt0NTCHc9HwWGW+ueDX7aAf9Vi6W7c1Aq+k="
+    "version": "6.8.1",
+    "url": "mirror://kde/stable/plasma/6.8.1/plasma-setup-6.8.1.tar.xz",
+    "hash": "sha256-WAh87PZR36TLtD+W36CGbN828j/CXIirlFdKV3+Q0ow="
   },
   "plasma-systemmonitor": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/plasma/6.8.0/plasma-systemmonitor-6.8.0.tar.xz",
-    "hash": "sha256-Pk1OkTZ7zmUdPmDOotnb0lrcRlOUWzK/zawJT/Ax0sc="
+    "version": "6.8.1",
+    "url": "mirror://kde/stable/plasma/6.8.1/plasma-systemmonitor-6.8.1.tar.xz",
+    "hash": "sha256-P2cY/i7HqHO+4EWil1aCz0iLgUhApVHjH3H57fVEhqA="
   },
   "plasma-thunderbolt": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/plasma/6.8.0/plasma-thunderbolt-6.8.0.tar.xz",
-    "hash": "sha256-0NLJqwZlC073XcqVJRc0jru1emzA7tMmSO2wpn4J9Aw="
+    "version": "6.8.1",
+    "url": "mirror://kde/stable/plasma/6.8.1/plasma-thunderbolt-6.8.1.tar.xz",
+    "hash": "sha256-R/o9IljPKVJ8yjymeueW2yXhGhd0EHVSb0F4LMvAkuA="
   },
   "plasma-vault": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/plasma/6.8.0/plasma-vault-6.8.0.tar.xz",
-    "hash": "sha256-/OJohKV6suD2pt9KcNWnZCu0ejeH6mrJ1mFDyfuFE2I="
+    "version": "6.8.1",
+    "url": "mirror://kde/stable/plasma/6.8.1/plasma-vault-6.8.1.tar.xz",
+    "hash": "sha256-DaehXOIi01KzT5AcYzF3GlS+DS7PPBpTKkNzshLSb3Q="
   },
   "plasma-welcome": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/plasma/6.8.0/plasma-welcome-6.8.0.tar.xz",
-    "hash": "sha256-YAh6r1YCopcnfrihnB+pSdBERW3vGiAS0XJo3QTa9Do="
+    "version": "6.8.1",
+    "url": "mirror://kde/stable/plasma/6.8.1/plasma-welcome-6.8.1.tar.xz",
+    "hash": "sha256-STxNjIgQfePWS0LrPGsfeXhoIa4DbEU2U5jOTwkq5nE="
   },
   "plasma-workspace": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/plasma/6.8.0/plasma-workspace-6.8.0.tar.xz",
-    "hash": "sha256-AWd87eipRoGpa9DuGyEazdqkZ4z3uJqmcLlJvfaMGXM="
+    "version": "6.8.1",
+    "url": "mirror://kde/stable/plasma/6.8.1/plasma-workspace-6.8.1.tar.xz",
+    "hash": "sha256-4qu35bX8jVn+Np06tOp3bhBoSvD7GooydenfZO/5fSA="
   },
   "plasma-workspace-wallpapers": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/plasma/6.8.0/plasma-workspace-wallpapers-6.8.0.tar.xz",
-    "hash": "sha256-HAkCUE0cJ6uGysWqNU6+PCeX5EMCAFEdg/8e0xEc5mM="
+    "version": "6.8.1",
+    "url": "mirror://kde/stable/plasma/6.8.1/plasma-workspace-wallpapers-6.8.1.tar.xz",
+    "hash": "sha256-qa44mxLFuctE/bQFsTw6KstFiHnCM0PmyvUKIt7wK7A="
   },
   "plasma5support": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/plasma/6.8.0/plasma5support-6.8.0.tar.xz",
-    "hash": "sha256-CUo5WWIsy0raLNV32dbx8ybyw6OmYwZ12SGKowB3JCQ="
+    "version": "6.8.1",
+    "url": "mirror://kde/stable/plasma/6.8.1/plasma5support-6.8.1.tar.xz",
+    "hash": "sha256-uDR2C/UytfR5k4xVAJPSfvK3d4yrpuXj4IF5I0GtfFo="
   },
   "plymouth-kcm": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/plasma/6.8.0/plymouth-kcm-6.8.0.tar.xz",
-    "hash": "sha256-v2sgbTQIDLwfDOnffHmIQTT31+WodQRzTTl+uYIHJ/s="
+    "version": "6.8.1",
+    "url": "mirror://kde/stable/plasma/6.8.1/plymouth-kcm-6.8.1.tar.xz",
+    "hash": "sha256-WJu6OiJwB/7+TcEgqaiBVg+ur9or9myz4QtzSC4OZoY="
   },
   "polkit-kde-agent-1": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/plasma/6.8.0/polkit-kde-agent-1-6.8.0.tar.xz",
-    "hash": "sha256-giurGe+sJJ1xa23kQJdg/PvFzQbgYqMcI8kuQ9n8kFo="
+    "version": "6.8.1",
+    "url": "mirror://kde/stable/plasma/6.8.1/polkit-kde-agent-1-6.8.1.tar.xz",
+    "hash": "sha256-zkoxIotktLjnNf6R4TAKICxxLhMAr6hhGyAz6IC+iVo="
   },
   "powerdevil": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/plasma/6.8.0/powerdevil-6.8.0.tar.xz",
-    "hash": "sha256-ICe0Mzn67t0pyJUg77pU4cP0aQDSdbLUj8nGlXWx1X4="
+    "version": "6.8.1",
+    "url": "mirror://kde/stable/plasma/6.8.1/powerdevil-6.8.1.tar.xz",
+    "hash": "sha256-r8x4XryQZsspiOqeK9zTj6yZQ4Pkm1yy5k2z+qNgN0Q="
   },
   "print-manager": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/plasma/6.8.0/print-manager-6.8.0.tar.xz",
-    "hash": "sha256-Ax86w/o/1PQ4m7g5xQEoHOz2r8oJDXP7wykYkd8C9N0="
+    "version": "6.8.1",
+    "url": "mirror://kde/stable/plasma/6.8.1/print-manager-6.8.1.tar.xz",
+    "hash": "sha256-9CIb5CokDuwjxKZTpDPZfZvMqQnrZW6Q2/DHT6hsyls="
   },
   "qqc2-breeze-style": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/plasma/6.8.0/qqc2-breeze-style-6.8.0.tar.xz",
-    "hash": "sha256-6ShDFHNpg28+NI4m3VuTBzmhwTu2f5MOCjQ8ve0RhwU="
+    "version": "6.8.1",
+    "url": "mirror://kde/stable/plasma/6.8.1/qqc2-breeze-style-6.8.1.tar.xz",
+    "hash": "sha256-KEWvcyIzd7ORI/M3S81WrFO1Q4WzzAMutsctlsiorIA="
   },
   "sddm-kcm": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/plasma/6.8.0/sddm-kcm-6.8.0.tar.xz",
-    "hash": "sha256-NILpUJmJ8Nu4KK5NJ2H9JiKlm9K5jQpMqEKHvLhR0Zc="
+    "version": "6.8.1",
+    "url": "mirror://kde/stable/plasma/6.8.1/sddm-kcm-6.8.1.tar.xz",
+    "hash": "sha256-9n6SoAFDHU9NMacva85sIRaAT2FfsdeSfKW1HuqHL88="
   },
   "spacebar": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/plasma/6.8.0/spacebar-6.8.0.tar.xz",
-    "hash": "sha256-cYdLSPn8g45Pl87L56WwF6o+1g2bvkPzlY3M8wgd6X4="
+    "version": "6.8.1",
+    "url": "mirror://kde/stable/plasma/6.8.1/spacebar-6.8.1.tar.xz",
+    "hash": "sha256-sDGd5WPJnTFKkbXRjvQcuzORGjaJQkUJzBGt6JKhIPg="
   },
   "spectacle": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/plasma/6.8.0/spectacle-6.8.0.tar.xz",
-    "hash": "sha256-WPSyFBcCGwGfWnAbpoHj5R3R2XHHpo8Aa/suJN6MnpU="
+    "version": "6.8.1",
+    "url": "mirror://kde/stable/plasma/6.8.1/spectacle-6.8.1.tar.xz",
+    "hash": "sha256-Q3UazBY9OIeZoKCdv4Rt72Rw/RxoRt0oYxkrbhbqPBs="
   },
   "systemsettings": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/plasma/6.8.0/systemsettings-6.8.0.tar.xz",
-    "hash": "sha256-V7cvrNOiz1C9S6CqPnWfkeoY0d/AWeiszEQCP1S+uJ8="
+    "version": "6.8.1",
+    "url": "mirror://kde/stable/plasma/6.8.1/systemsettings-6.8.1.tar.xz",
+    "hash": "sha256-RsikJGM0tL04KgiscMpndPtyMPnmSoCFhbeVHqVeMIQ="
   },
   "union": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/plasma/6.8.0/union-6.8.0.tar.xz",
-    "hash": "sha256-1zQP/k4mnG7mdqzGyTuSiTKwbuJlSuPnuQS2mftGpGw="
+    "version": "6.8.1",
+    "url": "mirror://kde/stable/plasma/6.8.1/union-6.8.1.tar.xz",
+    "hash": "sha256-q+pBPHn+mlIzepuKUO6Pspvn7Ti9dk63VV1yTpmznwA="
   },
   "xdg-desktop-portal-kde": {
-    "version": "6.8.0",
-    "url": "mirror://kde/stable/plasma/6.8.0/xdg-desktop-portal-kde-6.8.0.tar.xz",
-    "hash": "sha256-uhiyhViLQn3Bbeoq7l4s0EBzSLggFZdRlxgh3WAE4DY="
+    "version": "6.8.1",
+    "url": "mirror://kde/stable/plasma/6.8.1/xdg-desktop-portal-kde-6.8.1.tar.xz",
+    "hash": "sha256-HrjWQZXzwHpa/sBQ1R4DG4BUJaVgwGFVLBE47igdvQU="
   }
 }
\ No newline at end of file
