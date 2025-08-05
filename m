From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages: Plasma 6.4.3 -> 6.4.4
Date: Tue, 05 Aug 2025 19:32:25 +0000
Message-ID: <431246.patch.ee9c359b5aae@nixpkgs.nixlore.dev>
In-Reply-To: <431246@nixpkgs.nixlore.dev>
References: <431246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431246/commits/ee9c359b5aae154fbdbda28e243e51ca170f2bb3
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/generated/sources/plasma.json | 414 ++++++++++++-------------
 1 file changed, 207 insertions(+), 207 deletions(-)

diff --git a/pkgs/kde/generated/sources/plasma.json b/pkgs/kde/generated/sources/plasma.json
index 8b266ee27c9b..db61eb42a889 100644
--- a/pkgs/kde/generated/sources/plasma.json
+++ b/pkgs/kde/generated/sources/plasma.json
@@ -1,347 +1,347 @@
 {
   "aurorae": {
-    "version": "6.4.3",
-    "url": "mirror://kde/stable/plasma/6.4.3/aurorae-6.4.3.tar.xz",
-    "hash": "sha256-pTMhyYqBgf5ek89ch76qxgkYwygN3Zg0JjBt+ucAlE8="
+    "version": "6.4.4",
+    "url": "mirror://kde/stable/plasma/6.4.4/aurorae-6.4.4.tar.xz",
+    "hash": "sha256-s1indXcgUuRrSXjGOtdlmWykYArw2xGJJgEp/ZHeZYk="
   },
   "bluedevil": {
-    "version": "6.4.3",
-    "url": "mirror://kde/stable/plasma/6.4.3/bluedevil-6.4.3.tar.xz",
-    "hash": "sha256-J2DbvT7nhc5JPTn49icvR52xhAdqbjDx9GRq+9jKMx0="
+    "version": "6.4.4",
+    "url": "mirror://kde/stable/plasma/6.4.4/bluedevil-6.4.4.tar.xz",
+    "hash": "sha256-fl04anxCobTvAOeUacj0cwCUTJxCAjZH8u/ToS7MMXU="
   },
   "breeze": {
-    "version": "6.4.3",
-    "url": "mirror://kde/stable/plasma/6.4.3/breeze-6.4.3.tar.xz",
-    "hash": "sha256-AXotrfgDoMLRZ0ifW6TSoAEfxY/PGMXnb6b8IvSET78="
+    "version": "6.4.4",
+    "url": "mirror://kde/stable/plasma/6.4.4/breeze-6.4.4.tar.xz",
+    "hash": "sha256-MHz8tVBb03bZWbNk9SMcrEooCvk4qTjOOk47ep9x9w0="
   },
   "breeze-grub": {
-    "version": "6.4.3",
-    "url": "mirror://kde/stable/plasma/6.4.3/breeze-grub-6.4.3.tar.xz",
-    "hash": "sha256-TwGrZLiijF2jmRXq8D1vt8APFTugcbt2c8HbsEFvueo="
+    "version": "6.4.4",
+    "url": "mirror://kde/stable/plasma/6.4.4/breeze-grub-6.4.4.tar.xz",
+    "hash": "sha256-vaJzZ739I/lVwtcqxlTrzrBys8joYrR4da8USCVDt4o="
   },
   "breeze-gtk": {
-    "version": "6.4.3",
-    "url": "mirror://kde/stable/plasma/6.4.3/breeze-gtk-6.4.3.tar.xz",
-    "hash": "sha256-25GtKkYllrxxXTCRsJ6Gx52gBgoTxqDeGwMk7wYO6AM="
+    "version": "6.4.4",
+    "url": "mirror://kde/stable/plasma/6.4.4/breeze-gtk-6.4.4.tar.xz",
+    "hash": "sha256-s1PLHFw2zHSTyy0Bi3zFBo+kdyNFeB+B1fgQjPVLTj8="
   },
   "breeze-plymouth": {
-    "version": "6.4.3",
-    "url": "mirror://kde/stable/plasma/6.4.3/breeze-plymouth-6.4.3.tar.xz",
-    "hash": "sha256-BE6qpzIkxyY0Sz1ZksfSilgNxIHAZdogN4KiD9qV3D8="
+    "version": "6.4.4",
+    "url": "mirror://kde/stable/plasma/6.4.4/breeze-plymouth-6.4.4.tar.xz",
+    "hash": "sha256-Tg9Hug8eolxpj8ysvScK9gAtvVRcvyuR923yz6UNSIQ="
   },
   "discover": {
-    "version": "6.4.3",
-    "url": "mirror://kde/stable/plasma/6.4.3/discover-6.4.3.tar.xz",
-    "hash": "sha256-wt2COKqoyAGhLG8p1w8kRnutWSCcX8j66Xy7usRd3hA="
+    "version": "6.4.4",
+    "url": "mirror://kde/stable/plasma/6.4.4/discover-6.4.4.tar.xz",
+    "hash": "sha256-uuoZ+ts97o6VFqQCqjvBbx3V9Lfb5GpuzQYXxQiELpY="
   },
   "drkonqi": {
-    "version": "6.4.3",
-    "url": "mirror://kde/stable/plasma/6.4.3/drkonqi-6.4.3.tar.xz",
-    "hash": "sha256-OtmLG8xkIO1BVGQK+MsvRByndMrz2ajk2KufVTYJ+0M="
+    "version": "6.4.4",
+    "url": "mirror://kde/stable/plasma/6.4.4/drkonqi-6.4.4.tar.xz",
+    "hash": "sha256-Kh10mZguv9XG9vqccw20SAmM0tlbikjGGpB8e7neIUc="
   },
   "flatpak-kcm": {
-    "version": "6.4.3",
-    "url": "mirror://kde/stable/plasma/6.4.3/flatpak-kcm-6.4.3.tar.xz",
-    "hash": "sha256-K4VHWf0RJeRwYc2tOqFk4/7IvBAdS209H6LUkHdNITk="
+    "version": "6.4.4",
+    "url": "mirror://kde/stable/plasma/6.4.4/flatpak-kcm-6.4.4.tar.xz",
+    "hash": "sha256-tKxfTGTi3NgLYQscq0L10cyWu8vBSqPjZrJXQHOHyPg="
   },
   "kactivitymanagerd": {
-    "version": "6.4.3",
-    "url": "mirror://kde/stable/plasma/6.4.3/kactivitymanagerd-6.4.3.tar.xz",
-    "hash": "sha256-6esrBjv8Rp1GWor73w7HagQQyj9o92ZsULUBIxW2pos="
+    "version": "6.4.4",
+    "url": "mirror://kde/stable/plasma/6.4.4/kactivitymanagerd-6.4.4.tar.xz",
+    "hash": "sha256-OPJNlSmBBJXbGi0PECqJiF0igT8TH7ZFO3nYmL/L4qQ="
   },
   "kde-cli-tools": {
-    "version": "6.4.3",
-    "url": "mirror://kde/stable/plasma/6.4.3/kde-cli-tools-6.4.3.tar.xz",
-    "hash": "sha256-1UzEL4yVXvgyKXZlWh7QA8yiS0LBqPUXvBwnzhevbig="
+    "version": "6.4.4",
+    "url": "mirror://kde/stable/plasma/6.4.4/kde-cli-tools-6.4.4.tar.xz",
+    "hash": "sha256-HNHiHKzBxz9KJdXpjz++hCW6jy+qE+Sq2DAwy/Ifz0w="
   },
   "kde-gtk-config": {
-    "version": "6.4.3",
-    "url": "mirror://kde/stable/plasma/6.4.3/kde-gtk-config-6.4.3.tar.xz",
-    "hash": "sha256-IvciU7yAG7F1e31Wqza7J5waElXviIytyVDFslWbWRI="
+    "version": "6.4.4",
+    "url": "mirror://kde/stable/plasma/6.4.4/kde-gtk-config-6.4.4.tar.xz",
+    "hash": "sha256-1UlX0CJAqROT8aFMPZKas4WVTbqbMV7PVK95RFpo4lo="
   },
   "kdecoration": {
-    "version": "6.4.3",
-    "url": "mirror://kde/stable/plasma/6.4.3/kdecoration-6.4.3.tar.xz",
-    "hash": "sha256-vQ+ZvfSHqFnaixIn40QyWa0o6Q8RC9OnvOzDhv3teCQ="
+    "version": "6.4.4",
+    "url": "mirror://kde/stable/plasma/6.4.4/kdecoration-6.4.4.tar.xz",
+    "hash": "sha256-oCrHHqjuetarNFePG1DzK5E0egWpMs/FCyU3Kcyt7m8="
   },
   "kdeplasma-addons": {
-    "version": "6.4.3",
-    "url": "mirror://kde/stable/plasma/6.4.3/kdeplasma-addons-6.4.3.tar.xz",
-    "hash": "sha256-fa2Rdv7pn06V9lc6qxgybu/2dCYJ6HObm1nC6fKq0Zs="
+    "version": "6.4.4",
+    "url": "mirror://kde/stable/plasma/6.4.4/kdeplasma-addons-6.4.4.tar.xz",
+    "hash": "sha256-FWGjHECS0LaXrpXU/FG4LexwATEU0m4Lach48X1ltPg="
   },
   "kgamma": {
-    "version": "6.4.3",
-    "url": "mirror://kde/stable/plasma/6.4.3/kgamma-6.4.3.tar.xz",
-    "hash": "sha256-2F+G9v2bAXM5ViO1GKQGCVHBD3UGxWG5mYGOgZsT7A4="
+    "version": "6.4.4",
+    "url": "mirror://kde/stable/plasma/6.4.4/kgamma-6.4.4.tar.xz",
+    "hash": "sha256-G8dSQV1HEVgPSD93SmLYlZWDaGuTsWRISonX1VcTNKY="
   },
   "kglobalacceld": {
-    "version": "6.4.3",
-    "url": "mirror://kde/stable/plasma/6.4.3/kglobalacceld-6.4.3.tar.xz",
-    "hash": "sha256-ppx4fhsTOtXpnz+D0aGVch8n5SAMxgzbpw2NwDrMQ3g="
+    "version": "6.4.4",
+    "url": "mirror://kde/stable/plasma/6.4.4/kglobalacceld-6.4.4.tar.xz",
+    "hash": "sha256-ifcrv7UgsNyN/Gy8gb3Pzzt0IXVRs8qB0LltnTWgm88="
   },
   "kinfocenter": {
-    "version": "6.4.3",
-    "url": "mirror://kde/stable/plasma/6.4.3/kinfocenter-6.4.3.tar.xz",
-    "hash": "sha256-TV9JlHB3KnS08in2dv63rv0S7CstNkWLhIPY3KOkink="
+    "version": "6.4.4",
+    "url": "mirror://kde/stable/plasma/6.4.4/kinfocenter-6.4.4.tar.xz",
+    "hash": "sha256-J2KfKHxDYePxJ9qsOPAdCrsjNVym2jgi9BizmL8OoLE="
   },
   "kmenuedit": {
-    "version": "6.4.3",
-    "url": "mirror://kde/stable/plasma/6.4.3/kmenuedit-6.4.3.tar.xz",
-    "hash": "sha256-lPsm7/zhhSQKiPgrv3VqaztvCi0FVlKcSien9iqnnIk="
+    "version": "6.4.4",
+    "url": "mirror://kde/stable/plasma/6.4.4/kmenuedit-6.4.4.tar.xz",
+    "hash": "sha256-Kvdx3+3DNKqqwJdtZr+cjI6DADCtbSoyiza+RLvJ7sk="
   },
   "kpipewire": {
-    "version": "6.4.3",
-    "url": "mirror://kde/stable/plasma/6.4.3/kpipewire-6.4.3.tar.xz",
-    "hash": "sha256-GGbZZs5hu4PtHUXcwNsai6kZcXYmgTaKM1fYZDj6lkI="
+    "version": "6.4.4",
+    "url": "mirror://kde/stable/plasma/6.4.4/kpipewire-6.4.4.tar.xz",
+    "hash": "sha256-CX+ZcVgMx8472J5zztdgbjl4NHvUQTHWdE/gLYobPqY="
   },
   "krdp": {
-    "version": "6.4.3",
-    "url": "mirror://kde/stable/plasma/6.4.3/krdp-6.4.3.tar.xz",
-    "hash": "sha256-sElQOTYg8Us1INxnboFjKjGI+S5Q2oTd4z8AgcWHt4c="
+    "version": "6.4.4",
+    "url": "mirror://kde/stable/plasma/6.4.4/krdp-6.4.4.tar.xz",
+    "hash": "sha256-Io2GMP8uFPqJmtYR0YZTmfnmEoU4+d+RJzqzlo987IQ="
   },
   "kscreen": {
-    "version": "6.4.3",
-    "url": "mirror://kde/stable/plasma/6.4.3/kscreen-6.4.3.tar.xz",
-    "hash": "sha256-N+9wMqITYpPP7OtB+u/1Jd6AxxGc2MhUEWuLMA76YKk="
+    "version": "6.4.4",
+    "url": "mirror://kde/stable/plasma/6.4.4/kscreen-6.4.4.tar.xz",
+    "hash": "sha256-WJDSRhSsb5PMl5ZPnKixvvlewUUIQI3IfzkE0Ds6+HY="
   },
   "kscreenlocker": {
-    "version": "6.4.3",
-    "url": "mirror://kde/stable/plasma/6.4.3/kscreenlocker-6.4.3.tar.xz",
-    "hash": "sha256-NEEXRCb9GFJMpZ+iJG+e6Zwx3sD9ieqnlwXmoy0dysM="
+    "version": "6.4.4",
+    "url": "mirror://kde/stable/plasma/6.4.4/kscreenlocker-6.4.4.tar.xz",
+    "hash": "sha256-XMHdI74yXx3c8AVVbwrBQHd4lSSqCz4eg7l/931JMqg="
   },
   "ksshaskpass": {
-    "version": "6.4.3",
-    "url": "mirror://kde/stable/plasma/6.4.3/ksshaskpass-6.4.3.tar.xz",
-    "hash": "sha256-ll+JoBqpHAftW4rtK+NSH4jpiyLhJ3hG8SRAyXYLrxA="
+    "version": "6.4.4",
+    "url": "mirror://kde/stable/plasma/6.4.4/ksshaskpass-6.4.4.tar.xz",
+    "hash": "sha256-q0e5S2Ak+rFIyaeo+MRAOoHt6pbqu7DV+AWhIPxd8jA="
   },
   "ksystemstats": {
-    "version": "6.4.3",
-    "url": "mirror://kde/stable/plasma/6.4.3/ksystemstats-6.4.3.tar.xz",
-    "hash": "sha256-DRvbUY/XI1VREPjcTtm1CbA7Jn5AzC1wlYevLEzo2gw="
+    "version": "6.4.4",
+    "url": "mirror://kde/stable/plasma/6.4.4/ksystemstats-6.4.4.tar.xz",
+    "hash": "sha256-mjp00s6iB33YdTPche3+ARtvb8LvGrCgo11VAxlFRmc="
   },
   "kwallet-pam": {
-    "version": "6.4.3",
-    "url": "mirror://kde/stable/plasma/6.4.3/kwallet-pam-6.4.3.tar.xz",
-    "hash": "sha256-CBUcoD57io52lpJ+Oq3DCVz0gIF0jJg3mNrDWrX9DN4="
+    "version": "6.4.4",
+    "url": "mirror://kde/stable/plasma/6.4.4/kwallet-pam-6.4.4.tar.xz",
+    "hash": "sha256-5GT5vHOk2ytZPRsZ4eiu44XRVVE+WLaxFHD6eMUu+8E="
   },
   "kwayland": {
-    "version": "6.4.3",
-    "url": "mirror://kde/stable/plasma/6.4.3/kwayland-6.4.3.tar.xz",
-    "hash": "sha256-/1B9PENUB7ODHq0epj9t6mx3i6ah9bRYldX+xvXB+YI="
+    "version": "6.4.4",
+    "url": "mirror://kde/stable/plasma/6.4.4/kwayland-6.4.4.tar.xz",
+    "hash": "sha256-9FiuftERjhohZaNzeMjODp//gNGkz+hiF/Bs8kykn5s="
   },
   "kwayland-integration": {
-    "version": "6.4.3",
-    "url": "mirror://kde/stable/plasma/6.4.3/kwayland-integration-6.4.3.tar.xz",
-    "hash": "sha256-m68hNOLTLp1NQXiU+mORH6lLyoYZjvjhbkYdWYm24tA="
+    "version": "6.4.4",
+    "url": "mirror://kde/stable/plasma/6.4.4/kwayland-integration-6.4.4.tar.xz",
+    "hash": "sha256-0AmwuPDaV2B4gPVtSOmXtry9QUCWrTGk8s0733fUSGk="
   },
   "kwin": {
-    "version": "6.4.3",
-    "url": "mirror://kde/stable/plasma/6.4.3/kwin-6.4.3.tar.xz",
-    "hash": "sha256-oTVoyRjsp4A+tEo6J3i4YO3D8Ds2eXhRxPOu7tS1Aqg="
+    "version": "6.4.4",
+    "url": "mirror://kde/stable/plasma/6.4.4/kwin-6.4.4.tar.xz",
+    "hash": "sha256-sHQqEhM7BSUZy1rwkTIRTr9NlrROMgAVzA0tC/BV2uY="
   },
   "kwin-x11": {
-    "version": "6.4.3",
-    "url": "mirror://kde/stable/plasma/6.4.3/kwin-x11-6.4.3.tar.xz",
-    "hash": "sha256-TytgGTlnwkoGe53agtWfgR9WY/V4PVngNCT8AoHM0Yg="
+    "version": "6.4.4",
+    "url": "mirror://kde/stable/plasma/6.4.4/kwin-x11-6.4.4.tar.xz",
+    "hash": "sha256-mH4gfC8qtg5RQhtYRsoD5p74dawgaYAi9ei90eEFXtk="
   },
   "kwrited": {
-    "version": "6.4.3",
-    "url": "mirror://kde/stable/plasma/6.4.3/kwrited-6.4.3.tar.xz",
-    "hash": "sha256-/hRLXtQnDL1F9xGHuXDkxOPgA1wa/EBxmxyGK4rbCYs="
+    "version": "6.4.4",
+    "url": "mirror://kde/stable/plasma/6.4.4/kwrited-6.4.4.tar.xz",
+    "hash": "sha256-DhWtJaXWsIVq3YfkY2B/7yCaEYT9E/hl45joFz7Dw1E="
   },
   "layer-shell-qt": {
-    "version": "6.4.3",
-    "url": "mirror://kde/stable/plasma/6.4.3/layer-shell-qt-6.4.3.tar.xz",
-    "hash": "sha256-M+ZOwM0tnpVHw8P6qcTWogBr9oH6w2FRH0QbUfnd23w="
+    "version": "6.4.4",
+    "url": "mirror://kde/stable/plasma/6.4.4/layer-shell-qt-6.4.4.tar.xz",
+    "hash": "sha256-hLMaPnOxUPphH7URUJh2AO3dDtxXiIjpU+f9N/VQZD0="
   },
   "libkscreen": {
-    "version": "6.4.3",
-    "url": "mirror://kde/stable/plasma/6.4.3/libkscreen-6.4.3.tar.xz",
-    "hash": "sha256-ol8GBBEGUshH4ADt5v3p8nfrOIUO3qvePjpB0uuBsGs="
+    "version": "6.4.4",
+    "url": "mirror://kde/stable/plasma/6.4.4/libkscreen-6.4.4.tar.xz",
+    "hash": "sha256-3J/ueoM0wktPlMM9nzGwk8E82Pt94GMU6O36OijKtPY="
   },
   "libksysguard": {
-    "version": "6.4.3",
-    "url": "mirror://kde/stable/plasma/6.4.3/libksysguard-6.4.3.tar.xz",
-    "hash": "sha256-V6NTMV/SCw5GbuOZ2Oxq+ee1dDKDEfqHF3MSZ763MuI="
+    "version": "6.4.4",
+    "url": "mirror://kde/stable/plasma/6.4.4/libksysguard-6.4.4.tar.xz",
+    "hash": "sha256-8S/S4R0tUE1XVWy1IKRC7ZZg9Zx9Sx+7sXvuAuug+y8="
   },
   "libplasma": {
-    "version": "6.4.3",
-    "url": "mirror://kde/stable/plasma/6.4.3/libplasma-6.4.3.tar.xz",
-    "hash": "sha256-9QjOztMqEURi5eMRlWAO5EChohuOt3uiADPPuJK7DMg="
+    "version": "6.4.4",
+    "url": "mirror://kde/stable/plasma/6.4.4/libplasma-6.4.4.tar.xz",
+    "hash": "sha256-qw9LQmgpgh4Kv0eQUvMmpc4Bw7YE6JDJ95lJw+tf3r4="
   },
   "milou": {
-    "version": "6.4.3",
-    "url": "mirror://kde/stable/plasma/6.4.3/milou-6.4.3.tar.xz",
-    "hash": "sha256-1nnJW2KuuBSb02ivHYMf7nnrqqw+5HnaZ8RQ6A/TX/E="
+    "version": "6.4.4",
+    "url": "mirror://kde/stable/plasma/6.4.4/milou-6.4.4.tar.xz",
+    "hash": "sha256-pkTlllszwg+CzlFmD6O3wtQYELBozyH3dliCTLPqax4="
   },
   "ocean-sound-theme": {
-    "version": "6.4.3",
-    "url": "mirror://kde/stable/plasma/6.4.3/ocean-sound-theme-6.4.3.tar.xz",
-    "hash": "sha256-s/ggACbvS+YCN5XbPZr/Lk+GrHXVH8AjPqJpumVChDI="
+    "version": "6.4.4",
+    "url": "mirror://kde/stable/plasma/6.4.4/ocean-sound-theme-6.4.4.tar.xz",
+    "hash": "sha256-3dh8kCGUel7/BuL5JWa52B/gbqREQwdF6JbWR5lON+s="
   },
   "oxygen": {
-    "version": "6.4.3",
-    "url": "mirror://kde/stable/plasma/6.4.3/oxygen-6.4.3.tar.xz",
-    "hash": "sha256-f+VdNdt+GsAZushbVdUCbc+ZwfS78Y5a7zinW8Adz2g="
+    "version": "6.4.4",
+    "url": "mirror://kde/stable/plasma/6.4.4/oxygen-6.4.4.tar.xz",
+    "hash": "sha256-fwRa+p0yHob82oFAN7v5kf5M/+NLPNSMcGeNt0BvKPs="
   },
   "oxygen-sounds": {
-    "version": "6.4.3",
-    "url": "mirror://kde/stable/plasma/6.4.3/oxygen-sounds-6.4.3.tar.xz",
-    "hash": "sha256-RAVm+ahMnOkOBLVhq5eQmDi1Gcg/fe61dNBckzuvLis="
+    "version": "6.4.4",
+    "url": "mirror://kde/stable/plasma/6.4.4/oxygen-sounds-6.4.4.tar.xz",
+    "hash": "sha256-URsNino3dnfCwP032NTQmdr7f8dMNKL6Hau8MnyMU5E="
   },
   "plasma-activities": {
-    "version": "6.4.3",
-    "url": "mirror://kde/stable/plasma/6.4.3/plasma-activities-6.4.3.tar.xz",
-    "hash": "sha256-HI3KdGYC3vrNSVua5jfBcA075+fjzF1Jml/WaaC5jvA="
+    "version": "6.4.4",
+    "url": "mirror://kde/stable/plasma/6.4.4/plasma-activities-6.4.4.tar.xz",
+    "hash": "sha256-q4EKpZTtM4b2qFZHBeoqRsxi7DZ94gOWJeAw9q+VX+g="
   },
   "plasma-activities-stats": {
-    "version": "6.4.3",
-    "url": "mirror://kde/stable/plasma/6.4.3/plasma-activities-stats-6.4.3.tar.xz",
-    "hash": "sha256-mRAC49qbWWm5WDzRaQUKI6rL4C8tfUqxoZ9b18crO2s="
+    "version": "6.4.4",
+    "url": "mirror://kde/stable/plasma/6.4.4/plasma-activities-stats-6.4.4.tar.xz",
+    "hash": "sha256-3UOJlhewzA6SehO/uIFGt2H3OQwfulaOLkUi8H8PWQE="
   },
   "plasma-browser-integration": {
-    "version": "6.4.3",
-    "url": "mirror://kde/stable/plasma/6.4.3/plasma-browser-integration-6.4.3.tar.xz",
-    "hash": "sha256-WMznF6tOw66UGL4F6GfCyD0jKG0dxo8mUM6hizF5q8s="
+    "version": "6.4.4",
+    "url": "mirror://kde/stable/plasma/6.4.4/plasma-browser-integration-6.4.4.tar.xz",
+    "hash": "sha256-791bm/Gs++Fu3LMbApx/kbIGFlmLv8aglZ/v1pi2OM8="
   },
   "plasma-desktop": {
-    "version": "6.4.3",
-    "url": "mirror://kde/stable/plasma/6.4.3/plasma-desktop-6.4.3.tar.xz",
-    "hash": "sha256-GQo/VY9rP6khZMPyaecP/R6YHjUt1xikOkywByRapSU="
+    "version": "6.4.4",
+    "url": "mirror://kde/stable/plasma/6.4.4/plasma-desktop-6.4.4.tar.xz",
+    "hash": "sha256-TXC5v5n1mzvep7gkCgt9+AO9FsCunMU0yjYXqfnFQBM="
   },
   "plasma-dialer": {
-    "version": "6.4.3",
-    "url": "mirror://kde/stable/plasma/6.4.3/plasma-dialer-6.4.3.tar.xz",
-    "hash": "sha256-p960P1UuPAecHl3RT+xfbrcuVQJPI6Kbe8LQE9PCM+o="
+    "version": "6.4.4",
+    "url": "mirror://kde/stable/plasma/6.4.4/plasma-dialer-6.4.4.tar.xz",
+    "hash": "sha256-7sOd2HuID9kqma1QNO3fNuqTLWerfRFMAiHB3tw1mZ8="
   },
   "plasma-disks": {
-    "version": "6.4.3",
-    "url": "mirror://kde/stable/plasma/6.4.3/plasma-disks-6.4.3.tar.xz",
-    "hash": "sha256-vW5jR1ZCr+ciKGLXLUVM2cpsfzkfSBwrFFwqt5NGwhM="
+    "version": "6.4.4",
+    "url": "mirror://kde/stable/plasma/6.4.4/plasma-disks-6.4.4.tar.xz",
+    "hash": "sha256-OPmEJh+4SwPnw33fi1+5yzRkTnFKa1R8FHcapUWL+qA="
   },
   "plasma-firewall": {
-    "version": "6.4.3",
-    "url": "mirror://kde/stable/plasma/6.4.3/plasma-firewall-6.4.3.tar.xz",
-    "hash": "sha256-vHgAR7ZWarEjgnWwLBIOKnRUIiy0XEf8spYAMIaDxow="
+    "version": "6.4.4",
+    "url": "mirror://kde/stable/plasma/6.4.4/plasma-firewall-6.4.4.tar.xz",
+    "hash": "sha256-a3spBD2LCXnamfku1/nbkHS42kLQJcPtSX8t+GKJiEI="
   },
   "plasma-integration": {
-    "version": "6.4.3",
-    "url": "mirror://kde/stable/plasma/6.4.3/plasma-integration-6.4.3.tar.xz",
-    "hash": "sha256-cfPmQ9e38z/C5HOFBCTc+wDDJY1/4uJxoDJiEzMoi9c="
+    "version": "6.4.4",
+    "url": "mirror://kde/stable/plasma/6.4.4/plasma-integration-6.4.4.tar.xz",
+    "hash": "sha256-DThP+VKNf+f9R00BAIslaAbgxs8OeczIHzSgjbxEmy8="
   },
   "plasma-mobile": {
-    "version": "6.4.3",
-    "url": "mirror://kde/stable/plasma/6.4.3/plasma-mobile-6.4.3.tar.xz",
-    "hash": "sha256-4089dZ3kh+QOWQAQ69Fsx0CBHNFd4AEfp3xBcq+WHfM="
+    "version": "6.4.4",
+    "url": "mirror://kde/stable/plasma/6.4.4/plasma-mobile-6.4.4.tar.xz",
+    "hash": "sha256-hIHKY6k1dfpEMki+C4bgU29EUlOEec3fps+Vjg+REvE="
   },
   "plasma-nano": {
-    "version": "6.4.3",
-    "url": "mirror://kde/stable/plasma/6.4.3/plasma-nano-6.4.3.tar.xz",
-    "hash": "sha256-CnxbV63/Wu93yJHoiDqwLFQ6/IYKueK1745VBnZTilY="
+    "version": "6.4.4",
+    "url": "mirror://kde/stable/plasma/6.4.4/plasma-nano-6.4.4.tar.xz",
+    "hash": "sha256-z9jfL52CNYJHxK5+uXrNWFUy+usmtRpeTbkM2F56Gi4="
   },
   "plasma-nm": {
-    "version": "6.4.3",
-    "url": "mirror://kde/stable/plasma/6.4.3/plasma-nm-6.4.3.tar.xz",
-    "hash": "sha256-Z8OOPApU6QrhI3mRFCuSBkY9Q8Lq2O313Vu3oWpGoT4="
+    "version": "6.4.4",
+    "url": "mirror://kde/stable/plasma/6.4.4/plasma-nm-6.4.4.tar.xz",
+    "hash": "sha256-hQY40fTMOwoQEvBJr14SA+9Xoe8fwh5Qgsgr3xO8tlc="
   },
   "plasma-pa": {
-    "version": "6.4.3",
-    "url": "mirror://kde/stable/plasma/6.4.3/plasma-pa-6.4.3.tar.xz",
-    "hash": "sha256-aw49OrRpz4b8GNIR/L9BJRqjOjAUoyt37EGQX9L6TiE="
+    "version": "6.4.4",
+    "url": "mirror://kde/stable/plasma/6.4.4/plasma-pa-6.4.4.tar.xz",
+    "hash": "sha256-Lhi7KEocugfkOxmuehkrV0qu+UvGNddR0esh/NVpyoo="
   },
   "plasma-sdk": {
-    "version": "6.4.3",
-    "url": "mirror://kde/stable/plasma/6.4.3/plasma-sdk-6.4.3.tar.xz",
-    "hash": "sha256-m3zjZFmz8s2Ru+CUGto+uzjv8BSZOcWdqy0LDTkowGQ="
+    "version": "6.4.4",
+    "url": "mirror://kde/stable/plasma/6.4.4/plasma-sdk-6.4.4.tar.xz",
+    "hash": "sha256-8Qx67J8qJrb4oE0+oeEeiFG685GP2TobfO8H+TWkCWw="
   },
   "plasma-systemmonitor": {
-    "version": "6.4.3",
-    "url": "mirror://kde/stable/plasma/6.4.3/plasma-systemmonitor-6.4.3.tar.xz",
-    "hash": "sha256-aFbjmSZVJjMu6TifvPgZ09B6DqLtRWfVRa4IjkiV0jA="
+    "version": "6.4.4",
+    "url": "mirror://kde/stable/plasma/6.4.4/plasma-systemmonitor-6.4.4.tar.xz",
+    "hash": "sha256-ydSifvk/HsKamxgcVtvxbOgaoaatMMg3/5h8NVKIjng="
   },
   "plasma-thunderbolt": {
-    "version": "6.4.3",
-    "url": "mirror://kde/stable/plasma/6.4.3/plasma-thunderbolt-6.4.3.tar.xz",
-    "hash": "sha256-aYn51hqotPoh2iPeALIxZO0VN1mG0nFgGRqQtawTP1I="
+    "version": "6.4.4",
+    "url": "mirror://kde/stable/plasma/6.4.4/plasma-thunderbolt-6.4.4.tar.xz",
+    "hash": "sha256-0Th/uTg03s+yfHFuVi3kr2sKk2fScp9BMiaIQielOeY="
   },
   "plasma-vault": {
-    "version": "6.4.3",
-    "url": "mirror://kde/stable/plasma/6.4.3/plasma-vault-6.4.3.tar.xz",
-    "hash": "sha256-uXkOHGYGUFBDzQxfWJYP5d4dGgT1OazjuYbZbUcDTsc="
+    "version": "6.4.4",
+    "url": "mirror://kde/stable/plasma/6.4.4/plasma-vault-6.4.4.tar.xz",
+    "hash": "sha256-LYQ7HjfLQbCZx0FCrQ10aUL9tEcYbT43LKa3o7BRvIE="
   },
   "plasma-welcome": {
-    "version": "6.4.3",
-    "url": "mirror://kde/stable/plasma/6.4.3/plasma-welcome-6.4.3.tar.xz",
-    "hash": "sha256-1xzWOZ91n6T8+jD1CKRgqzfSq0+9zd+aLn8rWrhwtGM="
+    "version": "6.4.4",
+    "url": "mirror://kde/stable/plasma/6.4.4/plasma-welcome-6.4.4.tar.xz",
+    "hash": "sha256-MJ4bDY0WSRJ2sAZXwkGXxiAMKjJCw/UwoiMHaJtdI7E="
   },
   "plasma-workspace": {
-    "version": "6.4.3",
-    "url": "mirror://kde/stable/plasma/6.4.3/plasma-workspace-6.4.3.tar.xz",
-    "hash": "sha256-clTyhakeyAKwYSp62yQtmDYqzN/4ZvwShbtluASN7bg="
+    "version": "6.4.4",
+    "url": "mirror://kde/stable/plasma/6.4.4/plasma-workspace-6.4.4.tar.xz",
+    "hash": "sha256-3lO07vaItZt8VgkEhdQef4vj07mfHPE1in0/TanuvLI="
   },
   "plasma-workspace-wallpapers": {
-    "version": "6.4.3",
-    "url": "mirror://kde/stable/plasma/6.4.3/plasma-workspace-wallpapers-6.4.3.tar.xz",
-    "hash": "sha256-9dIdq7VO20SDtXihp+foLw5x/K2XS+8kQSE01NQ6ycQ="
+    "version": "6.4.4",
+    "url": "mirror://kde/stable/plasma/6.4.4/plasma-workspace-wallpapers-6.4.4.tar.xz",
+    "hash": "sha256-4gOTLW0h81CecDOvBRxK7ck5s2TzkhDJsqqY9PzKOyk="
   },
   "plasma5support": {
-    "version": "6.4.3",
-    "url": "mirror://kde/stable/plasma/6.4.3/plasma5support-6.4.3.tar.xz",
-    "hash": "sha256-Homok10Y2YqPy+Av80d0iThbtCqATlQ7uyTwQ/XNjPY="
+    "version": "6.4.4",
+    "url": "mirror://kde/stable/plasma/6.4.4/plasma5support-6.4.4.tar.xz",
+    "hash": "sha256-BmwEVhSbrK1t/ZnrNng/th8ZGN+RudcP9K6sVuPUO/U="
   },
   "plymouth-kcm": {
-    "version": "6.4.3",
-    "url": "mirror://kde/stable/plasma/6.4.3/plymouth-kcm-6.4.3.tar.xz",
-    "hash": "sha256-ONxaWan+fXX6gAr6V604RF89n608obsGbm5GSDj6fg8="
+    "version": "6.4.4",
+    "url": "mirror://kde/stable/plasma/6.4.4/plymouth-kcm-6.4.4.tar.xz",
+    "hash": "sha256-StibT2JXxAAsH7mJ4F/dlZp6Ur4u6HzArJ6wKddPUYM="
   },
   "polkit-kde-agent-1": {
-    "version": "6.4.3",
-    "url": "mirror://kde/stable/plasma/6.4.3/polkit-kde-agent-1-6.4.3.tar.xz",
-    "hash": "sha256-InMbD6Aun9y9WSajxThhAPIKzXoCY5ZyFlebCERWguc="
+    "version": "6.4.4",
+    "url": "mirror://kde/stable/plasma/6.4.4/polkit-kde-agent-1-6.4.4.tar.xz",
+    "hash": "sha256-LCGPTmb1+TO5zdDGiG9TYlor9/HI32S7SFg1rnKHfj0="
   },
   "powerdevil": {
-    "version": "6.4.3",
-    "url": "mirror://kde/stable/plasma/6.4.3/powerdevil-6.4.3.tar.xz",
-    "hash": "sha256-wkfQxBSQXeCfHAEzAoSB+w8ez6JtiTcqzvr/qxUFK9Y="
+    "version": "6.4.4",
+    "url": "mirror://kde/stable/plasma/6.4.4/powerdevil-6.4.4.tar.xz",
+    "hash": "sha256-yq8LTcZUfJSQ9Jn0a6PN51DY9NOTd2of/2UrG+mBACg="
   },
   "print-manager": {
-    "version": "6.4.3",
-    "url": "mirror://kde/stable/plasma/6.4.3/print-manager-6.4.3.tar.xz",
-    "hash": "sha256-/f1/42htk351wopMuQG5P0+iiWd+8uypSlDYNVOjLTQ="
+    "version": "6.4.4",
+    "url": "mirror://kde/stable/plasma/6.4.4/print-manager-6.4.4.tar.xz",
+    "hash": "sha256-I9qqipOb24kEdXb54kRho9Fu/YpFVuTR8Ozldtwu958="
   },
   "qqc2-breeze-style": {
-    "version": "6.4.3",
-    "url": "mirror://kde/stable/plasma/6.4.3/qqc2-breeze-style-6.4.3.tar.xz",
-    "hash": "sha256-PGytdAsDEzpwheQ30MsWrOq94oDFXAIrAnLvRNPTI6A="
+    "version": "6.4.4",
+    "url": "mirror://kde/stable/plasma/6.4.4/qqc2-breeze-style-6.4.4.tar.xz",
+    "hash": "sha256-+3PoWNB58KKS7VcVWPLNJe9+g8vs0V9i9XiVQMOwlRw="
   },
   "sddm-kcm": {
-    "version": "6.4.3",
-    "url": "mirror://kde/stable/plasma/6.4.3/sddm-kcm-6.4.3.tar.xz",
-    "hash": "sha256-UxQSOsVTiPcBViFjm42DZ8yCns7yU1aIkpjWvlSPjPY="
+    "version": "6.4.4",
+    "url": "mirror://kde/stable/plasma/6.4.4/sddm-kcm-6.4.4.tar.xz",
+    "hash": "sha256-gzZsTVgELRwJk9jjGXwZwzp+7czeZCJjomgStcSxa/s="
   },
   "spacebar": {
-    "version": "6.4.3",
-    "url": "mirror://kde/stable/plasma/6.4.3/spacebar-6.4.3.tar.xz",
-    "hash": "sha256-9Rwm4KtPadbXJ2iPVh2AdeAOLSlYGosKnDoED/4JynE="
+    "version": "6.4.4",
+    "url": "mirror://kde/stable/plasma/6.4.4/spacebar-6.4.4.tar.xz",
+    "hash": "sha256-BZt7CqgXZ2RiKvmBN9xkKdY/qWWHQlbW3/0yFGfWGjE="
   },
   "spectacle": {
-    "version": "6.4.3",
-    "url": "mirror://kde/stable/plasma/6.4.3/spectacle-6.4.3.tar.xz",
-    "hash": "sha256-mYb8CR+ROj8OFSC9izoz6cF04D9ItLKvMZK9ijG7Kdg="
+    "version": "6.4.4",
+    "url": "mirror://kde/stable/plasma/6.4.4/spectacle-6.4.4.tar.xz",
+    "hash": "sha256-kQinOcGsxDsj4KaqF7pBlKVkqxVIxohzKMdqBzvz03M="
   },
   "systemsettings": {
-    "version": "6.4.3",
-    "url": "mirror://kde/stable/plasma/6.4.3/systemsettings-6.4.3.tar.xz",
-    "hash": "sha256-zBzc1xDz9f0kJIbtypTXGT1F20F4A+1imsdifrIwVVY="
+    "version": "6.4.4",
+    "url": "mirror://kde/stable/plasma/6.4.4/systemsettings-6.4.4.tar.xz",
+    "hash": "sha256-axR4i/GTl/WPAjHLnM1XwyGMpxr9LZ8cdFWB4T+ld0g="
   },
   "wacomtablet": {
-    "version": "6.4.3",
-    "url": "mirror://kde/stable/plasma/6.4.3/wacomtablet-6.4.3.tar.xz",
-    "hash": "sha256-NT1D9an3qwRcHwGKvVSt3GOPsJTuxTdfH/YxaRkDM5g="
+    "version": "6.4.4",
+    "url": "mirror://kde/stable/plasma/6.4.4/wacomtablet-6.4.4.tar.xz",
+    "hash": "sha256-ecPWsqxzDeCr7EbbJyv8sHqJo4KkmBvT085JTWJfVGk="
   },
   "xdg-desktop-portal-kde": {
-    "version": "6.4.3",
-    "url": "mirror://kde/stable/plasma/6.4.3/xdg-desktop-portal-kde-6.4.3.tar.xz",
-    "hash": "sha256-P+xx4AWr6Ds9WTp0vDMEwXjWBYg/47d/kVxkz0XB/Cc="
+    "version": "6.4.4",
+    "url": "mirror://kde/stable/plasma/6.4.4/xdg-desktop-portal-kde-6.4.4.tar.xz",
+    "hash": "sha256-3NUBsRp4XAsPCzC/HQm6Eg2DiFJ2hBxH/u1R134UQKU="
   }
 }
\ No newline at end of file
