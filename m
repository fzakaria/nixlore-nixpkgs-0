From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages: Plasma 6.6.2 -> 6.6.3
Date: Tue, 17 Mar 2026 16:22:18 +0000
Message-ID: <500761.patch.5b33be14276a@nixpkgs.nixlore.dev>
In-Reply-To: <500761@nixpkgs.nixlore.dev>
References: <500761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500761/commits/5b33be14276a5cfbdc5eaf7bcc4ea5848ace5706
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/generated/sources/plasma.json | 438 ++++++++++++-------------
 1 file changed, 219 insertions(+), 219 deletions(-)

diff --git a/pkgs/kde/generated/sources/plasma.json b/pkgs/kde/generated/sources/plasma.json
index ec732fdf9769..b5493ed8317f 100644
--- a/pkgs/kde/generated/sources/plasma.json
+++ b/pkgs/kde/generated/sources/plasma.json
@@ -1,367 +1,367 @@
 {
   "aurorae": {
-    "version": "6.6.2",
-    "url": "mirror://kde/stable/plasma/6.6.2/aurorae-6.6.2.tar.xz",
-    "hash": "sha256-AU0pNM2WCK8izrUDoBZg6lrbC07J1rF0js4WG7SwtCM="
+    "version": "6.6.3",
+    "url": "mirror://kde/stable/plasma/6.6.3/aurorae-6.6.3.tar.xz",
+    "hash": "sha256-Khlv6naYDyC1O72U9e96a17gi2i6ehpZF6eAt4nFfpE="
   },
   "bluedevil": {
-    "version": "6.6.2",
-    "url": "mirror://kde/stable/plasma/6.6.2/bluedevil-6.6.2.tar.xz",
-    "hash": "sha256-AI3rYH8MUzvTyRA4iBEAuTy19KBiThPCM9Ht73JEjg8="
+    "version": "6.6.3",
+    "url": "mirror://kde/stable/plasma/6.6.3/bluedevil-6.6.3.tar.xz",
+    "hash": "sha256-jYo2K38HQNugBhWczS+EwuMqEM8/Whr+O2nbBF7F81g="
   },
   "breeze": {
-    "version": "6.6.2",
-    "url": "mirror://kde/stable/plasma/6.6.2/breeze-6.6.2.tar.xz",
-    "hash": "sha256-AZ0B8fAzmEzn6qLy+IIB/NVGgbnC3ZFNaWs9z24U+8E="
+    "version": "6.6.3",
+    "url": "mirror://kde/stable/plasma/6.6.3/breeze-6.6.3.tar.xz",
+    "hash": "sha256-MYJvCUpEeHPCSwHGc5L5bwE1pATMIZxLlpORoi3dMd0="
   },
   "breeze-grub": {
-    "version": "6.6.2",
-    "url": "mirror://kde/stable/plasma/6.6.2/breeze-grub-6.6.2.tar.xz",
-    "hash": "sha256-i8WD+hsya51mI1DXUbanqpZUPZ6Gcv/KFUZfI1Epzh8="
+    "version": "6.6.3",
+    "url": "mirror://kde/stable/plasma/6.6.3/breeze-grub-6.6.3.tar.xz",
+    "hash": "sha256-jeiL2Ye3QdomRZJbz08HuEXyxoVgLKqO7vGE3FM2bSk="
   },
   "breeze-gtk": {
-    "version": "6.6.2",
-    "url": "mirror://kde/stable/plasma/6.6.2/breeze-gtk-6.6.2.tar.xz",
-    "hash": "sha256-2cvt9zUHvA5Op+lvKrpjLdg2jsYI/NEAn2eByUhc98w="
+    "version": "6.6.3",
+    "url": "mirror://kde/stable/plasma/6.6.3/breeze-gtk-6.6.3.tar.xz",
+    "hash": "sha256-MuLllH1dJsGuICD+ynkwLS7qVLzmVaZZbdNN9WVuXo0="
   },
   "breeze-plymouth": {
-    "version": "6.6.2",
-    "url": "mirror://kde/stable/plasma/6.6.2/breeze-plymouth-6.6.2.tar.xz",
-    "hash": "sha256-Urvx8JtThufaBCWy6j/O3XWHZzcvbwzj8heJ/WKIzzk="
+    "version": "6.6.3",
+    "url": "mirror://kde/stable/plasma/6.6.3/breeze-plymouth-6.6.3.tar.xz",
+    "hash": "sha256-TCgh1RkYWStA586eZdlDPYD63lF3p/VZ3052SvdcNgk="
   },
   "discover": {
-    "version": "6.6.2",
-    "url": "mirror://kde/stable/plasma/6.6.2/discover-6.6.2.tar.xz",
-    "hash": "sha256-FRD1OJ7nBd4lhKiw+lGpvJ/ZhvWXck7H5OLK8VrowLQ="
+    "version": "6.6.3",
+    "url": "mirror://kde/stable/plasma/6.6.3/discover-6.6.3.tar.xz",
+    "hash": "sha256-XTeRY3fSxirmMHRcAWDlAEyWsr1NRfxs7nE0tSSeYt0="
   },
   "drkonqi": {
-    "version": "6.6.2",
-    "url": "mirror://kde/stable/plasma/6.6.2/drkonqi-6.6.2.tar.xz",
-    "hash": "sha256-Z7VXh91NaqYsYJNtq7r1MKqvMfKtWxOX0c685xSxZkI="
+    "version": "6.6.3",
+    "url": "mirror://kde/stable/plasma/6.6.3/drkonqi-6.6.3.tar.xz",
+    "hash": "sha256-PsXgcdpW7FRaCqXs/vwEw1/jk00d3DPB70lA2E0sy3I="
   },
   "flatpak-kcm": {
-    "version": "6.6.2",
-    "url": "mirror://kde/stable/plasma/6.6.2/flatpak-kcm-6.6.2.tar.xz",
-    "hash": "sha256-htT+ALcU2YZHsoBvj/HF26xBkTiw2BE3+SfE6axwSMQ="
+    "version": "6.6.3",
+    "url": "mirror://kde/stable/plasma/6.6.3/flatpak-kcm-6.6.3.tar.xz",
+    "hash": "sha256-lGu3GK2uQ6WsdZgZntoIenTc7EzI147MRaq60sFqYYk="
   },
   "kactivitymanagerd": {
-    "version": "6.6.2",
-    "url": "mirror://kde/stable/plasma/6.6.2/kactivitymanagerd-6.6.2.tar.xz",
-    "hash": "sha256-FTXe+3ofGH4238QBaOpuiesGpuAee87gYXUEndlVkXg="
+    "version": "6.6.3",
+    "url": "mirror://kde/stable/plasma/6.6.3/kactivitymanagerd-6.6.3.tar.xz",
+    "hash": "sha256-hYvqccxkuyki7wbVwSW1rdrqLYwJW/PciHWiX1uMM0E="
   },
   "kde-cli-tools": {
-    "version": "6.6.2",
-    "url": "mirror://kde/stable/plasma/6.6.2/kde-cli-tools-6.6.2.tar.xz",
-    "hash": "sha256-PJlQeuK3PgqdTNS2qDLMeLezx/11d8/AmS4Q8BaJLWA="
+    "version": "6.6.3",
+    "url": "mirror://kde/stable/plasma/6.6.3/kde-cli-tools-6.6.3.tar.xz",
+    "hash": "sha256-tRKUpi0N07wCMqO5sDFEBXF6pQgfr6SERbXGaxiZ3vY="
   },
   "kde-gtk-config": {
-    "version": "6.6.2",
-    "url": "mirror://kde/stable/plasma/6.6.2/kde-gtk-config-6.6.2.tar.xz",
-    "hash": "sha256-01GhHSYaMQDmJMgbqbzLnPc+OtIwW3T0XkxnosxCz3M="
+    "version": "6.6.3",
+    "url": "mirror://kde/stable/plasma/6.6.3/kde-gtk-config-6.6.3.tar.xz",
+    "hash": "sha256-S1qIYgzqEcbCnjNkbgiTqyvIJcHWSAyD5gVyoVPjQQM="
   },
   "kdecoration": {
-    "version": "6.6.2",
-    "url": "mirror://kde/stable/plasma/6.6.2/kdecoration-6.6.2.tar.xz",
-    "hash": "sha256-5/dh7bB9Ma/q5sAT22QamAcncTfbLHEhtsM3R3c3QlA="
+    "version": "6.6.3",
+    "url": "mirror://kde/stable/plasma/6.6.3/kdecoration-6.6.3.tar.xz",
+    "hash": "sha256-B2DhgiNNebOmk9EpIChMm4ZMQ395fbzVJhiNdht94+k="
   },
   "kdeplasma-addons": {
-    "version": "6.6.2",
-    "url": "mirror://kde/stable/plasma/6.6.2/kdeplasma-addons-6.6.2.tar.xz",
-    "hash": "sha256-BKY/uPoOFkQIzHN3z72v1o/ST5mySIaW7IXxwD+IaTA="
+    "version": "6.6.3",
+    "url": "mirror://kde/stable/plasma/6.6.3/kdeplasma-addons-6.6.3.tar.xz",
+    "hash": "sha256-6cmepSg9cI/gYlfydzE/36GbzPr4FIKiilD84L//KUc="
   },
   "kgamma": {
-    "version": "6.6.2",
-    "url": "mirror://kde/stable/plasma/6.6.2/kgamma-6.6.2.tar.xz",
-    "hash": "sha256-KuUBfmFccDdQrx7Vf0I15Ndo1fx3BCzSj47pjgekiNU="
+    "version": "6.6.3",
+    "url": "mirror://kde/stable/plasma/6.6.3/kgamma-6.6.3.tar.xz",
+    "hash": "sha256-bBM3CALhRZXyTz/UdaUM0nE4+a9f6HPfMGuQ2e4pVtY="
   },
   "kglobalacceld": {
-    "version": "6.6.2",
-    "url": "mirror://kde/stable/plasma/6.6.2/kglobalacceld-6.6.2.tar.xz",
-    "hash": "sha256-UVRrucSNDciTpIqR3jXZ/0KT8PgvOmVWy70J5/J2K94="
+    "version": "6.6.3",
+    "url": "mirror://kde/stable/plasma/6.6.3/kglobalacceld-6.6.3.tar.xz",
+    "hash": "sha256-vLXUMUbfAW/laEAZElON6McOAcTm2nh0Dm8hgaiynqc="
   },
   "kinfocenter": {
-    "version": "6.6.2",
-    "url": "mirror://kde/stable/plasma/6.6.2/kinfocenter-6.6.2.tar.xz",
-    "hash": "sha256-KQPzVvvwR3w9Gmz0Qx6q7NU0qsBXgxp/5H2cdVT+8P8="
+    "version": "6.6.3",
+    "url": "mirror://kde/stable/plasma/6.6.3/kinfocenter-6.6.3.tar.xz",
+    "hash": "sha256-YQxHO99VSXEFoo5c6mdAFEbYPRvRuX7VbE4Hvn2gyBM="
   },
   "kmenuedit": {
-    "version": "6.6.2",
-    "url": "mirror://kde/stable/plasma/6.6.2/kmenuedit-6.6.2.tar.xz",
-    "hash": "sha256-cHnjyC4sB4gWCVytxj21IcPZw3cZB8+NpiBo42dOB2g="
+    "version": "6.6.3",
+    "url": "mirror://kde/stable/plasma/6.6.3/kmenuedit-6.6.3.tar.xz",
+    "hash": "sha256-YDClIgSlRkI/+sgDZZqH3O02UNwSHWeYyu/7MUPD3EM="
   },
   "knighttime": {
-    "version": "6.6.2",
-    "url": "mirror://kde/stable/plasma/6.6.2/knighttime-6.6.2.tar.xz",
-    "hash": "sha256-pd9K+Mx73bluQ9dN3KXXXEWiSaSTxHbJjlu6OsoxDhw="
+    "version": "6.6.3",
+    "url": "mirror://kde/stable/plasma/6.6.3/knighttime-6.6.3.tar.xz",
+    "hash": "sha256-l/YS62yuDuOa01ebuRJNcBdRyD/QLNP17RIIlrExOiE="
   },
   "kpipewire": {
-    "version": "6.6.2",
-    "url": "mirror://kde/stable/plasma/6.6.2/kpipewire-6.6.2.tar.xz",
-    "hash": "sha256-5qnx3oom7YPDdnV+qdt60vGSlMq6kxUetri3P2ZUoeA="
+    "version": "6.6.3",
+    "url": "mirror://kde/stable/plasma/6.6.3/kpipewire-6.6.3.tar.xz",
+    "hash": "sha256-N1g5OtLf0yB0oxxwXYQNdCoHRzGYO0iZlYKfGGNtniE="
   },
   "krdp": {
-    "version": "6.6.2",
-    "url": "mirror://kde/stable/plasma/6.6.2/krdp-6.6.2.tar.xz",
-    "hash": "sha256-lbntWGk+S8W0qdmRrBrxvG0YSnJXl0RA/4ECeeVCGiw="
+    "version": "6.6.3",
+    "url": "mirror://kde/stable/plasma/6.6.3/krdp-6.6.3.tar.xz",
+    "hash": "sha256-rgMOCuTtemFzkuatUM2ZYm+m5ALuP8rv7DJ62/s39jA="
   },
   "kscreen": {
-    "version": "6.6.2",
-    "url": "mirror://kde/stable/plasma/6.6.2/kscreen-6.6.2.tar.xz",
-    "hash": "sha256-AVLeE1j2RHVSXmwOhU+otuz558XpowlGEBVqUkgsLEM="
+    "version": "6.6.3",
+    "url": "mirror://kde/stable/plasma/6.6.3/kscreen-6.6.3.tar.xz",
+    "hash": "sha256-RfKZkYLu+JmRgSz88IWzaNWAUtIcIqtGMlmYqlHbE9E="
   },
   "kscreenlocker": {
-    "version": "6.6.2",
-    "url": "mirror://kde/stable/plasma/6.6.2/kscreenlocker-6.6.2.tar.xz",
-    "hash": "sha256-zYOQerdTU5pu+HMDvjDwDPB4VcbWjBeRwI7g5gawVrY="
+    "version": "6.6.3",
+    "url": "mirror://kde/stable/plasma/6.6.3/kscreenlocker-6.6.3.tar.xz",
+    "hash": "sha256-9z15OU7N58h+dtTa93e/I8rowZWF8xZqwIqT41luIrM="
   },
   "ksshaskpass": {
-    "version": "6.6.2",
-    "url": "mirror://kde/stable/plasma/6.6.2/ksshaskpass-6.6.2.tar.xz",
-    "hash": "sha256-DvTRlkP6u17x4jxGhtapbTO17Y8l0WVNTIJUvPv/ImE="
+    "version": "6.6.3",
+    "url": "mirror://kde/stable/plasma/6.6.3/ksshaskpass-6.6.3.tar.xz",
+    "hash": "sha256-8Z+KE1q+cavrVbLQGm/fIHl35bb/dLqVoUm7MnFBGPw="
   },
   "ksystemstats": {
-    "version": "6.6.2",
-    "url": "mirror://kde/stable/plasma/6.6.2/ksystemstats-6.6.2.tar.xz",
-    "hash": "sha256-zsEH7e7npxWjWPuAH4mzSw+OVCKl3RvZk4VRvy+O2jM="
+    "version": "6.6.3",
+    "url": "mirror://kde/stable/plasma/6.6.3/ksystemstats-6.6.3.tar.xz",
+    "hash": "sha256-1wDWKKwDccnzcwyhHXvVKKsjShAHjozj13//R8+Oi6w="
   },
   "kwallet-pam": {
-    "version": "6.6.2",
-    "url": "mirror://kde/stable/plasma/6.6.2/kwallet-pam-6.6.2.tar.xz",
-    "hash": "sha256-OrMYuWzE2ke1/9dhDxQjFXLK+1YiqFIJWpRjtPnlCi4="
+    "version": "6.6.3",
+    "url": "mirror://kde/stable/plasma/6.6.3/kwallet-pam-6.6.3.tar.xz",
+    "hash": "sha256-lloAjYmmT4FhZzxqMsf3HChHPuJxSFZ0O5SazxgpbhY="
   },
   "kwayland": {
-    "version": "6.6.2",
-    "url": "mirror://kde/stable/plasma/6.6.2/kwayland-6.6.2.tar.xz",
-    "hash": "sha256-80l9+0Fjobq0R+VGNApIWLqtb9Oc0ktE9CfA6W1lCKQ="
+    "version": "6.6.3",
+    "url": "mirror://kde/stable/plasma/6.6.3/kwayland-6.6.3.tar.xz",
+    "hash": "sha256-VQKdAMQVtA4HekYVQWY/vKXJbmt04mGVD3SA7Fq7tVU="
   },
   "kwayland-integration": {
-    "version": "6.6.2",
-    "url": "mirror://kde/stable/plasma/6.6.2/kwayland-integration-6.6.2.tar.xz",
-    "hash": "sha256-DID0uUa2exE+hjlvKMsU1tbWhan0wV07XaFZElRM6jM="
+    "version": "6.6.3",
+    "url": "mirror://kde/stable/plasma/6.6.3/kwayland-integration-6.6.3.tar.xz",
+    "hash": "sha256-6kwUJKzfHUN76Ipv8+4u0FXmINobBd7BpTQEnREbMas="
   },
   "kwin": {
-    "version": "6.6.2",
-    "url": "mirror://kde/stable/plasma/6.6.2/kwin-6.6.2.tar.xz",
-    "hash": "sha256-idt0JlnwyWFAujm0BTrefhwgZg5+uCwYtaaMFvkzVug="
+    "version": "6.6.3",
+    "url": "mirror://kde/stable/plasma/6.6.3/kwin-6.6.3.tar.xz",
+    "hash": "sha256-YaLg8LGjTzizf4pKx/dxLJdex2P/TiTrsF7BGH5Fjg8="
   },
   "kwin-x11": {
-    "version": "6.6.2",
-    "url": "mirror://kde/stable/plasma/6.6.2/kwin-x11-6.6.2.tar.xz",
-    "hash": "sha256-dU2ZM/ZMICDsYijKlEkUofHvmt715VqZQmyzwUlE8Hc="
+    "version": "6.6.3",
+    "url": "mirror://kde/stable/plasma/6.6.3/kwin-x11-6.6.3.tar.xz",
+    "hash": "sha256-op/IADj6RgjNHJylZzTodLC6auZqZJSgeef3OP82zFM="
   },
   "kwrited": {
-    "version": "6.6.2",
-    "url": "mirror://kde/stable/plasma/6.6.2/kwrited-6.6.2.tar.xz",
-    "hash": "sha256-S+E+NraFggiDXiG9o9f3BNmSGH/sTGPCHBpv4ngt4Rs="
+    "version": "6.6.3",
+    "url": "mirror://kde/stable/plasma/6.6.3/kwrited-6.6.3.tar.xz",
+    "hash": "sha256-fSVFc94pMwvUfLMy3peoJODqI7yrxRbMkXuhaCOkDIA="
   },
   "layer-shell-qt": {
-    "version": "6.6.2",
-    "url": "mirror://kde/stable/plasma/6.6.2/layer-shell-qt-6.6.2.tar.xz",
-    "hash": "sha256-IvvB04lPkmuWz9Xco+v1ynzAsLuoa7ymSTkD4khi+Hc="
+    "version": "6.6.3",
+    "url": "mirror://kde/stable/plasma/6.6.3/layer-shell-qt-6.6.3.tar.xz",
+    "hash": "sha256-CSwC/3DlGj4vhtZX06J4ondFiyla2nTQi0R6BpXsm5o="
   },
   "libkscreen": {
-    "version": "6.6.2",
-    "url": "mirror://kde/stable/plasma/6.6.2/libkscreen-6.6.2.tar.xz",
-    "hash": "sha256-K8JHJo/bvqWErzP4pnyf0eiRq6HhdPJyxxpCoXh5Kdg="
+    "version": "6.6.3",
+    "url": "mirror://kde/stable/plasma/6.6.3/libkscreen-6.6.3.tar.xz",
+    "hash": "sha256-QIEQ/FNCqP4f9D8CZhPgta2U6SXoXBlaJOrBQudP0Xk="
   },
   "libksysguard": {
-    "version": "6.6.2",
-    "url": "mirror://kde/stable/plasma/6.6.2/libksysguard-6.6.2.tar.xz",
-    "hash": "sha256-n+M82Wuh45a+0BmoqDZPSkuHCJoT/ettXsR+ymIok2o="
+    "version": "6.6.3",
+    "url": "mirror://kde/stable/plasma/6.6.3/libksysguard-6.6.3.tar.xz",
+    "hash": "sha256-9AYSmaadyePPg8DlTBdHCNjcdIriCNMKBLJ0xVJYbb8="
   },
   "libplasma": {
-    "version": "6.6.2",
-    "url": "mirror://kde/stable/plasma/6.6.2/libplasma-6.6.2.tar.xz",
-    "hash": "sha256-XmuIm84gGs99Rrv/GXDm+EpxH0SyB/4QOq83okTamUs="
+    "version": "6.6.3",
+    "url": "mirror://kde/stable/plasma/6.6.3/libplasma-6.6.3.tar.xz",
+    "hash": "sha256-gVypn1Xmhyf/7ZCy0KF29iQKIlZFSxCJpafyZqWjd1w="
   },
   "milou": {
-    "version": "6.6.2",
-    "url": "mirror://kde/stable/plasma/6.6.2/milou-6.6.2.tar.xz",
-    "hash": "sha256-dI8lpyjQH7f2vMh1+sOkQUmPWSszq5vLJXLslzoQmBg="
+    "version": "6.6.3",
+    "url": "mirror://kde/stable/plasma/6.6.3/milou-6.6.3.tar.xz",
+    "hash": "sha256-kJg0zXxi3oMlWpcJDGhZA+1iRbUL6cFdKZcD2bgi+f0="
   },
   "ocean-sound-theme": {
-    "version": "6.6.2",
-    "url": "mirror://kde/stable/plasma/6.6.2/ocean-sound-theme-6.6.2.tar.xz",
-    "hash": "sha256-emxxwLumsOsMd0kH0IBFZWZuom8yHiYBcoS9NBqMxRU="
+    "version": "6.6.3",
+    "url": "mirror://kde/stable/plasma/6.6.3/ocean-sound-theme-6.6.3.tar.xz",
+    "hash": "sha256-qHlClDN5bmESBulK7XDFBmGKzpv0kqPy/513EIe2+Ag="
   },
   "oxygen": {
-    "version": "6.6.2",
-    "url": "mirror://kde/stable/plasma/6.6.2/oxygen-6.6.2.tar.xz",
-    "hash": "sha256-NbA2CxgCVzxOYz/wDShgSgXOSiy+tH1IneOQO03eYb0="
+    "version": "6.6.3",
+    "url": "mirror://kde/stable/plasma/6.6.3/oxygen-6.6.3.tar.xz",
+    "hash": "sha256-K2IBF0DyjbiXXON+1zP1FOgYD/5IQPgSdr2fmRTXB5w="
   },
   "oxygen-sounds": {
-    "version": "6.6.2",
-    "url": "mirror://kde/stable/plasma/6.6.2/oxygen-sounds-6.6.2.tar.xz",
-    "hash": "sha256-GcKINXSgNH4f7XYmp3BujdLtGmkycopmEGcG+prZDMg="
+    "version": "6.6.3",
+    "url": "mirror://kde/stable/plasma/6.6.3/oxygen-sounds-6.6.3.tar.xz",
+    "hash": "sha256-xTuVVX4xj3iybuW94RUngfYd/BpEEzbfoyzo3lruW+Q="
   },
   "plasma-activities": {
-    "version": "6.6.2",
-    "url": "mirror://kde/stable/plasma/6.6.2/plasma-activities-6.6.2.tar.xz",
-    "hash": "sha256-ExWxFJe2gqGIGumcQNevQxdwRt2j//due1u8tZjZs+8="
+    "version": "6.6.3",
+    "url": "mirror://kde/stable/plasma/6.6.3/plasma-activities-6.6.3.tar.xz",
+    "hash": "sha256-rBUSNjfqBnq2Rs3gkdachPwkdC/XMI5UGL+ZKYq5cXo="
   },
   "plasma-activities-stats": {
-    "version": "6.6.2",
-    "url": "mirror://kde/stable/plasma/6.6.2/plasma-activities-stats-6.6.2.tar.xz",
-    "hash": "sha256-Q1teY1g4DdpZ+MbXLosPzyd8ALcVsXv1mg0/BAdv2BQ="
+    "version": "6.6.3",
+    "url": "mirror://kde/stable/plasma/6.6.3/plasma-activities-stats-6.6.3.tar.xz",
+    "hash": "sha256-VmZ7Iw3FKJPD8IaA43pAPSKKUKagsGrQgReSJKfxbRY="
   },
   "plasma-browser-integration": {
-    "version": "6.6.2",
-    "url": "mirror://kde/stable/plasma/6.6.2/plasma-browser-integration-6.6.2.tar.xz",
-    "hash": "sha256-bWUSkBWbxEimPWqsiyUCqjkkjoauxcOcN7yQJh5IkU4="
+    "version": "6.6.3",
+    "url": "mirror://kde/stable/plasma/6.6.3/plasma-browser-integration-6.6.3.tar.xz",
+    "hash": "sha256-FN/Jk/19zXfkH4LThtKmAz5YjunO/+Ac4yp6E/U3IOQ="
   },
   "plasma-desktop": {
-    "version": "6.6.2",
-    "url": "mirror://kde/stable/plasma/6.6.2/plasma-desktop-6.6.2.tar.xz",
-    "hash": "sha256-Gg9MV3hgCMgbzGSzrBu4HnWvvNtZHAr1Tgwj3TkNa2E="
+    "version": "6.6.3",
+    "url": "mirror://kde/stable/plasma/6.6.3/plasma-desktop-6.6.3.tar.xz",
+    "hash": "sha256-xcAmu1pKKar3mpvAfneHPIUfYl71upTOC3F9pvGLGhg="
   },
   "plasma-dialer": {
-    "version": "6.6.2",
-    "url": "mirror://kde/stable/plasma/6.6.2/plasma-dialer-6.6.2.tar.xz",
-    "hash": "sha256-H4e24E8Ib1q0EC+8Q9gf9m02JEqdFb0nZNbq+pbMHXQ="
+    "version": "6.6.3",
+    "url": "mirror://kde/stable/plasma/6.6.3/plasma-dialer-6.6.3.tar.xz",
+    "hash": "sha256-X7ZLYzUQcOTtcdzKofexz3CBTl2oVxSb9uonTZHF2ps="
   },
   "plasma-disks": {
-    "version": "6.6.2",
-    "url": "mirror://kde/stable/plasma/6.6.2/plasma-disks-6.6.2.tar.xz",
-    "hash": "sha256-F1GFHPkkUAqCQL0HDYhp0/OTQdz7Pfw2XA13qsIKjcU="
+    "version": "6.6.3",
+    "url": "mirror://kde/stable/plasma/6.6.3/plasma-disks-6.6.3.tar.xz",
+    "hash": "sha256-fjDSwIE/ip4KA3QHaba04yxSqkPC5TwyFdJ80Bm48e0="
   },
   "plasma-firewall": {
-    "version": "6.6.2",
-    "url": "mirror://kde/stable/plasma/6.6.2/plasma-firewall-6.6.2.tar.xz",
-    "hash": "sha256-n/PRh4ebA/ObotWdiQKYQyefq5uO476jPJ+G5KJUTLk="
+    "version": "6.6.3",
+    "url": "mirror://kde/stable/plasma/6.6.3/plasma-firewall-6.6.3.tar.xz",
+    "hash": "sha256-3KmsJ997bbwo22lEDXzBwLkiV4FcWqNmRUC4l1ZsDog="
   },
   "plasma-integration": {
-    "version": "6.6.2",
-    "url": "mirror://kde/stable/plasma/6.6.2/plasma-integration-6.6.2.tar.xz",
-    "hash": "sha256-zSHqby8Ic61It1AwK6SJvuqIQb+yPZVTXqg8IbaFVvA="
+    "version": "6.6.3",
+    "url": "mirror://kde/stable/plasma/6.6.3/plasma-integration-6.6.3.tar.xz",
+    "hash": "sha256-MCxbypiMjbR2Nmmy27unV22Uczo8BEFwIT1lzzscMmE="
   },
   "plasma-keyboard": {
-    "version": "6.6.2",
-    "url": "mirror://kde/stable/plasma/6.6.2/plasma-keyboard-6.6.2.tar.xz",
-    "hash": "sha256-UAoo+M+Sr+XzjZqJ9zNEHHIgHTzkW5LxLDv8mBVbXLc="
+    "version": "6.6.3",
+    "url": "mirror://kde/stable/plasma/6.6.3/plasma-keyboard-6.6.3.tar.xz",
+    "hash": "sha256-/RC6/rE7EGVyDb+O4zQ1TwUJee3eyLKwJfdsbrGhGTw="
   },
   "plasma-login-manager": {
-    "version": "6.6.2",
-    "url": "mirror://kde/stable/plasma/6.6.2/plasma-login-manager-6.6.2.tar.xz",
-    "hash": "sha256-rbaidA5evDuxONVaWNQ+O/d0tEZAiJQnF6+KqVdwL14="
+    "version": "6.6.3",
+    "url": "mirror://kde/stable/plasma/6.6.3/plasma-login-manager-6.6.3.tar.xz",
+    "hash": "sha256-H8RMY4qxm/eZbODWCMtHUm8CPhguLXzathsElEisvWE="
   },
   "plasma-mobile": {
-    "version": "6.6.2",
-    "url": "mirror://kde/stable/plasma/6.6.2/plasma-mobile-6.6.2.tar.xz",
-    "hash": "sha256-7Ume2R/fAvK6GK1WceV5Svc6xw9y/LRY+ch6zD9xOis="
+    "version": "6.6.3",
+    "url": "mirror://kde/stable/plasma/6.6.3/plasma-mobile-6.6.3.tar.xz",
+    "hash": "sha256-mN1yYsmVcyh1pHXsuPYcUV2g5fRC52lwUHHZJn3YIpE="
   },
   "plasma-nano": {
-    "version": "6.6.2",
-    "url": "mirror://kde/stable/plasma/6.6.2/plasma-nano-6.6.2.tar.xz",
-    "hash": "sha256-EFN5cAoaGUZMcEo6eC6V1wVmDrWq4UiiaPjZZ1ugtwY="
+    "version": "6.6.3",
+    "url": "mirror://kde/stable/plasma/6.6.3/plasma-nano-6.6.3.tar.xz",
+    "hash": "sha256-+yyV2UdHrgCbnZFiFS1BecyTE2AzMuAfWAojtezY+zw="
   },
   "plasma-nm": {
-    "version": "6.6.2",
-    "url": "mirror://kde/stable/plasma/6.6.2/plasma-nm-6.6.2.tar.xz",
-    "hash": "sha256-olg28eFZuF+8yHcoSuS/MJdKAruxlPVkQfM1XH5qvG8="
+    "version": "6.6.3",
+    "url": "mirror://kde/stable/plasma/6.6.3/plasma-nm-6.6.3.tar.xz",
+    "hash": "sha256-gCN0ydmCfSJ8P19Ez7THp+P+BqWUTbrSn4YE/E4qlJc="
   },
   "plasma-pa": {
-    "version": "6.6.2",
-    "url": "mirror://kde/stable/plasma/6.6.2/plasma-pa-6.6.2.tar.xz",
-    "hash": "sha256-lFIlXLyl7stUX7F0F7Gr5kcRA/Dirqx+t8ACK8qhl1Q="
+    "version": "6.6.3",
+    "url": "mirror://kde/stable/plasma/6.6.3/plasma-pa-6.6.3.tar.xz",
+    "hash": "sha256-NUmpC6jDIVcPgb/Vc7jdmmPM0y+H1IRTRzOysMg4y0s="
   },
   "plasma-sdk": {
-    "version": "6.6.2",
-    "url": "mirror://kde/stable/plasma/6.6.2/plasma-sdk-6.6.2.tar.xz",
-    "hash": "sha256-DiktJHAiLFdf2JTgA3Sqe96XnOqEnBOPpZpwLp8H6bE="
+    "version": "6.6.3",
+    "url": "mirror://kde/stable/plasma/6.6.3/plasma-sdk-6.6.3.tar.xz",
+    "hash": "sha256-SVPvl4VolHmSquRJITAsjed2+iaeFkTqNmdy3czHLEI="
   },
   "plasma-setup": {
-    "version": "6.6.2",
-    "url": "mirror://kde/stable/plasma/6.6.2/plasma-setup-6.6.2.tar.xz",
-    "hash": "sha256-sTc40iTdK6G2SDzEzAjJ7yybLUy7qu7NcMJB6kWRbcc="
+    "version": "6.6.3",
+    "url": "mirror://kde/stable/plasma/6.6.3/plasma-setup-6.6.3.tar.xz",
+    "hash": "sha256-qnKajtycV29gsGQd17INXIGOgevDQWYVuz8+Vd0eB/A="
   },
   "plasma-systemmonitor": {
-    "version": "6.6.2",
-    "url": "mirror://kde/stable/plasma/6.6.2/plasma-systemmonitor-6.6.2.tar.xz",
-    "hash": "sha256-7ZLmSo8MV5en2xT7KOfLktLnP3KIitNOQZp3fpBgNjI="
+    "version": "6.6.3",
+    "url": "mirror://kde/stable/plasma/6.6.3/plasma-systemmonitor-6.6.3.tar.xz",
+    "hash": "sha256-QRvZGfqSa8bXtEZF9Ua9SLC4KuHz/peZmgVoq9cBnIU="
   },
   "plasma-thunderbolt": {
-    "version": "6.6.2",
-    "url": "mirror://kde/stable/plasma/6.6.2/plasma-thunderbolt-6.6.2.tar.xz",
-    "hash": "sha256-AeO5qnx+aK25QfKbZL+YJ7AS2LLkdCiB4XdtnpeIeSQ="
+    "version": "6.6.3",
+    "url": "mirror://kde/stable/plasma/6.6.3/plasma-thunderbolt-6.6.3.tar.xz",
+    "hash": "sha256-k4SdlQNvGNg9EYMgCYxqPeNETP3hu/5Fst0HbAG65QI="
   },
   "plasma-vault": {
-    "version": "6.6.2",
-    "url": "mirror://kde/stable/plasma/6.6.2/plasma-vault-6.6.2.tar.xz",
-    "hash": "sha256-Jlxohyac96JUahU79wNFplZWwWmdFJ498SDSEOAjy9A="
+    "version": "6.6.3",
+    "url": "mirror://kde/stable/plasma/6.6.3/plasma-vault-6.6.3.tar.xz",
+    "hash": "sha256-/13XwyyPKv1EZf7iUCZc0EElIhcIDzmDL3eT7amHm08="
   },
   "plasma-welcome": {
-    "version": "6.6.2",
-    "url": "mirror://kde/stable/plasma/6.6.2/plasma-welcome-6.6.2.tar.xz",
-    "hash": "sha256-U93mRKVHiHE8zzPB6BYmRdhj21IT5EAirtfzkVBX8ug="
+    "version": "6.6.3",
+    "url": "mirror://kde/stable/plasma/6.6.3/plasma-welcome-6.6.3.tar.xz",
+    "hash": "sha256-e4Wz6biwTSxG+AsrURe6fDuFP5Y8frooYqU5R5C0vNM="
   },
   "plasma-workspace": {
-    "version": "6.6.2",
-    "url": "mirror://kde/stable/plasma/6.6.2/plasma-workspace-6.6.2.tar.xz",
-    "hash": "sha256-JjAiNFQq4sgoZyeJWZfI4iZS6Q6S/rtg486XUZTgys0="
+    "version": "6.6.3",
+    "url": "mirror://kde/stable/plasma/6.6.3/plasma-workspace-6.6.3.tar.xz",
+    "hash": "sha256-GAAUZaAe4pKSo8N+YiBRBu6fefGKqkKullTRYKvxF5A="
   },
   "plasma-workspace-wallpapers": {
-    "version": "6.6.2",
-    "url": "mirror://kde/stable/plasma/6.6.2/plasma-workspace-wallpapers-6.6.2.tar.xz",
-    "hash": "sha256-xCSC+oTDJbzwM9sPjZoBxUp7FpfF1tXMMHil2BSlwk0="
+    "version": "6.6.3",
+    "url": "mirror://kde/stable/plasma/6.6.3/plasma-workspace-wallpapers-6.6.3.tar.xz",
+    "hash": "sha256-c4VK9xKXB6dfixMe39QsRAQQuPIZurthczFKIszpFd0="
   },
   "plasma5support": {
-    "version": "6.6.2",
-    "url": "mirror://kde/stable/plasma/6.6.2/plasma5support-6.6.2.tar.xz",
-    "hash": "sha256-Nv6c+pdE4TK0ZehiVMZN4h1rVAd06x5Miz4lVMSi/54="
+    "version": "6.6.3",
+    "url": "mirror://kde/stable/plasma/6.6.3/plasma5support-6.6.3.tar.xz",
+    "hash": "sha256-f3ZIJu+JZ5kOtC2jY2u/3SnIXjko7rkXuNj+1Ld/cww="
   },
   "plymouth-kcm": {
-    "version": "6.6.2",
-    "url": "mirror://kde/stable/plasma/6.6.2/plymouth-kcm-6.6.2.tar.xz",
-    "hash": "sha256-6e2nV6wR+GoLmrQpr+FeFteadDaKXxKe1/x6ITk8NxA="
+    "version": "6.6.3",
+    "url": "mirror://kde/stable/plasma/6.6.3/plymouth-kcm-6.6.3.tar.xz",
+    "hash": "sha256-l0jlD4vI3hNW79ZmW7ThTBxQl6W88DXPWikj8kS9eZE="
   },
   "polkit-kde-agent-1": {
-    "version": "6.6.2",
-    "url": "mirror://kde/stable/plasma/6.6.2/polkit-kde-agent-1-6.6.2.tar.xz",
-    "hash": "sha256-Jlnw4oguCwE7MMqeI+P2kGKZjzWIFefTc2/DX0/NuBI="
+    "version": "6.6.3",
+    "url": "mirror://kde/stable/plasma/6.6.3/polkit-kde-agent-1-6.6.3.tar.xz",
+    "hash": "sha256-MYlHHevgej93nvskep2xwVYYzXDzf8Ng54B49A1VB6Q="
   },
   "powerdevil": {
-    "version": "6.6.2",
-    "url": "mirror://kde/stable/plasma/6.6.2/powerdevil-6.6.2.tar.xz",
-    "hash": "sha256-bQhYqE94PDEUR/SHB4lp+bZQCXM5EhLq/05swP7JnKA="
+    "version": "6.6.3",
+    "url": "mirror://kde/stable/plasma/6.6.3/powerdevil-6.6.3.tar.xz",
+    "hash": "sha256-c+m4Xb+XkfzyLAHWezzwJOI/6hcEdvCf+P2RtANEgOk="
   },
   "print-manager": {
-    "version": "6.6.2",
-    "url": "mirror://kde/stable/plasma/6.6.2/print-manager-6.6.2.tar.xz",
-    "hash": "sha256-8GTgM5cX8eqr4qXb3j0WZcMsHzrMuNzxE04Jz1DpAkg="
+    "version": "6.6.3",
+    "url": "mirror://kde/stable/plasma/6.6.3/print-manager-6.6.3.tar.xz",
+    "hash": "sha256-aG/P9CjCvlcRTRTD50Ep8+NeTEV8vK03IZUVRzxbYhs="
   },
   "qqc2-breeze-style": {
-    "version": "6.6.2",
-    "url": "mirror://kde/stable/plasma/6.6.2/qqc2-breeze-style-6.6.2.tar.xz",
-    "hash": "sha256-TEG592npGbs9l4k3+boT7+cieFw+RNjOfnUtNA4kX7A="
+    "version": "6.6.3",
+    "url": "mirror://kde/stable/plasma/6.6.3/qqc2-breeze-style-6.6.3.tar.xz",
+    "hash": "sha256-vFhkcm/N8PPIHLvJeqTVMnzP3YamIbR1zlzT4q1sQ0g="
   },
   "sddm-kcm": {
-    "version": "6.6.2",
-    "url": "mirror://kde/stable/plasma/6.6.2/sddm-kcm-6.6.2.tar.xz",
-    "hash": "sha256-1USRDZw1MY+dXctUy+IRLlc1KP3MARAb8XNS/i20M6c="
+    "version": "6.6.3",
+    "url": "mirror://kde/stable/plasma/6.6.3/sddm-kcm-6.6.3.tar.xz",
+    "hash": "sha256-MOnIXLPxzC9xHtWUbkTv1a6lJYxYK72dDxB+VIQdqq8="
   },
   "spacebar": {
-    "version": "6.6.2",
-    "url": "mirror://kde/stable/plasma/6.6.2/spacebar-6.6.2.tar.xz",
-    "hash": "sha256-hh9occ00uqrxROovEBhcZiZE6u1RAAVGkodGglMFksw="
+    "version": "6.6.3",
+    "url": "mirror://kde/stable/plasma/6.6.3/spacebar-6.6.3.tar.xz",
+    "hash": "sha256-f4HKKPGp5jnokPkonzaawG1WvtAgYxkyvrrPosYoDtk="
   },
   "spectacle": {
-    "version": "6.6.2",
-    "url": "mirror://kde/stable/plasma/6.6.2/spectacle-6.6.2.tar.xz",
-    "hash": "sha256-Qu/DF2VsdgpFkYcX7dhsNn1RWkiDz9nP7INkWfuIQ50="
+    "version": "6.6.3",
+    "url": "mirror://kde/stable/plasma/6.6.3/spectacle-6.6.3.tar.xz",
+    "hash": "sha256-vs6v+uBhZ2IVWCInIIuKKenc4WiUgLqG527Ir6D+8T0="
   },
   "systemsettings": {
-    "version": "6.6.2",
-    "url": "mirror://kde/stable/plasma/6.6.2/systemsettings-6.6.2.tar.xz",
-    "hash": "sha256-NpE3J/sZAvxEOhK0lRqKSRTNE1p8bL0Jtdq714Kk/6E="
+    "version": "6.6.3",
+    "url": "mirror://kde/stable/plasma/6.6.3/systemsettings-6.6.3.tar.xz",
+    "hash": "sha256-mZdKGSLJ47POioR5lG5vSMKPLqhgo7h2PHv8NecS4VE="
   },
   "wacomtablet": {
-    "version": "6.6.2",
-    "url": "mirror://kde/stable/plasma/6.6.2/wacomtablet-6.6.2.tar.xz",
-    "hash": "sha256-7lAJ1MRnh/MkVNtP97FJ+e5cMaVQLblfeLiQ3B+hDXo="
+    "version": "6.6.3",
+    "url": "mirror://kde/stable/plasma/6.6.3/wacomtablet-6.6.3.tar.xz",
+    "hash": "sha256-dOnG2vqFJYyZMj3VM4ZTqJkDezM/WskcDfTEI0DqerM="
   },
   "xdg-desktop-portal-kde": {
-    "version": "6.6.2",
-    "url": "mirror://kde/stable/plasma/6.6.2/xdg-desktop-portal-kde-6.6.2.tar.xz",
-    "hash": "sha256-Ym81uqXlTSQnQtphskKKfXHCpS1FoDUkyOEAHqN7l8o="
+    "version": "6.6.3",
+    "url": "mirror://kde/stable/plasma/6.6.3/xdg-desktop-portal-kde-6.6.3.tar.xz",
+    "hash": "sha256-2bXDlZa0A55RfIoEu2wvquf3xNmYVXVv2vuUF/4/+/0="
   }
 }
\ No newline at end of file
