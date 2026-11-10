From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages: Plasma 6.8.2 -> 6.8.3
Date: Tue, 10 Nov 2026 11:08:04 +0000
Message-ID: <586046.patch.dd203a5dae7c@nixpkgs.nixlore.dev>
In-Reply-To: <586046@nixpkgs.nixlore.dev>
References: <586046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586046/commits/dd203a5dae7cb7f88ce8195776017b451cf61caf
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/generated/sources/plasma.json | 438 ++++++++++++-------------
 1 file changed, 219 insertions(+), 219 deletions(-)

diff --git a/pkgs/kde/generated/sources/plasma.json b/pkgs/kde/generated/sources/plasma.json
index f981f2da589d..15fb467d3857 100644
--- a/pkgs/kde/generated/sources/plasma.json
+++ b/pkgs/kde/generated/sources/plasma.json
@@ -1,367 +1,367 @@
 {
   "aurorae": {
-    "version": "6.8.2",
-    "url": "mirror://kde/stable/plasma/6.8.2/aurorae-6.8.2.tar.xz",
-    "hash": "sha256-0XIk38KW8fzLUYDm/NKvJbdjIBXNZc2otEu/MPxYyqw="
+    "version": "6.8.3",
+    "url": "mirror://kde/stable/plasma/6.8.3/aurorae-6.8.3.tar.xz",
+    "hash": "sha256-y584w28yWHooIexTmXQkPYX5yCkJuORhi4//0zdh0pk="
   },
   "bluedevil": {
-    "version": "6.8.2",
-    "url": "mirror://kde/stable/plasma/6.8.2/bluedevil-6.8.2.tar.xz",
-    "hash": "sha256-EZZH7pZhneqe8QM5mEJGNn9Eg1lBzOtyVIOWThE/dbo="
+    "version": "6.8.3",
+    "url": "mirror://kde/stable/plasma/6.8.3/bluedevil-6.8.3.tar.xz",
+    "hash": "sha256-UsO9vnX5hreW+r8ybEQUoH0P7LX7BmhExWc8C5H7s2s="
   },
   "breeze": {
-    "version": "6.8.2",
-    "url": "mirror://kde/stable/plasma/6.8.2/breeze-6.8.2.tar.xz",
-    "hash": "sha256-1kk8WrvLJ7axvELi5WHWQhgTPs0u1Wv8QrHiXZfiFrw="
+    "version": "6.8.3",
+    "url": "mirror://kde/stable/plasma/6.8.3/breeze-6.8.3.tar.xz",
+    "hash": "sha256-HUemH585fyEteiPX7XpyibAmdXoFBhAwS7lF3AZ5N+I="
   },
   "breeze-grub": {
-    "version": "6.8.2",
-    "url": "mirror://kde/stable/plasma/6.8.2/breeze-grub-6.8.2.tar.xz",
-    "hash": "sha256-zpjSSK6mNNL5wuXLKgAht7DAQfZfYh/g9bgPRM3ThzI="
+    "version": "6.8.3",
+    "url": "mirror://kde/stable/plasma/6.8.3/breeze-grub-6.8.3.tar.xz",
+    "hash": "sha256-YZH4izBWxaTOJeWMacKSwb8WKgwiHT6EWzeP2feNDCM="
   },
   "breeze-gtk": {
-    "version": "6.8.2",
-    "url": "mirror://kde/stable/plasma/6.8.2/breeze-gtk-6.8.2.tar.xz",
-    "hash": "sha256-ZiM3uWvj+2f17PkDu9aFuJS2uJlGSCLgkxH2UqmLxN0="
+    "version": "6.8.3",
+    "url": "mirror://kde/stable/plasma/6.8.3/breeze-gtk-6.8.3.tar.xz",
+    "hash": "sha256-m5bbLA3RpsoBj5uxzqTtCUfxQM0w8hBtllJEggLkfFA="
   },
   "breeze-plymouth": {
-    "version": "6.8.2",
-    "url": "mirror://kde/stable/plasma/6.8.2/breeze-plymouth-6.8.2.tar.xz",
-    "hash": "sha256-tcGAvOwSL01Vx5bc5y3mlqsyu5JVARenRyigsbrk1XU="
+    "version": "6.8.3",
+    "url": "mirror://kde/stable/plasma/6.8.3/breeze-plymouth-6.8.3.tar.xz",
+    "hash": "sha256-7RTy8FjbILjLaS7jgkKK1Y8jjBj7ea3Xko9c6+iAttA="
   },
   "discover": {
-    "version": "6.8.2",
-    "url": "mirror://kde/stable/plasma/6.8.2/discover-6.8.2.tar.xz",
-    "hash": "sha256-K8coAVWtsANJijsxgXvogVZzzGZbQkuYuCUMyX3/W8Y="
+    "version": "6.8.3",
+    "url": "mirror://kde/stable/plasma/6.8.3/discover-6.8.3.tar.xz",
+    "hash": "sha256-z7hR1kjWNGIu199oYRBnjs2RW8iT8N2lpZpPlMQliAc="
   },
   "drkonqi": {
-    "version": "6.8.2",
-    "url": "mirror://kde/stable/plasma/6.8.2/drkonqi-6.8.2.tar.xz",
-    "hash": "sha256-DPl11AeLD3icNKgebfRVTwUFOb2KfJMb+CPY0l2974Y="
+    "version": "6.8.3",
+    "url": "mirror://kde/stable/plasma/6.8.3/drkonqi-6.8.3.tar.xz",
+    "hash": "sha256-ogctz+quDZSPq5UYdmU+oANphMexOi/iBk3Mna14B8Y="
   },
   "flatpak-kcm": {
-    "version": "6.8.2",
-    "url": "mirror://kde/stable/plasma/6.8.2/flatpak-kcm-6.8.2.tar.xz",
-    "hash": "sha256-zbokTxKvcyRBYsKm+VECy3DPOOGLX+7XbtnXtlmslHI="
+    "version": "6.8.3",
+    "url": "mirror://kde/stable/plasma/6.8.3/flatpak-kcm-6.8.3.tar.xz",
+    "hash": "sha256-NDPYGci9RJYlzpABIxfkf2afI/kc398o1TKAJCCad7U="
   },
   "kactivitymanagerd": {
-    "version": "6.8.2",
-    "url": "mirror://kde/stable/plasma/6.8.2/kactivitymanagerd-6.8.2.tar.xz",
-    "hash": "sha256-KUElPA7QrV/2KG53Lei+syC17tL8Jjg9x8Va2olGymI="
+    "version": "6.8.3",
+    "url": "mirror://kde/stable/plasma/6.8.3/kactivitymanagerd-6.8.3.tar.xz",
+    "hash": "sha256-rOhybWo/lXad08hhTUwKQyznVr1gqxJYSy0TKA20cfE="
   },
   "kde-cli-tools": {
-    "version": "6.8.2",
-    "url": "mirror://kde/stable/plasma/6.8.2/kde-cli-tools-6.8.2.tar.xz",
-    "hash": "sha256-SwSoCGowSaJO+et4Rds802IEzGVvlYlN6pNZ6ZvTHR0="
+    "version": "6.8.3",
+    "url": "mirror://kde/stable/plasma/6.8.3/kde-cli-tools-6.8.3.tar.xz",
+    "hash": "sha256-LXAtAY6JXs+HnVgn11lEVjoSqyckTyMbq2xaQMdlbHY="
   },
   "kde-gtk-config": {
-    "version": "6.8.2",
-    "url": "mirror://kde/stable/plasma/6.8.2/kde-gtk-config-6.8.2.tar.xz",
-    "hash": "sha256-iDp8XySRwYDQziYxIX0gykUP5q0Vh6LPonGlGhAM1jg="
+    "version": "6.8.3",
+    "url": "mirror://kde/stable/plasma/6.8.3/kde-gtk-config-6.8.3.tar.xz",
+    "hash": "sha256-zl1VUEmvvyFiEl4daudaS5o+v6j4cEP5SgpERy2pbLQ="
   },
   "kdecoration": {
-    "version": "6.8.2",
-    "url": "mirror://kde/stable/plasma/6.8.2/kdecoration-6.8.2.tar.xz",
-    "hash": "sha256-n4i+0kQIJER4f9qcCLTHM3lto9dYYaveDCX+abUhazU="
+    "version": "6.8.3",
+    "url": "mirror://kde/stable/plasma/6.8.3/kdecoration-6.8.3.tar.xz",
+    "hash": "sha256-d0Ncyd2kP/FOa5nPsISYrOdzD5lfxKtMIda+LRpsc6E="
   },
   "kdeplasma-addons": {
-    "version": "6.8.2",
-    "url": "mirror://kde/stable/plasma/6.8.2/kdeplasma-addons-6.8.2.tar.xz",
-    "hash": "sha256-iUWLsYwtBV9YJGfZIMQTcSqltjlASjbTdkNHWyK782Q="
+    "version": "6.8.3",
+    "url": "mirror://kde/stable/plasma/6.8.3/kdeplasma-addons-6.8.3.tar.xz",
+    "hash": "sha256-FsA9jpEWskGaLRg7goy4WKgLW1pEFbQbc4nK2tvQEvo="
   },
   "kglobalacceld": {
-    "version": "6.8.2",
-    "url": "mirror://kde/stable/plasma/6.8.2/kglobalacceld-6.8.2.tar.xz",
-    "hash": "sha256-ru3YVGsl45B0l+67BB8a08pQRNmJO1zGVBAKAxLsw/Y="
+    "version": "6.8.3",
+    "url": "mirror://kde/stable/plasma/6.8.3/kglobalacceld-6.8.3.tar.xz",
+    "hash": "sha256-4PqLPZUehdFxPpL01cBiKlsM1EGlA4O4smrCXM6rRcY="
   },
   "kinfocenter": {
-    "version": "6.8.2",
-    "url": "mirror://kde/stable/plasma/6.8.2/kinfocenter-6.8.2.tar.xz",
-    "hash": "sha256-J4L/ZjiBJFKaXcTs/yi0xp8t7Ex2WKNcIFkyzWTgZxY="
+    "version": "6.8.3",
+    "url": "mirror://kde/stable/plasma/6.8.3/kinfocenter-6.8.3.tar.xz",
+    "hash": "sha256-8U6AzpxjTtUxbbpyfjIW73NMfwgn3SFAWWIVAJujGgM="
   },
   "kmenuedit": {
-    "version": "6.8.2",
-    "url": "mirror://kde/stable/plasma/6.8.2/kmenuedit-6.8.2.tar.xz",
-    "hash": "sha256-Vu6Npl6h7jhJMMUY/KKaUWvOzKhOIkrT1gbUK7N945g="
+    "version": "6.8.3",
+    "url": "mirror://kde/stable/plasma/6.8.3/kmenuedit-6.8.3.tar.xz",
+    "hash": "sha256-CKQBzsWw0MjZGP9yuejwr48PwccucfCVlH+UxrwvwzM="
   },
   "knighttime": {
-    "version": "6.8.2",
-    "url": "mirror://kde/stable/plasma/6.8.2/knighttime-6.8.2.tar.xz",
-    "hash": "sha256-JKe7oft5iga03sUkm3LU3/lNAd9uK936ZmXBIqGreyg="
+    "version": "6.8.3",
+    "url": "mirror://kde/stable/plasma/6.8.3/knighttime-6.8.3.tar.xz",
+    "hash": "sha256-s2SlevGmKdXgnDajyFkHX46vokYyAZWVSPvDYph9fF8="
   },
   "kpipewire": {
-    "version": "6.8.2",
-    "url": "mirror://kde/stable/plasma/6.8.2/kpipewire-6.8.2.tar.xz",
-    "hash": "sha256-gNW7OpUBj2f3R2VwrIqtkYchiM8uZTbPgek0e0rf7+w="
+    "version": "6.8.3",
+    "url": "mirror://kde/stable/plasma/6.8.3/kpipewire-6.8.3.tar.xz",
+    "hash": "sha256-azF1ySgyLiCE+MQOUcBcJOOCOwUZX/befbJ8EwoZwS8="
   },
   "krdp": {
-    "version": "6.8.2",
-    "url": "mirror://kde/stable/plasma/6.8.2/krdp-6.8.2.tar.xz",
-    "hash": "sha256-1OZRrKefg9bacd4bNuh9OLEj+o/PBmwilKVaQ7NnXeQ="
+    "version": "6.8.3",
+    "url": "mirror://kde/stable/plasma/6.8.3/krdp-6.8.3.tar.xz",
+    "hash": "sha256-ioDlpeDz57ZldSpgJkrDY2dDHW2IZc1XlzcAEKgZpAs="
   },
   "kscreen": {
-    "version": "6.8.2",
-    "url": "mirror://kde/stable/plasma/6.8.2/kscreen-6.8.2.tar.xz",
-    "hash": "sha256-F4QfKcUEYPSJI7U32sAeONZLwvPzSRXyV7SUG/8AfiY="
+    "version": "6.8.3",
+    "url": "mirror://kde/stable/plasma/6.8.3/kscreen-6.8.3.tar.xz",
+    "hash": "sha256-hm3q2La7P5dKZPGMkw4hmzWBGCE+UQ/Nqrr8N+56inM="
   },
   "kscreenlocker": {
-    "version": "6.8.2",
-    "url": "mirror://kde/stable/plasma/6.8.2/kscreenlocker-6.8.2.tar.xz",
-    "hash": "sha256-JFOO29tyhAu/r15OT85A8lAppG3Q41J3MXvpUhH3+Wg="
+    "version": "6.8.3",
+    "url": "mirror://kde/stable/plasma/6.8.3/kscreenlocker-6.8.3.tar.xz",
+    "hash": "sha256-A8YUgbuJNMa+r4+N2YbSZ5wPWfgzblSNhfCHK3Z+3wE="
   },
   "ksshaskpass": {
-    "version": "6.8.2",
-    "url": "mirror://kde/stable/plasma/6.8.2/ksshaskpass-6.8.2.tar.xz",
-    "hash": "sha256-fsW7fbLaAACXU2/+QIECiWcomvT8Vk9Az/VBAJZuVEU="
+    "version": "6.8.3",
+    "url": "mirror://kde/stable/plasma/6.8.3/ksshaskpass-6.8.3.tar.xz",
+    "hash": "sha256-k6zUPMGZ0mcU93Dl4M4IM67h257QCaPR6W/dDuo+MSg="
   },
   "ksystemstats": {
-    "version": "6.8.2",
-    "url": "mirror://kde/stable/plasma/6.8.2/ksystemstats-6.8.2.tar.xz",
-    "hash": "sha256-KnH6ErPditSmwx/q4lOx0e1/sN3UTI0noytjWD+LSIk="
+    "version": "6.8.3",
+    "url": "mirror://kde/stable/plasma/6.8.3/ksystemstats-6.8.3.tar.xz",
+    "hash": "sha256-cSbkF00GTkhlLpXS9TTa/7A7Q5x4sWOF7TUGFu+oEuA="
   },
   "kup": {
-    "version": "6.8.2",
-    "url": "mirror://kde/stable/plasma/6.8.2/kup-6.8.2.tar.xz",
-    "hash": "sha256-QT1e3r1VkNR6J08m2KXpK7F4CCY+JeeP1v4LKMoJI/I="
+    "version": "6.8.3",
+    "url": "mirror://kde/stable/plasma/6.8.3/kup-6.8.3.tar.xz",
+    "hash": "sha256-Ds4rEEfodO+uyCamfO/LbFrHN+ifQ76PT7zlx30beUo="
   },
   "kwallet-pam": {
-    "version": "6.8.2",
-    "url": "mirror://kde/stable/plasma/6.8.2/kwallet-pam-6.8.2.tar.xz",
-    "hash": "sha256-hYAl4iK6HM5mWR06DPTUHWCRfntVQYhAQicSkQqFMCI="
+    "version": "6.8.3",
+    "url": "mirror://kde/stable/plasma/6.8.3/kwallet-pam-6.8.3.tar.xz",
+    "hash": "sha256-xy1FG6vDawt4S6jiutAt1S5BbyGom3NyRE7Civx3Lqc="
   },
   "kwayland": {
-    "version": "6.8.2",
-    "url": "mirror://kde/stable/plasma/6.8.2/kwayland-6.8.2.tar.xz",
-    "hash": "sha256-mO5s6eA7mHKoUDrrxgMIsf656THlPe5glIkEBypN+NM="
+    "version": "6.8.3",
+    "url": "mirror://kde/stable/plasma/6.8.3/kwayland-6.8.3.tar.xz",
+    "hash": "sha256-AAkCVLhvF3TilrTcfWnQc+4I77dUGcm10JVe6uA3ilY="
   },
   "kwayland-integration": {
-    "version": "6.8.2",
-    "url": "mirror://kde/stable/plasma/6.8.2/kwayland-integration-6.8.2.tar.xz",
-    "hash": "sha256-Lf/Si4kqyQ1FxAfIunIjKx3wSxPwMaDkSeG2GQ75uy4="
+    "version": "6.8.3",
+    "url": "mirror://kde/stable/plasma/6.8.3/kwayland-integration-6.8.3.tar.xz",
+    "hash": "sha256-2AYMm/VoSOYPlrF9cu/o3ZD6dLne7tYbwXPHxWzKYcQ="
   },
   "kwin": {
-    "version": "6.8.2",
-    "url": "mirror://kde/stable/plasma/6.8.2/kwin-6.8.2.tar.xz",
-    "hash": "sha256-6l5o2VfH1wq+2XIipZLURF/aKRKeIJQmWLrdIk7hOLQ="
+    "version": "6.8.3",
+    "url": "mirror://kde/stable/plasma/6.8.3/kwin-6.8.3.tar.xz",
+    "hash": "sha256-/Vy3g/Ig6kUmqa/uL3K1gsPofvf5Gxm8XHpmYv/n+9w="
   },
   "kwrited": {
-    "version": "6.8.2",
-    "url": "mirror://kde/stable/plasma/6.8.2/kwrited-6.8.2.tar.xz",
-    "hash": "sha256-tKX9T4B+w5S+pbSdjwB5FDGDrB5GKBgrrCVKi3rTFlA="
+    "version": "6.8.3",
+    "url": "mirror://kde/stable/plasma/6.8.3/kwrited-6.8.3.tar.xz",
+    "hash": "sha256-8wONW97oJUdbo+9sYaYyedfnJcZObcAKOetGdZ/51Oo="
   },
   "layer-shell-qt": {
-    "version": "6.8.2",
-    "url": "mirror://kde/stable/plasma/6.8.2/layer-shell-qt-6.8.2.tar.xz",
-    "hash": "sha256-iGZQSDTkcn4wyjZ0IHeB3Jo6xQyPBCu7yNjP3y7OMqE="
+    "version": "6.8.3",
+    "url": "mirror://kde/stable/plasma/6.8.3/layer-shell-qt-6.8.3.tar.xz",
+    "hash": "sha256-rz5WvhDrlaWZNgBEnWyBGgjUkfeQXEChIDBAtbr5j54="
   },
   "libkscreen": {
-    "version": "6.8.2",
-    "url": "mirror://kde/stable/plasma/6.8.2/libkscreen-6.8.2.tar.xz",
-    "hash": "sha256-Yim7zedmShT5y/Hk4kHj3YgYapYpUATCdJvdC+vWJ+M="
+    "version": "6.8.3",
+    "url": "mirror://kde/stable/plasma/6.8.3/libkscreen-6.8.3.tar.xz",
+    "hash": "sha256-jw4hV7tVqjasYyyFvUQRvL8kJMR3zKMSa4tCrTP6T7g="
   },
   "libksysguard": {
-    "version": "6.8.2",
-    "url": "mirror://kde/stable/plasma/6.8.2/libksysguard-6.8.2.tar.xz",
-    "hash": "sha256-udvc9z8yuIv2ran/n9uQ176k7bZs5wirsQfrZPrSaj8="
+    "version": "6.8.3",
+    "url": "mirror://kde/stable/plasma/6.8.3/libksysguard-6.8.3.tar.xz",
+    "hash": "sha256-pEqjJRGhzoQujGrayXLyaNZi1zZlDP9shjYBEsTdJoE="
   },
   "libplasma": {
-    "version": "6.8.2",
-    "url": "mirror://kde/stable/plasma/6.8.2/libplasma-6.8.2.tar.xz",
-    "hash": "sha256-1jonC1qrphRMHd0hXVCf87NQ09egrAjlOdWKBDsGGyk="
+    "version": "6.8.3",
+    "url": "mirror://kde/stable/plasma/6.8.3/libplasma-6.8.3.tar.xz",
+    "hash": "sha256-dvCB8tlsfczx8p+gowFXLQEVsMW+wbMu3g/qSkXCVMQ="
   },
   "milou": {
-    "version": "6.8.2",
-    "url": "mirror://kde/stable/plasma/6.8.2/milou-6.8.2.tar.xz",
-    "hash": "sha256-j8o9kFdEdscNJY8wua+XFKceVycFNOziA/37W6i8rhU="
+    "version": "6.8.3",
+    "url": "mirror://kde/stable/plasma/6.8.3/milou-6.8.3.tar.xz",
+    "hash": "sha256-h3BkAPn4InfLpK7/vMjWfnS4nzMDin1JwOfbbbMTj4Y="
   },
   "ocean-sound-theme": {
-    "version": "6.8.2",
-    "url": "mirror://kde/stable/plasma/6.8.2/ocean-sound-theme-6.8.2.tar.xz",
-    "hash": "sha256-NU8Of/e/frkN79TgYJs6R9I0l0Sqt8sjirjhJmjDYxY="
+    "version": "6.8.3",
+    "url": "mirror://kde/stable/plasma/6.8.3/ocean-sound-theme-6.8.3.tar.xz",
+    "hash": "sha256-8T+F5JysNb5CnFDpWyHOKB9Ka7oC7NAGoHOtzU8pmrg="
   },
   "oxygen": {
-    "version": "6.8.2",
-    "url": "mirror://kde/stable/plasma/6.8.2/oxygen-6.8.2.tar.xz",
-    "hash": "sha256-SHrHRBxSQuW1/UJZv694kg9WM4uksHHSom43dQImtlw="
+    "version": "6.8.3",
+    "url": "mirror://kde/stable/plasma/6.8.3/oxygen-6.8.3.tar.xz",
+    "hash": "sha256-k1apcY2uxt61UsWwYp9nDHgXugioOEitBonSwyHAG4k="
   },
   "oxygen-sounds": {
-    "version": "6.8.2",
-    "url": "mirror://kde/stable/plasma/6.8.2/oxygen-sounds-6.8.2.tar.xz",
-    "hash": "sha256-ic+tSyQ83W4DFzlWZpPfd//ceinO3BDa0LllB6Kz6mI="
+    "version": "6.8.3",
+    "url": "mirror://kde/stable/plasma/6.8.3/oxygen-sounds-6.8.3.tar.xz",
+    "hash": "sha256-+quP2j43zWCfUXA8knnX4jjwMunA34PeInxlvPGbYNU="
   },
   "plasma-activities": {
-    "version": "6.8.2",
-    "url": "mirror://kde/stable/plasma/6.8.2/plasma-activities-6.8.2.tar.xz",
-    "hash": "sha256-Xftax2WMAxXyb+i9POxKvVx0uh2zT27BfEnMJGRpOPQ="
+    "version": "6.8.3",
+    "url": "mirror://kde/stable/plasma/6.8.3/plasma-activities-6.8.3.tar.xz",
+    "hash": "sha256-vdPEkedKLEsa+jyAdO37+LAktlhMlF5W7Z86KCVMgPE="
   },
   "plasma-activities-stats": {
-    "version": "6.8.2",
-    "url": "mirror://kde/stable/plasma/6.8.2/plasma-activities-stats-6.8.2.tar.xz",
-    "hash": "sha256-bGQfL6oIx3cjlROlpsBZALX24jc1DJ5Xr0KCXOJgmM4="
+    "version": "6.8.3",
+    "url": "mirror://kde/stable/plasma/6.8.3/plasma-activities-stats-6.8.3.tar.xz",
+    "hash": "sha256-iGgf8mRg00mLlmqj0W9Lm6YOVXFAivY0G0b22jXsFB8="
   },
   "plasma-bigscreen": {
-    "version": "6.8.2",
-    "url": "mirror://kde/stable/plasma/6.8.2/plasma-bigscreen-6.8.2.tar.xz",
-    "hash": "sha256-93DIecHYhODzWWP5MyEO5w8VASLYtNG/Ke0SJLQpqIo="
+    "version": "6.8.3",
+    "url": "mirror://kde/stable/plasma/6.8.3/plasma-bigscreen-6.8.3.tar.xz",
+    "hash": "sha256-EdHBwuYTATrwSczOn15KLCONkQUuM77z7GE3CPTPvsc="
   },
   "plasma-browser-integration": {
-    "version": "6.8.2",
-    "url": "mirror://kde/stable/plasma/6.8.2/plasma-browser-integration-6.8.2.tar.xz",
-    "hash": "sha256-jWyfxCIr4TBw/iDLaQ8iprHADanMHhl4IRJ9m/AyFQc="
+    "version": "6.8.3",
+    "url": "mirror://kde/stable/plasma/6.8.3/plasma-browser-integration-6.8.3.tar.xz",
+    "hash": "sha256-TV46qnyqpLgtLJUZLoSvTV+AumLQsjQUMXEI+FseNa0="
   },
   "plasma-desktop": {
-    "version": "6.8.2",
-    "url": "mirror://kde/stable/plasma/6.8.2/plasma-desktop-6.8.2.tar.xz",
-    "hash": "sha256-//YXfSF+YKt0fLNONe8kmvq0HHK71eph00ce+IhkvYA="
+    "version": "6.8.3",
+    "url": "mirror://kde/stable/plasma/6.8.3/plasma-desktop-6.8.3.tar.xz",
+    "hash": "sha256-qgUM+xAF1vgG3DR7sRvFg9U2DdEdUbRQH2Moqnsm03A="
   },
   "plasma-dialer": {
-    "version": "6.8.2",
-    "url": "mirror://kde/stable/plasma/6.8.2/plasma-dialer-6.8.2.tar.xz",
-    "hash": "sha256-xL0rLWVUK76Pi8IMISIa2Wt0jv0BiiAWbXFVg/h+CZA="
+    "version": "6.8.3",
+    "url": "mirror://kde/stable/plasma/6.8.3/plasma-dialer-6.8.3.tar.xz",
+    "hash": "sha256-Fw/+KO/jsNIfccgetujhbYHEosI/oo9suztMbC2IK0Y="
   },
   "plasma-disks": {
-    "version": "6.8.2",
-    "url": "mirror://kde/stable/plasma/6.8.2/plasma-disks-6.8.2.tar.xz",
-    "hash": "sha256-NDIZhBPIZ0Xg/fVRNhxVsmaEtYDOURagXZz5c765Kig="
+    "version": "6.8.3",
+    "url": "mirror://kde/stable/plasma/6.8.3/plasma-disks-6.8.3.tar.xz",
+    "hash": "sha256-VrES01d2p2+0Krb9etVDKOrPXtOW5zQvK8CHRBRLbZA="
   },
   "plasma-firewall": {
-    "version": "6.8.2",
-    "url": "mirror://kde/stable/plasma/6.8.2/plasma-firewall-6.8.2.tar.xz",
-    "hash": "sha256-9uVaxLvQaxH3m16uFikwzZ7TNaxRaMrexUgIvbM8Fac="
+    "version": "6.8.3",
+    "url": "mirror://kde/stable/plasma/6.8.3/plasma-firewall-6.8.3.tar.xz",
+    "hash": "sha256-3njTyS+ICMd2XwcuNhA3NR3F+bYvAtuMbyPwby2HMjA="
   },
   "plasma-integration": {
-    "version": "6.8.2",
-    "url": "mirror://kde/stable/plasma/6.8.2/plasma-integration-6.8.2.tar.xz",
-    "hash": "sha256-IQeoJHVTz3pU+HARkcexz+gC9T0POLPizpCBNQNcbII="
+    "version": "6.8.3",
+    "url": "mirror://kde/stable/plasma/6.8.3/plasma-integration-6.8.3.tar.xz",
+    "hash": "sha256-4y4HTXkVn1hMMJjeVQot5GFCBJI0YC3/1QWWxXSBbls="
   },
   "plasma-keyboard": {
-    "version": "6.8.2",
-    "url": "mirror://kde/stable/plasma/6.8.2/plasma-keyboard-6.8.2.tar.xz",
-    "hash": "sha256-Skj5ehqhxY+p8a4xYPdw9aIj9z1ms+cwbAExiipWJHk="
+    "version": "6.8.3",
+    "url": "mirror://kde/stable/plasma/6.8.3/plasma-keyboard-6.8.3.tar.xz",
+    "hash": "sha256-7FTmstFj2vUojKsgzMcEOCPcDio/pDHrJJnXlF+oILs="
   },
   "plasma-login-manager": {
-    "version": "6.8.2",
-    "url": "mirror://kde/stable/plasma/6.8.2/plasma-login-manager-6.8.2.tar.xz",
-    "hash": "sha256-Sm4rZbXUYvz0Oypb48PmJE9HlFG23PoA3L8z+8XNCTo="
+    "version": "6.8.3",
+    "url": "mirror://kde/stable/plasma/6.8.3/plasma-login-manager-6.8.3.tar.xz",
+    "hash": "sha256-WWn1prvyOpEdtdwaRMwLpvNBzjr47f4zdNdWELOajZ0="
   },
   "plasma-mobile": {
-    "version": "6.8.2",
-    "url": "mirror://kde/stable/plasma/6.8.2/plasma-mobile-6.8.2.tar.xz",
-    "hash": "sha256-O3q+3ZATHTp5kXxJSnRDQysmGfSVqLGuKs+sFKnwEho="
+    "version": "6.8.3",
+    "url": "mirror://kde/stable/plasma/6.8.3/plasma-mobile-6.8.3.tar.xz",
+    "hash": "sha256-1m72Carv72u+jWtLWKmNcyL9LSmw6r01OeMGardwtgw="
   },
   "plasma-nano": {
-    "version": "6.8.2",
-    "url": "mirror://kde/stable/plasma/6.8.2/plasma-nano-6.8.2.tar.xz",
-    "hash": "sha256-DJmyXGSY5a/gYI+pqrMgj/SQbIQrwmyPac0GAfxWRow="
+    "version": "6.8.3",
+    "url": "mirror://kde/stable/plasma/6.8.3/plasma-nano-6.8.3.tar.xz",
+    "hash": "sha256-JvFS/BdFBd6K0C37fl5HdbC9gX/4zYeiriZeyFJkNKk="
   },
   "plasma-nm": {
-    "version": "6.8.2",
-    "url": "mirror://kde/stable/plasma/6.8.2/plasma-nm-6.8.2.tar.xz",
-    "hash": "sha256-4bQUM78tTm1g9j9sbj1GbCQrW+Rvh/7MF43g/oRcEqA="
+    "version": "6.8.3",
+    "url": "mirror://kde/stable/plasma/6.8.3/plasma-nm-6.8.3.tar.xz",
+    "hash": "sha256-3V5uAe/eYyIBEEAfcTFlx3QzrX+3hmTjyU3Da7QBFVQ="
   },
   "plasma-pa": {
-    "version": "6.8.2",
-    "url": "mirror://kde/stable/plasma/6.8.2/plasma-pa-6.8.2.tar.xz",
-    "hash": "sha256-DJWlqNPk9C9a3TyGVMqASlirMD3egijc+X/CVhWcbds="
+    "version": "6.8.3",
+    "url": "mirror://kde/stable/plasma/6.8.3/plasma-pa-6.8.3.tar.xz",
+    "hash": "sha256-Jex+Ty2BBK20WDowtdUWxpkQm8JjGxAOVJqx6lsmB/8="
   },
   "plasma-sdk": {
-    "version": "6.8.2",
-    "url": "mirror://kde/stable/plasma/6.8.2/plasma-sdk-6.8.2.tar.xz",
-    "hash": "sha256-E1/+L47VPhiOKDu/2Jdno5uRho9IHckDzhciUtaW17c="
+    "version": "6.8.3",
+    "url": "mirror://kde/stable/plasma/6.8.3/plasma-sdk-6.8.3.tar.xz",
+    "hash": "sha256-KzpPLpr9TPolOYrWl7KWEtA9aOPcvTC2blBd+h7Ihsw="
   },
   "plasma-setup": {
-    "version": "6.8.2",
-    "url": "mirror://kde/stable/plasma/6.8.2/plasma-setup-6.8.2.tar.xz",
-    "hash": "sha256-0Qwtdm4rGjr6pwwplfCryOuf8toZyaTnlK6eiYWXWNc="
+    "version": "6.8.3",
+    "url": "mirror://kde/stable/plasma/6.8.3/plasma-setup-6.8.3.tar.xz",
+    "hash": "sha256-EsNWIFH+CZUhtH9AhjPGScjZbMcm8WKagRKewS+JVlc="
   },
   "plasma-systemmonitor": {
-    "version": "6.8.2",
-    "url": "mirror://kde/stable/plasma/6.8.2/plasma-systemmonitor-6.8.2.tar.xz",
-    "hash": "sha256-09eV7dcFealn8LFGhkYQwstYN58oM1bqrdGP1+V+RSQ="
+    "version": "6.8.3",
+    "url": "mirror://kde/stable/plasma/6.8.3/plasma-systemmonitor-6.8.3.tar.xz",
+    "hash": "sha256-82j4Q70NnQzSYc2mJ6mLQEJo/Kan4Vutn2nY4FCwBO0="
   },
   "plasma-thunderbolt": {
-    "version": "6.8.2",
-    "url": "mirror://kde/stable/plasma/6.8.2/plasma-thunderbolt-6.8.2.tar.xz",
-    "hash": "sha256-JiNOZll4L8P8fKzsFWwbdCuY4hXfIDwhYWqj/SmAVgE="
+    "version": "6.8.3",
+    "url": "mirror://kde/stable/plasma/6.8.3/plasma-thunderbolt-6.8.3.tar.xz",
+    "hash": "sha256-qZiNjD4iF6hXlISmVNlRAf4kd6Mz7yUxa3aW/kJC5tc="
   },
   "plasma-vault": {
-    "version": "6.8.2",
-    "url": "mirror://kde/stable/plasma/6.8.2/plasma-vault-6.8.2.tar.xz",
-    "hash": "sha256-rMQWfvj4cBr0Q3N4eXxBxXPSf3VzNB/zmhR2kwQG9yk="
+    "version": "6.8.3",
+    "url": "mirror://kde/stable/plasma/6.8.3/plasma-vault-6.8.3.tar.xz",
+    "hash": "sha256-mFUiefoVmVoTKUVfQrjdHkOX3587ldj/370iVc5J6+Y="
   },
   "plasma-welcome": {
-    "version": "6.8.2",
-    "url": "mirror://kde/stable/plasma/6.8.2/plasma-welcome-6.8.2.tar.xz",
-    "hash": "sha256-Fs7VRdyjZaA+QoZ64zY02Mm7D+Dj+puhLrNgB3SHPZw="
+    "version": "6.8.3",
+    "url": "mirror://kde/stable/plasma/6.8.3/plasma-welcome-6.8.3.tar.xz",
+    "hash": "sha256-2qMoxYjyFu5Q24sef+wNYjnEsGtradTmIlyGd+eFpOg="
   },
   "plasma-workspace": {
-    "version": "6.8.2",
-    "url": "mirror://kde/stable/plasma/6.8.2/plasma-workspace-6.8.2.tar.xz",
-    "hash": "sha256-Ur7imtusFdDi+NuY5kQNSuBC/Dg0BCPtc2rCAYl3i2Q="
+    "version": "6.8.3",
+    "url": "mirror://kde/stable/plasma/6.8.3/plasma-workspace-6.8.3.tar.xz",
+    "hash": "sha256-P5hOLZYMJS7mNT72OYBzecfRuyd3/s7dBHlDIJxS/8s="
   },
   "plasma-workspace-wallpapers": {
-    "version": "6.8.2",
-    "url": "mirror://kde/stable/plasma/6.8.2/plasma-workspace-wallpapers-6.8.2.tar.xz",
-    "hash": "sha256-jygeKyxvIlnww458amvgtTATwlWT59IU175WOnr+3Dc="
+    "version": "6.8.3",
+    "url": "mirror://kde/stable/plasma/6.8.3/plasma-workspace-wallpapers-6.8.3.tar.xz",
+    "hash": "sha256-+k/3g/Qcj6CKWNMvCU16zGxawmjiM1S9SaQKNWF0Y9Y="
   },
   "plasma5support": {
-    "version": "6.8.2",
-    "url": "mirror://kde/stable/plasma/6.8.2/plasma5support-6.8.2.tar.xz",
-    "hash": "sha256-bZhgPW7AgmvR+3NIoV5z2QEf0gNfA72l+OVSENYrJO0="
+    "version": "6.8.3",
+    "url": "mirror://kde/stable/plasma/6.8.3/plasma5support-6.8.3.tar.xz",
+    "hash": "sha256-6XMpoLDSAN8V7DDL8UyFcscoae72VimpboyzcGNh0QU="
   },
   "plymouth-kcm": {
-    "version": "6.8.2",
-    "url": "mirror://kde/stable/plasma/6.8.2/plymouth-kcm-6.8.2.tar.xz",
-    "hash": "sha256-8H3b7b3wFPdWBDuuzLVERZloDvDd8xPqpHiFcVp1uWA="
+    "version": "6.8.3",
+    "url": "mirror://kde/stable/plasma/6.8.3/plymouth-kcm-6.8.3.tar.xz",
+    "hash": "sha256-D/ll6DPjyjOUDgxmajUWNFo/89/XEBTL9bUZgsKSrpE="
   },
   "polkit-kde-agent-1": {
-    "version": "6.8.2",
-    "url": "mirror://kde/stable/plasma/6.8.2/polkit-kde-agent-1-6.8.2.tar.xz",
-    "hash": "sha256-i0FZYMTSsOfH6CGOMYbtC3sFnwmwoEH2ALSgaPKIsJQ="
+    "version": "6.8.3",
+    "url": "mirror://kde/stable/plasma/6.8.3/polkit-kde-agent-1-6.8.3.tar.xz",
+    "hash": "sha256-Wau+TDOZZvWWHa8PcVGym2fXScT3546CGvKH6pbKtLM="
   },
   "powerdevil": {
-    "version": "6.8.2",
-    "url": "mirror://kde/stable/plasma/6.8.2/powerdevil-6.8.2.tar.xz",
-    "hash": "sha256-xmM1Wtz9+v6YJPSKoViBZ5/XGwsWhjpgOmLsC85ijUo="
+    "version": "6.8.3",
+    "url": "mirror://kde/stable/plasma/6.8.3/powerdevil-6.8.3.tar.xz",
+    "hash": "sha256-wZdhW+LxsgPtcV6gOOC6/QnYj3+vPnzbVCOlGfz9/m4="
   },
   "print-manager": {
-    "version": "6.8.2",
-    "url": "mirror://kde/stable/plasma/6.8.2/print-manager-6.8.2.tar.xz",
-    "hash": "sha256-ZI3CmGK0n8nrYuC9qJAW7Gt24SNvAoXzRQyOqcWgDPU="
+    "version": "6.8.3",
+    "url": "mirror://kde/stable/plasma/6.8.3/print-manager-6.8.3.tar.xz",
+    "hash": "sha256-tesgjKu/wCUo1Xpyph6pKSjs+4f33SYc9hTOgxhTO5o="
   },
   "qqc2-breeze-style": {
-    "version": "6.8.2",
-    "url": "mirror://kde/stable/plasma/6.8.2/qqc2-breeze-style-6.8.2.tar.xz",
-    "hash": "sha256-8nUos9qSq+/j638wLCRwcnmHFESZbJ8YaMlvsNBA5qA="
+    "version": "6.8.3",
+    "url": "mirror://kde/stable/plasma/6.8.3/qqc2-breeze-style-6.8.3.tar.xz",
+    "hash": "sha256-c1AddkcXgdEgXG+OCUytvp1lRD3jQkaiGKGoAncanUU="
   },
   "sddm-kcm": {
-    "version": "6.8.2",
-    "url": "mirror://kde/stable/plasma/6.8.2/sddm-kcm-6.8.2.tar.xz",
-    "hash": "sha256-3NLN8SEOEuqtePiIGdNqIeBVc5OfF2VVLE9XR30QAD4="
+    "version": "6.8.3",
+    "url": "mirror://kde/stable/plasma/6.8.3/sddm-kcm-6.8.3.tar.xz",
+    "hash": "sha256-56Bpu3DwCvn8Ck9l3audKNVcIJ6EQx99w+mkRNRUMYY="
   },
   "spacebar": {
-    "version": "6.8.2",
-    "url": "mirror://kde/stable/plasma/6.8.2/spacebar-6.8.2.tar.xz",
-    "hash": "sha256-NoQJH0iGAswXyLHhCJMYJmBnayzw6MhbKdliHPpovr0="
+    "version": "6.8.3",
+    "url": "mirror://kde/stable/plasma/6.8.3/spacebar-6.8.3.tar.xz",
+    "hash": "sha256-ZocHiIvi6oRepAClO2jObZ6POjaJN8Xe9utmvr32KNQ="
   },
   "spectacle": {
-    "version": "6.8.2",
-    "url": "mirror://kde/stable/plasma/6.8.2/spectacle-6.8.2.tar.xz",
-    "hash": "sha256-lXhfr5qXxQBZVv94/IEqMqNzW2o8G4VDyyHlg4y4sj8="
+    "version": "6.8.3",
+    "url": "mirror://kde/stable/plasma/6.8.3/spectacle-6.8.3.tar.xz",
+    "hash": "sha256-LEEqXjvU7PxaCiUaywSHYDCsxiJOCJc7DZgNNhG0y1k="
   },
   "systemsettings": {
-    "version": "6.8.2",
-    "url": "mirror://kde/stable/plasma/6.8.2/systemsettings-6.8.2.tar.xz",
-    "hash": "sha256-/Sxg/Afm6Jfg3D7DV9XQNQpYH/Ju6zJBxItZAe60EKU="
+    "version": "6.8.3",
+    "url": "mirror://kde/stable/plasma/6.8.3/systemsettings-6.8.3.tar.xz",
+    "hash": "sha256-C09TZQmqAwusUyMKYlMg7Fbqe7QYwn5KCTOZz7+M6eY="
   },
   "union": {
-    "version": "6.8.2",
-    "url": "mirror://kde/stable/plasma/6.8.2/union-6.8.2.tar.xz",
-    "hash": "sha256-qHts2eBMeUHWMcsPJDJ3qoR5Vzg4PlFTdQoK0WWeA1M="
+    "version": "6.8.3",
+    "url": "mirror://kde/stable/plasma/6.8.3/union-6.8.3.tar.xz",
+    "hash": "sha256-zr5NM9I+4xJRkeoREw20HxnU+52C/qjFBRiQanylJ5o="
   },
   "xdg-desktop-portal-kde": {
-    "version": "6.8.2",
-    "url": "mirror://kde/stable/plasma/6.8.2/xdg-desktop-portal-kde-6.8.2.tar.xz",
-    "hash": "sha256-9n4rf+4HqUGw3mKUM12HmpvAtdx907SGVN3jc8Z6nrY="
+    "version": "6.8.3",
+    "url": "mirror://kde/stable/plasma/6.8.3/xdg-desktop-portal-kde-6.8.3.tar.xz",
+    "hash": "sha256-19aVcW6hAadtv8zCuXwHBYucqqe7v4rZajum/O6EoQk="
   }
 }
\ No newline at end of file
