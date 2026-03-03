From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages: Plasma 6.6.1 -> 6.6.2
Date: Tue, 03 Mar 2026 12:30:25 +0000
Message-ID: <496197.patch.1ee7f89b27bb@nixpkgs.nixlore.dev>
In-Reply-To: <496197@nixpkgs.nixlore.dev>
References: <496197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496197/commits/1ee7f89b27bbb03531b901bd5507e188b260bdcc
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/generated/sources/plasma.json | 438 ++++++++++++-------------
 1 file changed, 219 insertions(+), 219 deletions(-)

diff --git a/pkgs/kde/generated/sources/plasma.json b/pkgs/kde/generated/sources/plasma.json
index ac1eefc15d3d..ec732fdf9769 100644
--- a/pkgs/kde/generated/sources/plasma.json
+++ b/pkgs/kde/generated/sources/plasma.json
@@ -1,367 +1,367 @@
 {
   "aurorae": {
-    "version": "6.6.1",
-    "url": "mirror://kde/stable/plasma/6.6.1/aurorae-6.6.1.tar.xz",
-    "hash": "sha256-jX/DD0PPjZqjNvQJNf/7+9sjOe9jB/R0IiyxEBQH1N4="
+    "version": "6.6.2",
+    "url": "mirror://kde/stable/plasma/6.6.2/aurorae-6.6.2.tar.xz",
+    "hash": "sha256-AU0pNM2WCK8izrUDoBZg6lrbC07J1rF0js4WG7SwtCM="
   },
   "bluedevil": {
-    "version": "6.6.1",
-    "url": "mirror://kde/stable/plasma/6.6.1/bluedevil-6.6.1.tar.xz",
-    "hash": "sha256-wWBwfSa/58ZmH6WT1096WAQXeCw2TOxOFMoLxPVC/hs="
+    "version": "6.6.2",
+    "url": "mirror://kde/stable/plasma/6.6.2/bluedevil-6.6.2.tar.xz",
+    "hash": "sha256-AI3rYH8MUzvTyRA4iBEAuTy19KBiThPCM9Ht73JEjg8="
   },
   "breeze": {
-    "version": "6.6.1",
-    "url": "mirror://kde/stable/plasma/6.6.1/breeze-6.6.1.tar.xz",
-    "hash": "sha256-S8s5YqugdUDO+EYGPBZSqM5GOoh7R317rWZ+GLR7y8w="
+    "version": "6.6.2",
+    "url": "mirror://kde/stable/plasma/6.6.2/breeze-6.6.2.tar.xz",
+    "hash": "sha256-AZ0B8fAzmEzn6qLy+IIB/NVGgbnC3ZFNaWs9z24U+8E="
   },
   "breeze-grub": {
-    "version": "6.6.1",
-    "url": "mirror://kde/stable/plasma/6.6.1/breeze-grub-6.6.1.tar.xz",
-    "hash": "sha256-w4sukPrLO39IcCI+shr2aeb4foPuVD1YMFkCBe+V+6M="
+    "version": "6.6.2",
+    "url": "mirror://kde/stable/plasma/6.6.2/breeze-grub-6.6.2.tar.xz",
+    "hash": "sha256-i8WD+hsya51mI1DXUbanqpZUPZ6Gcv/KFUZfI1Epzh8="
   },
   "breeze-gtk": {
-    "version": "6.6.1",
-    "url": "mirror://kde/stable/plasma/6.6.1/breeze-gtk-6.6.1.tar.xz",
-    "hash": "sha256-Vw/4+Turr3byGS5tCxXVeFuCIVXCb0JrhAUDrC85OgM="
+    "version": "6.6.2",
+    "url": "mirror://kde/stable/plasma/6.6.2/breeze-gtk-6.6.2.tar.xz",
+    "hash": "sha256-2cvt9zUHvA5Op+lvKrpjLdg2jsYI/NEAn2eByUhc98w="
   },
   "breeze-plymouth": {
-    "version": "6.6.1",
-    "url": "mirror://kde/stable/plasma/6.6.1/breeze-plymouth-6.6.1.tar.xz",
-    "hash": "sha256-SdfNmRAUTBs/ImCxOpsP+01jSsqXC8N7TgXIFrpmYZ0="
+    "version": "6.6.2",
+    "url": "mirror://kde/stable/plasma/6.6.2/breeze-plymouth-6.6.2.tar.xz",
+    "hash": "sha256-Urvx8JtThufaBCWy6j/O3XWHZzcvbwzj8heJ/WKIzzk="
   },
   "discover": {
-    "version": "6.6.1",
-    "url": "mirror://kde/stable/plasma/6.6.1/discover-6.6.1.tar.xz",
-    "hash": "sha256-VPu76KY+IgTs3g3zmpzFAMwPwgLh4xdFL5caLRMpWDY="
+    "version": "6.6.2",
+    "url": "mirror://kde/stable/plasma/6.6.2/discover-6.6.2.tar.xz",
+    "hash": "sha256-FRD1OJ7nBd4lhKiw+lGpvJ/ZhvWXck7H5OLK8VrowLQ="
   },
   "drkonqi": {
-    "version": "6.6.1",
-    "url": "mirror://kde/stable/plasma/6.6.1/drkonqi-6.6.1.tar.xz",
-    "hash": "sha256-AZvv6hnGqNMf863KiGuVR7HBJVPzcCoj1XubX6Qf0zI="
+    "version": "6.6.2",
+    "url": "mirror://kde/stable/plasma/6.6.2/drkonqi-6.6.2.tar.xz",
+    "hash": "sha256-Z7VXh91NaqYsYJNtq7r1MKqvMfKtWxOX0c685xSxZkI="
   },
   "flatpak-kcm": {
-    "version": "6.6.1",
-    "url": "mirror://kde/stable/plasma/6.6.1/flatpak-kcm-6.6.1.tar.xz",
-    "hash": "sha256-R2Qv+mLmn33HlSnyY02zjbJoLKICiT6h6FrCHjRKZIY="
+    "version": "6.6.2",
+    "url": "mirror://kde/stable/plasma/6.6.2/flatpak-kcm-6.6.2.tar.xz",
+    "hash": "sha256-htT+ALcU2YZHsoBvj/HF26xBkTiw2BE3+SfE6axwSMQ="
   },
   "kactivitymanagerd": {
-    "version": "6.6.1",
-    "url": "mirror://kde/stable/plasma/6.6.1/kactivitymanagerd-6.6.1.tar.xz",
-    "hash": "sha256-vvaLS76zaw2o87W1kx177Fp/V/yJ6iH0bqCZyi/BRwU="
+    "version": "6.6.2",
+    "url": "mirror://kde/stable/plasma/6.6.2/kactivitymanagerd-6.6.2.tar.xz",
+    "hash": "sha256-FTXe+3ofGH4238QBaOpuiesGpuAee87gYXUEndlVkXg="
   },
   "kde-cli-tools": {
-    "version": "6.6.1",
-    "url": "mirror://kde/stable/plasma/6.6.1/kde-cli-tools-6.6.1.tar.xz",
-    "hash": "sha256-KIENC0QH0Kx1L5Qg7NhDry9VaHUfwccNEUYg8Flv3uw="
+    "version": "6.6.2",
+    "url": "mirror://kde/stable/plasma/6.6.2/kde-cli-tools-6.6.2.tar.xz",
+    "hash": "sha256-PJlQeuK3PgqdTNS2qDLMeLezx/11d8/AmS4Q8BaJLWA="
   },
   "kde-gtk-config": {
-    "version": "6.6.1",
-    "url": "mirror://kde/stable/plasma/6.6.1/kde-gtk-config-6.6.1.tar.xz",
-    "hash": "sha256-miMpCk7MVq167Ad35q0lQNAtZ05lGUtYI0T8irciv4c="
+    "version": "6.6.2",
+    "url": "mirror://kde/stable/plasma/6.6.2/kde-gtk-config-6.6.2.tar.xz",
+    "hash": "sha256-01GhHSYaMQDmJMgbqbzLnPc+OtIwW3T0XkxnosxCz3M="
   },
   "kdecoration": {
-    "version": "6.6.1",
-    "url": "mirror://kde/stable/plasma/6.6.1/kdecoration-6.6.1.tar.xz",
-    "hash": "sha256-Rrh0nAlIjV3cFksjdH4mYHkJLu+UXTACs0TwfDECbm8="
+    "version": "6.6.2",
+    "url": "mirror://kde/stable/plasma/6.6.2/kdecoration-6.6.2.tar.xz",
+    "hash": "sha256-5/dh7bB9Ma/q5sAT22QamAcncTfbLHEhtsM3R3c3QlA="
   },
   "kdeplasma-addons": {
-    "version": "6.6.1",
-    "url": "mirror://kde/stable/plasma/6.6.1/kdeplasma-addons-6.6.1.tar.xz",
-    "hash": "sha256-y+rXnwkN8azhT+k8wwuvMypZLbz44mDvIPglxsS8J34="
+    "version": "6.6.2",
+    "url": "mirror://kde/stable/plasma/6.6.2/kdeplasma-addons-6.6.2.tar.xz",
+    "hash": "sha256-BKY/uPoOFkQIzHN3z72v1o/ST5mySIaW7IXxwD+IaTA="
   },
   "kgamma": {
-    "version": "6.6.1",
-    "url": "mirror://kde/stable/plasma/6.6.1/kgamma-6.6.1.tar.xz",
-    "hash": "sha256-ojiFdbarkHaKczTP3gTxfxGwNvZTB0qTa0EpiFJnVMk="
+    "version": "6.6.2",
+    "url": "mirror://kde/stable/plasma/6.6.2/kgamma-6.6.2.tar.xz",
+    "hash": "sha256-KuUBfmFccDdQrx7Vf0I15Ndo1fx3BCzSj47pjgekiNU="
   },
   "kglobalacceld": {
-    "version": "6.6.1",
-    "url": "mirror://kde/stable/plasma/6.6.1/kglobalacceld-6.6.1.tar.xz",
-    "hash": "sha256-qoex0m2hlHwnBv+q3bIdTGC7XwXoIE2jRUEaE1WMdWs="
+    "version": "6.6.2",
+    "url": "mirror://kde/stable/plasma/6.6.2/kglobalacceld-6.6.2.tar.xz",
+    "hash": "sha256-UVRrucSNDciTpIqR3jXZ/0KT8PgvOmVWy70J5/J2K94="
   },
   "kinfocenter": {
-    "version": "6.6.1",
-    "url": "mirror://kde/stable/plasma/6.6.1/kinfocenter-6.6.1.tar.xz",
-    "hash": "sha256-Lc1X8jAO9kYQuHXXIARfIEhz3Kb/fDIXhXdjnkujR2M="
+    "version": "6.6.2",
+    "url": "mirror://kde/stable/plasma/6.6.2/kinfocenter-6.6.2.tar.xz",
+    "hash": "sha256-KQPzVvvwR3w9Gmz0Qx6q7NU0qsBXgxp/5H2cdVT+8P8="
   },
   "kmenuedit": {
-    "version": "6.6.1",
-    "url": "mirror://kde/stable/plasma/6.6.1/kmenuedit-6.6.1.tar.xz",
-    "hash": "sha256-ZzzKLK9ip5gt6Y/L0Q6Hn5/ruURNlBmPY4jfeK6p9fE="
+    "version": "6.6.2",
+    "url": "mirror://kde/stable/plasma/6.6.2/kmenuedit-6.6.2.tar.xz",
+    "hash": "sha256-cHnjyC4sB4gWCVytxj21IcPZw3cZB8+NpiBo42dOB2g="
   },
   "knighttime": {
-    "version": "6.6.1",
-    "url": "mirror://kde/stable/plasma/6.6.1/knighttime-6.6.1.tar.xz",
-    "hash": "sha256-46ZRVde9LXEwnB5U6QR/FetAcDDhvU25E0BrjFmGPTk="
+    "version": "6.6.2",
+    "url": "mirror://kde/stable/plasma/6.6.2/knighttime-6.6.2.tar.xz",
+    "hash": "sha256-pd9K+Mx73bluQ9dN3KXXXEWiSaSTxHbJjlu6OsoxDhw="
   },
   "kpipewire": {
-    "version": "6.6.1",
-    "url": "mirror://kde/stable/plasma/6.6.1/kpipewire-6.6.1.tar.xz",
-    "hash": "sha256-3vKbsyiMKoALGC6OS1CMNKvP+P8iImusu1al6sVRqrk="
+    "version": "6.6.2",
+    "url": "mirror://kde/stable/plasma/6.6.2/kpipewire-6.6.2.tar.xz",
+    "hash": "sha256-5qnx3oom7YPDdnV+qdt60vGSlMq6kxUetri3P2ZUoeA="
   },
   "krdp": {
-    "version": "6.6.1",
-    "url": "mirror://kde/stable/plasma/6.6.1/krdp-6.6.1.tar.xz",
-    "hash": "sha256-Z7qhpK9eMLfOG5xwZFIUor8L87g1GtyolPsSH1l6dVM="
+    "version": "6.6.2",
+    "url": "mirror://kde/stable/plasma/6.6.2/krdp-6.6.2.tar.xz",
+    "hash": "sha256-lbntWGk+S8W0qdmRrBrxvG0YSnJXl0RA/4ECeeVCGiw="
   },
   "kscreen": {
-    "version": "6.6.1",
-    "url": "mirror://kde/stable/plasma/6.6.1/kscreen-6.6.1.tar.xz",
-    "hash": "sha256-DoprGz22zK31si44udBgerdPkxaxCSDN/NmVBT4Zhds="
+    "version": "6.6.2",
+    "url": "mirror://kde/stable/plasma/6.6.2/kscreen-6.6.2.tar.xz",
+    "hash": "sha256-AVLeE1j2RHVSXmwOhU+otuz558XpowlGEBVqUkgsLEM="
   },
   "kscreenlocker": {
-    "version": "6.6.1",
-    "url": "mirror://kde/stable/plasma/6.6.1/kscreenlocker-6.6.1.tar.xz",
-    "hash": "sha256-/sq+uxQHLOb9bWfoKyfy2TtP8vETUkID52Volvk9KTw="
+    "version": "6.6.2",
+    "url": "mirror://kde/stable/plasma/6.6.2/kscreenlocker-6.6.2.tar.xz",
+    "hash": "sha256-zYOQerdTU5pu+HMDvjDwDPB4VcbWjBeRwI7g5gawVrY="
   },
   "ksshaskpass": {
-    "version": "6.6.1",
-    "url": "mirror://kde/stable/plasma/6.6.1/ksshaskpass-6.6.1.tar.xz",
-    "hash": "sha256-OdljnWw8xorOqkA+1b7o2g76sXzTRSzbL2/vJbJmZ4c="
+    "version": "6.6.2",
+    "url": "mirror://kde/stable/plasma/6.6.2/ksshaskpass-6.6.2.tar.xz",
+    "hash": "sha256-DvTRlkP6u17x4jxGhtapbTO17Y8l0WVNTIJUvPv/ImE="
   },
   "ksystemstats": {
-    "version": "6.6.1",
-    "url": "mirror://kde/stable/plasma/6.6.1/ksystemstats-6.6.1.tar.xz",
-    "hash": "sha256-sI20ksG3/5hMRfEr2qc5WZlpI5WNhcjp7dTJslVH/XM="
+    "version": "6.6.2",
+    "url": "mirror://kde/stable/plasma/6.6.2/ksystemstats-6.6.2.tar.xz",
+    "hash": "sha256-zsEH7e7npxWjWPuAH4mzSw+OVCKl3RvZk4VRvy+O2jM="
   },
   "kwallet-pam": {
-    "version": "6.6.1",
-    "url": "mirror://kde/stable/plasma/6.6.1/kwallet-pam-6.6.1.tar.xz",
-    "hash": "sha256-MQ4PdoWSLSxa1OgR9dHwXOWDNOHsFyCbk5y0KftdSyc="
+    "version": "6.6.2",
+    "url": "mirror://kde/stable/plasma/6.6.2/kwallet-pam-6.6.2.tar.xz",
+    "hash": "sha256-OrMYuWzE2ke1/9dhDxQjFXLK+1YiqFIJWpRjtPnlCi4="
   },
   "kwayland": {
-    "version": "6.6.1",
-    "url": "mirror://kde/stable/plasma/6.6.1/kwayland-6.6.1.tar.xz",
-    "hash": "sha256-zCbgIqMJC6us0K6OwUbRvULfkeuMt2pAewcunN2DYBc="
+    "version": "6.6.2",
+    "url": "mirror://kde/stable/plasma/6.6.2/kwayland-6.6.2.tar.xz",
+    "hash": "sha256-80l9+0Fjobq0R+VGNApIWLqtb9Oc0ktE9CfA6W1lCKQ="
   },
   "kwayland-integration": {
-    "version": "6.6.1",
-    "url": "mirror://kde/stable/plasma/6.6.1/kwayland-integration-6.6.1.tar.xz",
-    "hash": "sha256-tzVkX+so+8jV9ScEapBJnnChsDGusaW+TFWpGXX8f3U="
+    "version": "6.6.2",
+    "url": "mirror://kde/stable/plasma/6.6.2/kwayland-integration-6.6.2.tar.xz",
+    "hash": "sha256-DID0uUa2exE+hjlvKMsU1tbWhan0wV07XaFZElRM6jM="
   },
   "kwin": {
-    "version": "6.6.1",
-    "url": "mirror://kde/stable/plasma/6.6.1/kwin-6.6.1.tar.xz",
-    "hash": "sha256-zDwqgl3xpv5ApSlNwaX7C51h5CVciTVv3Wm2yzNGcOs="
+    "version": "6.6.2",
+    "url": "mirror://kde/stable/plasma/6.6.2/kwin-6.6.2.tar.xz",
+    "hash": "sha256-idt0JlnwyWFAujm0BTrefhwgZg5+uCwYtaaMFvkzVug="
   },
   "kwin-x11": {
-    "version": "6.6.1",
-    "url": "mirror://kde/stable/plasma/6.6.1/kwin-x11-6.6.1.tar.xz",
-    "hash": "sha256-MwTTMnfyDbHa7kqQ16/pXRMBwQNvjQSKdcYmEcPgHXI="
+    "version": "6.6.2",
+    "url": "mirror://kde/stable/plasma/6.6.2/kwin-x11-6.6.2.tar.xz",
+    "hash": "sha256-dU2ZM/ZMICDsYijKlEkUofHvmt715VqZQmyzwUlE8Hc="
   },
   "kwrited": {
-    "version": "6.6.1",
-    "url": "mirror://kde/stable/plasma/6.6.1/kwrited-6.6.1.tar.xz",
-    "hash": "sha256-pCcZpDR4VUjn/4b1I9667CjnORn+MpUbb/pCzg8xRZM="
+    "version": "6.6.2",
+    "url": "mirror://kde/stable/plasma/6.6.2/kwrited-6.6.2.tar.xz",
+    "hash": "sha256-S+E+NraFggiDXiG9o9f3BNmSGH/sTGPCHBpv4ngt4Rs="
   },
   "layer-shell-qt": {
-    "version": "6.6.1",
-    "url": "mirror://kde/stable/plasma/6.6.1/layer-shell-qt-6.6.1.tar.xz",
-    "hash": "sha256-YaQTwRP/gIpBZKd8B3udhDLW2Z+AmjCK8AF3LpsPiKc="
+    "version": "6.6.2",
+    "url": "mirror://kde/stable/plasma/6.6.2/layer-shell-qt-6.6.2.tar.xz",
+    "hash": "sha256-IvvB04lPkmuWz9Xco+v1ynzAsLuoa7ymSTkD4khi+Hc="
   },
   "libkscreen": {
-    "version": "6.6.1",
-    "url": "mirror://kde/stable/plasma/6.6.1/libkscreen-6.6.1.tar.xz",
-    "hash": "sha256-MIzn7NrYdgef9nhBfeKbjE4ug+HkBOREQhQdY/5encU="
+    "version": "6.6.2",
+    "url": "mirror://kde/stable/plasma/6.6.2/libkscreen-6.6.2.tar.xz",
+    "hash": "sha256-K8JHJo/bvqWErzP4pnyf0eiRq6HhdPJyxxpCoXh5Kdg="
   },
   "libksysguard": {
-    "version": "6.6.1",
-    "url": "mirror://kde/stable/plasma/6.6.1/libksysguard-6.6.1.tar.xz",
-    "hash": "sha256-Yz23KSLSx/ioblM87ewmlSEuYZgaiF8d8Hwu63L0MSw="
+    "version": "6.6.2",
+    "url": "mirror://kde/stable/plasma/6.6.2/libksysguard-6.6.2.tar.xz",
+    "hash": "sha256-n+M82Wuh45a+0BmoqDZPSkuHCJoT/ettXsR+ymIok2o="
   },
   "libplasma": {
-    "version": "6.6.1",
-    "url": "mirror://kde/stable/plasma/6.6.1/libplasma-6.6.1.tar.xz",
-    "hash": "sha256-KbZLAQfMkriOz/D0niskRbT3cJAwYUF8HJugXV9NIEg="
+    "version": "6.6.2",
+    "url": "mirror://kde/stable/plasma/6.6.2/libplasma-6.6.2.tar.xz",
+    "hash": "sha256-XmuIm84gGs99Rrv/GXDm+EpxH0SyB/4QOq83okTamUs="
   },
   "milou": {
-    "version": "6.6.1",
-    "url": "mirror://kde/stable/plasma/6.6.1/milou-6.6.1.tar.xz",
-    "hash": "sha256-M5tNIhaxB6EbCbYjxO1h27XpITWQeVtAK5HEjbWX3lE="
+    "version": "6.6.2",
+    "url": "mirror://kde/stable/plasma/6.6.2/milou-6.6.2.tar.xz",
+    "hash": "sha256-dI8lpyjQH7f2vMh1+sOkQUmPWSszq5vLJXLslzoQmBg="
   },
   "ocean-sound-theme": {
-    "version": "6.6.1",
-    "url": "mirror://kde/stable/plasma/6.6.1/ocean-sound-theme-6.6.1.tar.xz",
-    "hash": "sha256-r9Z7sS1h1gZkVGkAI/9WkuOZCvZV4nABZN81cb/oUKw="
+    "version": "6.6.2",
+    "url": "mirror://kde/stable/plasma/6.6.2/ocean-sound-theme-6.6.2.tar.xz",
+    "hash": "sha256-emxxwLumsOsMd0kH0IBFZWZuom8yHiYBcoS9NBqMxRU="
   },
   "oxygen": {
-    "version": "6.6.1",
-    "url": "mirror://kde/stable/plasma/6.6.1/oxygen-6.6.1.tar.xz",
-    "hash": "sha256-VBHfHa2dPAumbWScLudE++YvdvM88ghZyMbiMkZfNvM="
+    "version": "6.6.2",
+    "url": "mirror://kde/stable/plasma/6.6.2/oxygen-6.6.2.tar.xz",
+    "hash": "sha256-NbA2CxgCVzxOYz/wDShgSgXOSiy+tH1IneOQO03eYb0="
   },
   "oxygen-sounds": {
-    "version": "6.6.1",
-    "url": "mirror://kde/stable/plasma/6.6.1/oxygen-sounds-6.6.1.tar.xz",
-    "hash": "sha256-Q5sZSeNHfqXvl27w7h/oo6wTNleoLuao3P9fJg30Uso="
+    "version": "6.6.2",
+    "url": "mirror://kde/stable/plasma/6.6.2/oxygen-sounds-6.6.2.tar.xz",
+    "hash": "sha256-GcKINXSgNH4f7XYmp3BujdLtGmkycopmEGcG+prZDMg="
   },
   "plasma-activities": {
-    "version": "6.6.1",
-    "url": "mirror://kde/stable/plasma/6.6.1/plasma-activities-6.6.1.tar.xz",
-    "hash": "sha256-Z63DquMRPtPxU7DdynID9h6Q1fgFA4cclCwDj+su/yA="
+    "version": "6.6.2",
+    "url": "mirror://kde/stable/plasma/6.6.2/plasma-activities-6.6.2.tar.xz",
+    "hash": "sha256-ExWxFJe2gqGIGumcQNevQxdwRt2j//due1u8tZjZs+8="
   },
   "plasma-activities-stats": {
-    "version": "6.6.1",
-    "url": "mirror://kde/stable/plasma/6.6.1/plasma-activities-stats-6.6.1.tar.xz",
-    "hash": "sha256-ANEUg5UhklV3ARYwzHrYxtXaMVzBSYuS37RZcrYdQbQ="
+    "version": "6.6.2",
+    "url": "mirror://kde/stable/plasma/6.6.2/plasma-activities-stats-6.6.2.tar.xz",
+    "hash": "sha256-Q1teY1g4DdpZ+MbXLosPzyd8ALcVsXv1mg0/BAdv2BQ="
   },
   "plasma-browser-integration": {
-    "version": "6.6.1",
-    "url": "mirror://kde/stable/plasma/6.6.1/plasma-browser-integration-6.6.1.tar.xz",
-    "hash": "sha256-TfoLWN5s92nIzx1mTPyyqwU9FU7fsLrFsCyn0uLVTVY="
+    "version": "6.6.2",
+    "url": "mirror://kde/stable/plasma/6.6.2/plasma-browser-integration-6.6.2.tar.xz",
+    "hash": "sha256-bWUSkBWbxEimPWqsiyUCqjkkjoauxcOcN7yQJh5IkU4="
   },
   "plasma-desktop": {
-    "version": "6.6.1",
-    "url": "mirror://kde/stable/plasma/6.6.1/plasma-desktop-6.6.1.tar.xz",
-    "hash": "sha256-kPdPz612TtvUMlsF1UJWPd4qu8P9F/bRb+n7yaY5B2U="
+    "version": "6.6.2",
+    "url": "mirror://kde/stable/plasma/6.6.2/plasma-desktop-6.6.2.tar.xz",
+    "hash": "sha256-Gg9MV3hgCMgbzGSzrBu4HnWvvNtZHAr1Tgwj3TkNa2E="
   },
   "plasma-dialer": {
-    "version": "6.6.1",
-    "url": "mirror://kde/stable/plasma/6.6.1/plasma-dialer-6.6.1.tar.xz",
-    "hash": "sha256-R8gjdHpITvZmeAgFWSy+dAg1UaKBoa9R8FBoNrgD2Ng="
+    "version": "6.6.2",
+    "url": "mirror://kde/stable/plasma/6.6.2/plasma-dialer-6.6.2.tar.xz",
+    "hash": "sha256-H4e24E8Ib1q0EC+8Q9gf9m02JEqdFb0nZNbq+pbMHXQ="
   },
   "plasma-disks": {
-    "version": "6.6.1",
-    "url": "mirror://kde/stable/plasma/6.6.1/plasma-disks-6.6.1.tar.xz",
-    "hash": "sha256-lmOyisCH34oBSNg8vhU0X5z68A2Qd1h3ZWWzcSREles="
+    "version": "6.6.2",
+    "url": "mirror://kde/stable/plasma/6.6.2/plasma-disks-6.6.2.tar.xz",
+    "hash": "sha256-F1GFHPkkUAqCQL0HDYhp0/OTQdz7Pfw2XA13qsIKjcU="
   },
   "plasma-firewall": {
-    "version": "6.6.1",
-    "url": "mirror://kde/stable/plasma/6.6.1/plasma-firewall-6.6.1.tar.xz",
-    "hash": "sha256-M8/V3WnmjjhuLXNFT8d+HuaDAS/p1CITPi0QW9+b0pk="
+    "version": "6.6.2",
+    "url": "mirror://kde/stable/plasma/6.6.2/plasma-firewall-6.6.2.tar.xz",
+    "hash": "sha256-n/PRh4ebA/ObotWdiQKYQyefq5uO476jPJ+G5KJUTLk="
   },
   "plasma-integration": {
-    "version": "6.6.1",
-    "url": "mirror://kde/stable/plasma/6.6.1/plasma-integration-6.6.1.tar.xz",
-    "hash": "sha256-a7Lp33s7ux3txCgUBknUAmlMK1aVcV98yasxszymyjg="
+    "version": "6.6.2",
+    "url": "mirror://kde/stable/plasma/6.6.2/plasma-integration-6.6.2.tar.xz",
+    "hash": "sha256-zSHqby8Ic61It1AwK6SJvuqIQb+yPZVTXqg8IbaFVvA="
   },
   "plasma-keyboard": {
-    "version": "6.6.1",
-    "url": "mirror://kde/stable/plasma/6.6.1/plasma-keyboard-6.6.1.tar.xz",
-    "hash": "sha256-whNcGgf7a5qUxSZWBnoJoLpst0X2rABRS/E5SxlmbQI="
+    "version": "6.6.2",
+    "url": "mirror://kde/stable/plasma/6.6.2/plasma-keyboard-6.6.2.tar.xz",
+    "hash": "sha256-UAoo+M+Sr+XzjZqJ9zNEHHIgHTzkW5LxLDv8mBVbXLc="
   },
   "plasma-login-manager": {
-    "version": "6.6.1",
-    "url": "mirror://kde/stable/plasma/6.6.1/plasma-login-manager-6.6.1.tar.xz",
-    "hash": "sha256-r3+RETmorkzV4ygA+stBLz3dptvZ0Pono/TGpvmNbzk="
+    "version": "6.6.2",
+    "url": "mirror://kde/stable/plasma/6.6.2/plasma-login-manager-6.6.2.tar.xz",
+    "hash": "sha256-rbaidA5evDuxONVaWNQ+O/d0tEZAiJQnF6+KqVdwL14="
   },
   "plasma-mobile": {
-    "version": "6.6.1",
-    "url": "mirror://kde/stable/plasma/6.6.1/plasma-mobile-6.6.1.tar.xz",
-    "hash": "sha256-KlAK8DKXWP7XSvwbE5OnKQp7N0fDnmQBqgMoa6KAW0w="
+    "version": "6.6.2",
+    "url": "mirror://kde/stable/plasma/6.6.2/plasma-mobile-6.6.2.tar.xz",
+    "hash": "sha256-7Ume2R/fAvK6GK1WceV5Svc6xw9y/LRY+ch6zD9xOis="
   },
   "plasma-nano": {
-    "version": "6.6.1",
-    "url": "mirror://kde/stable/plasma/6.6.1/plasma-nano-6.6.1.tar.xz",
-    "hash": "sha256-2BXWQF5qCBwi3W8MMmU7cNqMl8WryljsCwnwMUrBV3Y="
+    "version": "6.6.2",
+    "url": "mirror://kde/stable/plasma/6.6.2/plasma-nano-6.6.2.tar.xz",
+    "hash": "sha256-EFN5cAoaGUZMcEo6eC6V1wVmDrWq4UiiaPjZZ1ugtwY="
   },
   "plasma-nm": {
-    "version": "6.6.1",
-    "url": "mirror://kde/stable/plasma/6.6.1/plasma-nm-6.6.1.tar.xz",
-    "hash": "sha256-cikb1wTaPJHd61i0NMsxMBOMofsg7uQhDiYxh3HghFc="
+    "version": "6.6.2",
+    "url": "mirror://kde/stable/plasma/6.6.2/plasma-nm-6.6.2.tar.xz",
+    "hash": "sha256-olg28eFZuF+8yHcoSuS/MJdKAruxlPVkQfM1XH5qvG8="
   },
   "plasma-pa": {
-    "version": "6.6.1",
-    "url": "mirror://kde/stable/plasma/6.6.1/plasma-pa-6.6.1.tar.xz",
-    "hash": "sha256-KBh6P296ZUhqmT3l1IaYOj0eOrTPmP+b/hH+zzCsHyE="
+    "version": "6.6.2",
+    "url": "mirror://kde/stable/plasma/6.6.2/plasma-pa-6.6.2.tar.xz",
+    "hash": "sha256-lFIlXLyl7stUX7F0F7Gr5kcRA/Dirqx+t8ACK8qhl1Q="
   },
   "plasma-sdk": {
-    "version": "6.6.1",
-    "url": "mirror://kde/stable/plasma/6.6.1/plasma-sdk-6.6.1.tar.xz",
-    "hash": "sha256-7Idn3aBLCnjfLsbhzU17vCCmhH4pa+hh1FRkHThEyXc="
+    "version": "6.6.2",
+    "url": "mirror://kde/stable/plasma/6.6.2/plasma-sdk-6.6.2.tar.xz",
+    "hash": "sha256-DiktJHAiLFdf2JTgA3Sqe96XnOqEnBOPpZpwLp8H6bE="
   },
   "plasma-setup": {
-    "version": "6.6.1",
-    "url": "mirror://kde/stable/plasma/6.6.1/plasma-setup-6.6.1.tar.xz",
-    "hash": "sha256-EUurgZWA1OLwt8C+w4w85miBTT4A0sFG5LdwOnOdymE="
+    "version": "6.6.2",
+    "url": "mirror://kde/stable/plasma/6.6.2/plasma-setup-6.6.2.tar.xz",
+    "hash": "sha256-sTc40iTdK6G2SDzEzAjJ7yybLUy7qu7NcMJB6kWRbcc="
   },
   "plasma-systemmonitor": {
-    "version": "6.6.1",
-    "url": "mirror://kde/stable/plasma/6.6.1/plasma-systemmonitor-6.6.1.tar.xz",
-    "hash": "sha256-xahLr3+po2gXWGW39YQayGByOZV83ZS3yeh0iU9F7A0="
+    "version": "6.6.2",
+    "url": "mirror://kde/stable/plasma/6.6.2/plasma-systemmonitor-6.6.2.tar.xz",
+    "hash": "sha256-7ZLmSo8MV5en2xT7KOfLktLnP3KIitNOQZp3fpBgNjI="
   },
   "plasma-thunderbolt": {
-    "version": "6.6.1",
-    "url": "mirror://kde/stable/plasma/6.6.1/plasma-thunderbolt-6.6.1.tar.xz",
-    "hash": "sha256-VhAzoRJo0hn/6o3K9LdHYjLUWeMC9aTllSM1UASILYE="
+    "version": "6.6.2",
+    "url": "mirror://kde/stable/plasma/6.6.2/plasma-thunderbolt-6.6.2.tar.xz",
+    "hash": "sha256-AeO5qnx+aK25QfKbZL+YJ7AS2LLkdCiB4XdtnpeIeSQ="
   },
   "plasma-vault": {
-    "version": "6.6.1",
-    "url": "mirror://kde/stable/plasma/6.6.1/plasma-vault-6.6.1.tar.xz",
-    "hash": "sha256-fATLYM/qk3waj5s5xYgTa1DFe3XyLAbr+L+6LSXcGdA="
+    "version": "6.6.2",
+    "url": "mirror://kde/stable/plasma/6.6.2/plasma-vault-6.6.2.tar.xz",
+    "hash": "sha256-Jlxohyac96JUahU79wNFplZWwWmdFJ498SDSEOAjy9A="
   },
   "plasma-welcome": {
-    "version": "6.6.1",
-    "url": "mirror://kde/stable/plasma/6.6.1/plasma-welcome-6.6.1.tar.xz",
-    "hash": "sha256-c5WVd9dO+HNYE5ZneUuEZzp8SVq31AVF9U4evy9XYII="
+    "version": "6.6.2",
+    "url": "mirror://kde/stable/plasma/6.6.2/plasma-welcome-6.6.2.tar.xz",
+    "hash": "sha256-U93mRKVHiHE8zzPB6BYmRdhj21IT5EAirtfzkVBX8ug="
   },
   "plasma-workspace": {
-    "version": "6.6.1",
-    "url": "mirror://kde/stable/plasma/6.6.1/plasma-workspace-6.6.1.tar.xz",
-    "hash": "sha256-yMNEvTyEJzHP1d8ccX225FEyndMrmDcX1/+avf80NO0="
+    "version": "6.6.2",
+    "url": "mirror://kde/stable/plasma/6.6.2/plasma-workspace-6.6.2.tar.xz",
+    "hash": "sha256-JjAiNFQq4sgoZyeJWZfI4iZS6Q6S/rtg486XUZTgys0="
   },
   "plasma-workspace-wallpapers": {
-    "version": "6.6.1",
-    "url": "mirror://kde/stable/plasma/6.6.1/plasma-workspace-wallpapers-6.6.1.tar.xz",
-    "hash": "sha256-YPuRUi6jJJ+yhVWcQAO8zvPQHlYbl3v6le5rpAvEJps="
+    "version": "6.6.2",
+    "url": "mirror://kde/stable/plasma/6.6.2/plasma-workspace-wallpapers-6.6.2.tar.xz",
+    "hash": "sha256-xCSC+oTDJbzwM9sPjZoBxUp7FpfF1tXMMHil2BSlwk0="
   },
   "plasma5support": {
-    "version": "6.6.1",
-    "url": "mirror://kde/stable/plasma/6.6.1/plasma5support-6.6.1.tar.xz",
-    "hash": "sha256-r5Iph67gpsG9Am6LNDDR6xUK74MG5MpofhO4vNXiXO8="
+    "version": "6.6.2",
+    "url": "mirror://kde/stable/plasma/6.6.2/plasma5support-6.6.2.tar.xz",
+    "hash": "sha256-Nv6c+pdE4TK0ZehiVMZN4h1rVAd06x5Miz4lVMSi/54="
   },
   "plymouth-kcm": {
-    "version": "6.6.1",
-    "url": "mirror://kde/stable/plasma/6.6.1/plymouth-kcm-6.6.1.tar.xz",
-    "hash": "sha256-QuO3NX2kT48vYq1W/GN1//ovVG6MA8ke3xIj8VW2qJ8="
+    "version": "6.6.2",
+    "url": "mirror://kde/stable/plasma/6.6.2/plymouth-kcm-6.6.2.tar.xz",
+    "hash": "sha256-6e2nV6wR+GoLmrQpr+FeFteadDaKXxKe1/x6ITk8NxA="
   },
   "polkit-kde-agent-1": {
-    "version": "6.6.1",
-    "url": "mirror://kde/stable/plasma/6.6.1/polkit-kde-agent-1-6.6.1.tar.xz",
-    "hash": "sha256-oDzVsTB3+es2Y2Tbnk9sD4Kr49GQU7XmTN5J5qjidfo="
+    "version": "6.6.2",
+    "url": "mirror://kde/stable/plasma/6.6.2/polkit-kde-agent-1-6.6.2.tar.xz",
+    "hash": "sha256-Jlnw4oguCwE7MMqeI+P2kGKZjzWIFefTc2/DX0/NuBI="
   },
   "powerdevil": {
-    "version": "6.6.1",
-    "url": "mirror://kde/stable/plasma/6.6.1/powerdevil-6.6.1.tar.xz",
-    "hash": "sha256-GHKWCWEpVvtR9BwTyor9RvoeRq3hGEQz0x5XaGZjBAM="
+    "version": "6.6.2",
+    "url": "mirror://kde/stable/plasma/6.6.2/powerdevil-6.6.2.tar.xz",
+    "hash": "sha256-bQhYqE94PDEUR/SHB4lp+bZQCXM5EhLq/05swP7JnKA="
   },
   "print-manager": {
-    "version": "6.6.1",
-    "url": "mirror://kde/stable/plasma/6.6.1/print-manager-6.6.1.tar.xz",
-    "hash": "sha256-LMS+MwFYg7GK7zHqozqFj4Yn+2m9SRjZd8vBZYDFA9A="
+    "version": "6.6.2",
+    "url": "mirror://kde/stable/plasma/6.6.2/print-manager-6.6.2.tar.xz",
+    "hash": "sha256-8GTgM5cX8eqr4qXb3j0WZcMsHzrMuNzxE04Jz1DpAkg="
   },
   "qqc2-breeze-style": {
-    "version": "6.6.1",
-    "url": "mirror://kde/stable/plasma/6.6.1/qqc2-breeze-style-6.6.1.tar.xz",
-    "hash": "sha256-FeJY14SReqJ8fcEVXadfuqlMmjRXBbyTT83w5eBFahM="
+    "version": "6.6.2",
+    "url": "mirror://kde/stable/plasma/6.6.2/qqc2-breeze-style-6.6.2.tar.xz",
+    "hash": "sha256-TEG592npGbs9l4k3+boT7+cieFw+RNjOfnUtNA4kX7A="
   },
   "sddm-kcm": {
-    "version": "6.6.1",
-    "url": "mirror://kde/stable/plasma/6.6.1/sddm-kcm-6.6.1.tar.xz",
-    "hash": "sha256-3nisFmz1o0eEzR1HTXgEK/TnajxXnIfqDIMatc/Rm7g="
+    "version": "6.6.2",
+    "url": "mirror://kde/stable/plasma/6.6.2/sddm-kcm-6.6.2.tar.xz",
+    "hash": "sha256-1USRDZw1MY+dXctUy+IRLlc1KP3MARAb8XNS/i20M6c="
   },
   "spacebar": {
-    "version": "6.6.1",
-    "url": "mirror://kde/stable/plasma/6.6.1/spacebar-6.6.1.tar.xz",
-    "hash": "sha256-nyC1vKHRDWAmG9zEUJvUHHBDbKGoKoTWP3E9XeR9LH8="
+    "version": "6.6.2",
+    "url": "mirror://kde/stable/plasma/6.6.2/spacebar-6.6.2.tar.xz",
+    "hash": "sha256-hh9occ00uqrxROovEBhcZiZE6u1RAAVGkodGglMFksw="
   },
   "spectacle": {
-    "version": "6.6.1",
-    "url": "mirror://kde/stable/plasma/6.6.1/spectacle-6.6.1.tar.xz",
-    "hash": "sha256-auAzSC8g/oR2EO9OK++B6rK0g9f18jDFzfhzJzaV668="
+    "version": "6.6.2",
+    "url": "mirror://kde/stable/plasma/6.6.2/spectacle-6.6.2.tar.xz",
+    "hash": "sha256-Qu/DF2VsdgpFkYcX7dhsNn1RWkiDz9nP7INkWfuIQ50="
   },
   "systemsettings": {
-    "version": "6.6.1",
-    "url": "mirror://kde/stable/plasma/6.6.1/systemsettings-6.6.1.tar.xz",
-    "hash": "sha256-Yf2Fd1Xb2v6Axq+6q5iXT2QBwjRu0K/jhVAJ5d5ADig="
+    "version": "6.6.2",
+    "url": "mirror://kde/stable/plasma/6.6.2/systemsettings-6.6.2.tar.xz",
+    "hash": "sha256-NpE3J/sZAvxEOhK0lRqKSRTNE1p8bL0Jtdq714Kk/6E="
   },
   "wacomtablet": {
-    "version": "6.6.1",
-    "url": "mirror://kde/stable/plasma/6.6.1/wacomtablet-6.6.1.tar.xz",
-    "hash": "sha256-WotpF9R/Jc8blW1tKNXupwn7Tll+TnWmVdsO8oo6CEc="
+    "version": "6.6.2",
+    "url": "mirror://kde/stable/plasma/6.6.2/wacomtablet-6.6.2.tar.xz",
+    "hash": "sha256-7lAJ1MRnh/MkVNtP97FJ+e5cMaVQLblfeLiQ3B+hDXo="
   },
   "xdg-desktop-portal-kde": {
-    "version": "6.6.1",
-    "url": "mirror://kde/stable/plasma/6.6.1/xdg-desktop-portal-kde-6.6.1.tar.xz",
-    "hash": "sha256-UxjWPddIoIYvjdmPPWbKGwsQ4+uYlrAANCMd/QpBryo="
+    "version": "6.6.2",
+    "url": "mirror://kde/stable/plasma/6.6.2/xdg-desktop-portal-kde-6.6.2.tar.xz",
+    "hash": "sha256-Ym81uqXlTSQnQtphskKKfXHCpS1FoDUkyOEAHqN7l8o="
   }
 }
\ No newline at end of file
