From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages: Plasma 6.5.1 -> 6.5.2
Date: Tue, 04 Nov 2025 21:21:40 +0000
Message-ID: <458613.patch.d2a1ac01c9bf@nixpkgs.nixlore.dev>
In-Reply-To: <458613@nixpkgs.nixlore.dev>
References: <458613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458613/commits/d2a1ac01c9bf33447087b8f7d2b6de0c7aa8d394
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/generated/sources/plasma.json | 420 ++++++++++++-------------
 1 file changed, 210 insertions(+), 210 deletions(-)

diff --git a/pkgs/kde/generated/sources/plasma.json b/pkgs/kde/generated/sources/plasma.json
index 789639040d18..582b4288f10b 100644
--- a/pkgs/kde/generated/sources/plasma.json
+++ b/pkgs/kde/generated/sources/plasma.json
@@ -1,352 +1,352 @@
 {
   "aurorae": {
-    "version": "6.5.1",
-    "url": "mirror://kde/stable/plasma/6.5.1/aurorae-6.5.1.tar.xz",
-    "hash": "sha256-nDDvI4iVQ19V93RNHlQYwQqO7xt52XNBQmJ+VZeKG+w="
+    "version": "6.5.2",
+    "url": "mirror://kde/stable/plasma/6.5.2/aurorae-6.5.2.tar.xz",
+    "hash": "sha256-841YVc/6nXop+oA5NLunyKaEckPvdztV8iPoZLedmNM="
   },
   "bluedevil": {
-    "version": "6.5.1",
-    "url": "mirror://kde/stable/plasma/6.5.1/bluedevil-6.5.1.tar.xz",
-    "hash": "sha256-MJXnrL4UCeni/hgN1ZFWiPwqJGqvIf/WiL55E+rPug8="
+    "version": "6.5.2",
+    "url": "mirror://kde/stable/plasma/6.5.2/bluedevil-6.5.2.tar.xz",
+    "hash": "sha256-SMO0a3mQpM+F+p0HAx5uZkIZA4hml3ki7khkt+fcQ7A="
   },
   "breeze": {
-    "version": "6.5.1",
-    "url": "mirror://kde/stable/plasma/6.5.1/breeze-6.5.1.tar.xz",
-    "hash": "sha256-ibmXbCrjdnezbJyIaG7pXsUOpPbtm1d8R7WnEixqUvM="
+    "version": "6.5.2",
+    "url": "mirror://kde/stable/plasma/6.5.2/breeze-6.5.2.tar.xz",
+    "hash": "sha256-kHtfBYrKkT7INTeZ332c4MiNzaLRvLv0pTn4iGzweos="
   },
   "breeze-grub": {
-    "version": "6.5.1",
-    "url": "mirror://kde/stable/plasma/6.5.1/breeze-grub-6.5.1.tar.xz",
-    "hash": "sha256-3u4ntMB5fL5i2lgcg0yc/Ec7mTuv2bUeLLJNhEVKAvI="
+    "version": "6.5.2",
+    "url": "mirror://kde/stable/plasma/6.5.2/breeze-grub-6.5.2.tar.xz",
+    "hash": "sha256-cPqZ3+g1S8xo9Jdy/Yp2HEU8L444vocqSrxc0IQM6GA="
   },
   "breeze-gtk": {
-    "version": "6.5.1",
-    "url": "mirror://kde/stable/plasma/6.5.1/breeze-gtk-6.5.1.tar.xz",
-    "hash": "sha256-Gx3ok+uS4cnA/x3WFp1Vw8BipJvSy6spNsFv6PoGAJY="
+    "version": "6.5.2",
+    "url": "mirror://kde/stable/plasma/6.5.2/breeze-gtk-6.5.2.tar.xz",
+    "hash": "sha256-xoLa9fYW0D24VleXiSeKocNjLy1U+xCPBOLMgamu/bk="
   },
   "breeze-plymouth": {
-    "version": "6.5.1",
-    "url": "mirror://kde/stable/plasma/6.5.1/breeze-plymouth-6.5.1.tar.xz",
-    "hash": "sha256-WSKhstRDkYOMlI84ckkUUI5nUHTksY0BozemblJYHbk="
+    "version": "6.5.2",
+    "url": "mirror://kde/stable/plasma/6.5.2/breeze-plymouth-6.5.2.tar.xz",
+    "hash": "sha256-l8x40alOENpET+Ne04RBucOIdER6RNy5z1NbQveJo3A="
   },
   "discover": {
-    "version": "6.5.1",
-    "url": "mirror://kde/stable/plasma/6.5.1/discover-6.5.1.tar.xz",
-    "hash": "sha256-euUVqa013W21aOwj3F7GwkwcVV3fQS8EHt5L6dzz88w="
+    "version": "6.5.2",
+    "url": "mirror://kde/stable/plasma/6.5.2/discover-6.5.2.tar.xz",
+    "hash": "sha256-GYgdD1yXUdlZ8uzvS09opwswSmyXy1V5+kqsl8uvJEo="
   },
   "drkonqi": {
-    "version": "6.5.1",
-    "url": "mirror://kde/stable/plasma/6.5.1/drkonqi-6.5.1.tar.xz",
-    "hash": "sha256-pSYFVQEOV2KB0wQXZCctUSX110+N8/cX/CzRmaH2nH0="
+    "version": "6.5.2",
+    "url": "mirror://kde/stable/plasma/6.5.2/drkonqi-6.5.2.tar.xz",
+    "hash": "sha256-G5Gd4KutbzSMKCB6qfpGy6WZL1Gx00lNke6WukdVT+g="
   },
   "flatpak-kcm": {
-    "version": "6.5.1",
-    "url": "mirror://kde/stable/plasma/6.5.1/flatpak-kcm-6.5.1.tar.xz",
-    "hash": "sha256-o6y3kVVzyUJb+qdcENrroNxMgU2ecY7XVq1D12ZtlbY="
+    "version": "6.5.2",
+    "url": "mirror://kde/stable/plasma/6.5.2/flatpak-kcm-6.5.2.tar.xz",
+    "hash": "sha256-HwsfFZ0kD1Cq+hs3xnZ4ukSrMI1gJAhKUEswyGIMrIU="
   },
   "kactivitymanagerd": {
-    "version": "6.5.1",
-    "url": "mirror://kde/stable/plasma/6.5.1/kactivitymanagerd-6.5.1.tar.xz",
-    "hash": "sha256-Skge3EiRK1XeNk8WirpbXNICJjpMn9aOYz5QADaleCk="
+    "version": "6.5.2",
+    "url": "mirror://kde/stable/plasma/6.5.2/kactivitymanagerd-6.5.2.tar.xz",
+    "hash": "sha256-kzK18PyG+AakgLtFESaTqD35BtuOrdwkF0Wemm18320="
   },
   "kde-cli-tools": {
-    "version": "6.5.1",
-    "url": "mirror://kde/stable/plasma/6.5.1/kde-cli-tools-6.5.1.tar.xz",
-    "hash": "sha256-dGYdjccaNFuQZRd1mAsK06+yiBlK8GqjOrxpjgGD4sM="
+    "version": "6.5.2",
+    "url": "mirror://kde/stable/plasma/6.5.2/kde-cli-tools-6.5.2.tar.xz",
+    "hash": "sha256-g08dpx7G+estBWAhgICg8CoAzWYJye1UZAEXAMKKChw="
   },
   "kde-gtk-config": {
-    "version": "6.5.1",
-    "url": "mirror://kde/stable/plasma/6.5.1/kde-gtk-config-6.5.1.tar.xz",
-    "hash": "sha256-dqJ+aMXb0z8XavtJ21DwnBElIf0lqAUx9EdZUz4I2U0="
+    "version": "6.5.2",
+    "url": "mirror://kde/stable/plasma/6.5.2/kde-gtk-config-6.5.2.tar.xz",
+    "hash": "sha256-zDfNNAG+DOZ2ZjyLohQT96P7Msc7aE8i0XKmKt5OjSk="
   },
   "kdecoration": {
-    "version": "6.5.1",
-    "url": "mirror://kde/stable/plasma/6.5.1/kdecoration-6.5.1.tar.xz",
-    "hash": "sha256-tZQC0jv8mWpXWvU/aTl3hGyX9sGpyTSvqVrCzv01jCQ="
+    "version": "6.5.2",
+    "url": "mirror://kde/stable/plasma/6.5.2/kdecoration-6.5.2.tar.xz",
+    "hash": "sha256-KWPcRP8rHMfqRMuzgA01xNC86teDcoF5r9pQTMBhFXY="
   },
   "kdeplasma-addons": {
-    "version": "6.5.1",
-    "url": "mirror://kde/stable/plasma/6.5.1/kdeplasma-addons-6.5.1.tar.xz",
-    "hash": "sha256-pLGc1rKKulcxWOh4yUm6qSfrp3/raZH0N9R9Q5KQ/58="
+    "version": "6.5.2",
+    "url": "mirror://kde/stable/plasma/6.5.2/kdeplasma-addons-6.5.2.tar.xz",
+    "hash": "sha256-k1scookMqwPvm/DKzI+1pgRPpohIfUtg+XqyOaO5VoQ="
   },
   "kgamma": {
-    "version": "6.5.1",
-    "url": "mirror://kde/stable/plasma/6.5.1/kgamma-6.5.1.tar.xz",
-    "hash": "sha256-A90ydZsEziJamA8GB4+ze5WDivDLiDplFC+nUxpKcOw="
+    "version": "6.5.2",
+    "url": "mirror://kde/stable/plasma/6.5.2/kgamma-6.5.2.tar.xz",
+    "hash": "sha256-U4NT/837fm1m4WsaP6//pHiyk8fVdlbKcQFvKut4Lu4="
   },
   "kglobalacceld": {
-    "version": "6.5.1",
-    "url": "mirror://kde/stable/plasma/6.5.1/kglobalacceld-6.5.1.tar.xz",
-    "hash": "sha256-X3pmjbrldu7w0WBYGDsAiadiO+wAg8XKWjcJrJe6yeM="
+    "version": "6.5.2",
+    "url": "mirror://kde/stable/plasma/6.5.2/kglobalacceld-6.5.2.tar.xz",
+    "hash": "sha256-iVTHt1TiKv/X9570Bh9a4McXmPe8VTHqyMd4k2uk9fY="
   },
   "kinfocenter": {
-    "version": "6.5.1",
-    "url": "mirror://kde/stable/plasma/6.5.1/kinfocenter-6.5.1.tar.xz",
-    "hash": "sha256-GcL1WJrBF+B9Kdz6PaBlcXdKYHdEhy7WNcgius9Itiw="
+    "version": "6.5.2",
+    "url": "mirror://kde/stable/plasma/6.5.2/kinfocenter-6.5.2.tar.xz",
+    "hash": "sha256-/+CaFpx2x5zlUe8rTu6XpuHYcm0LGi/CR/eNoYhgRkk="
   },
   "kmenuedit": {
-    "version": "6.5.1",
-    "url": "mirror://kde/stable/plasma/6.5.1/kmenuedit-6.5.1.tar.xz",
-    "hash": "sha256-buDijgNUeHpyAplToypkwLYDngDBArk4RxF4qNt8zKA="
+    "version": "6.5.2",
+    "url": "mirror://kde/stable/plasma/6.5.2/kmenuedit-6.5.2.tar.xz",
+    "hash": "sha256-jmHvx08nPw2UwejXgN/kqi9Qpr6a3qaJpDZ+DyLMy1U="
   },
   "knighttime": {
-    "version": "6.5.1",
-    "url": "mirror://kde/stable/plasma/6.5.1/knighttime-6.5.1.tar.xz",
-    "hash": "sha256-Xlzj5SWZRSDm8Hni2m3wBNnk1yu1GcYAMTUF7+Q4Qgw="
+    "version": "6.5.2",
+    "url": "mirror://kde/stable/plasma/6.5.2/knighttime-6.5.2.tar.xz",
+    "hash": "sha256-z/zPpFuzAU5eAn3aqflUnIhAhHoGU5Qs7EIRS8XPnw0="
   },
   "kpipewire": {
-    "version": "6.5.1",
-    "url": "mirror://kde/stable/plasma/6.5.1/kpipewire-6.5.1.tar.xz",
-    "hash": "sha256-Tm4RImeWUA6P2bc5J06WCQ6HT43rKUxXDPMJkQd42a0="
+    "version": "6.5.2",
+    "url": "mirror://kde/stable/plasma/6.5.2/kpipewire-6.5.2.tar.xz",
+    "hash": "sha256-Wq9FfQj8Ut6iVOqlt+Bc8OkVABQR9P3W8vSqCxKQ/ok="
   },
   "krdp": {
-    "version": "6.5.1",
-    "url": "mirror://kde/stable/plasma/6.5.1/krdp-6.5.1.tar.xz",
-    "hash": "sha256-mO/GHKT8GAevIsqcUlEEd0PCe+hHDEPJZROsXi8LtDw="
+    "version": "6.5.2",
+    "url": "mirror://kde/stable/plasma/6.5.2/krdp-6.5.2.tar.xz",
+    "hash": "sha256-IKsnIvIpcQZpIAw9/DWIjOxuKzw43OEguwW5nKN9WP8="
   },
   "kscreen": {
-    "version": "6.5.1",
-    "url": "mirror://kde/stable/plasma/6.5.1/kscreen-6.5.1.tar.xz",
-    "hash": "sha256-2dMEroOMQEyHKkL7/ahyikXvQyPX4QcU0VcEZqk1OEs="
+    "version": "6.5.2",
+    "url": "mirror://kde/stable/plasma/6.5.2/kscreen-6.5.2.tar.xz",
+    "hash": "sha256-nIFP1C+XMBlvwMnmIwqFv8gATA5XMrBIedNdtNe5xGg="
   },
   "kscreenlocker": {
-    "version": "6.5.1",
-    "url": "mirror://kde/stable/plasma/6.5.1/kscreenlocker-6.5.1.tar.xz",
-    "hash": "sha256-N9+IanbW/wlKQk5YJ1/okxQDjW7CHGilunPar1fM8sc="
+    "version": "6.5.2",
+    "url": "mirror://kde/stable/plasma/6.5.2/kscreenlocker-6.5.2.tar.xz",
+    "hash": "sha256-0AmJSoiWSgxENw3dWoO3qV5k9qrS9Hsm/vfMiB0NBLY="
   },
   "ksshaskpass": {
-    "version": "6.5.1",
-    "url": "mirror://kde/stable/plasma/6.5.1/ksshaskpass-6.5.1.tar.xz",
-    "hash": "sha256-aobW64ouchh1cAv+cmT936e973HRJavYoPzRYXQIdM4="
+    "version": "6.5.2",
+    "url": "mirror://kde/stable/plasma/6.5.2/ksshaskpass-6.5.2.tar.xz",
+    "hash": "sha256-4c2svd5GS3crwpvVIN3iUDtU9+JPasnKPv1+ycqdjGI="
   },
   "ksystemstats": {
-    "version": "6.5.1",
-    "url": "mirror://kde/stable/plasma/6.5.1/ksystemstats-6.5.1.tar.xz",
-    "hash": "sha256-KJX6eX/mTBrlhvoe/R9uLuEQIG5Kc6bdreadHL0BMjQ="
+    "version": "6.5.2",
+    "url": "mirror://kde/stable/plasma/6.5.2/ksystemstats-6.5.2.tar.xz",
+    "hash": "sha256-2MJyoyQv5dCTe54wUbMCM1sw68MijoLWVJwSpOWIb8o="
   },
   "kwallet-pam": {
-    "version": "6.5.1",
-    "url": "mirror://kde/stable/plasma/6.5.1/kwallet-pam-6.5.1.tar.xz",
-    "hash": "sha256-NGCI2FVg/rhxSmxmyOeuXjC1gJYMv8aIEvJ9gFKoj7w="
+    "version": "6.5.2",
+    "url": "mirror://kde/stable/plasma/6.5.2/kwallet-pam-6.5.2.tar.xz",
+    "hash": "sha256-X8P6pZQR7tdCg9aqVMLev8fmorMIjXBRrmL99iaK6HY="
   },
   "kwayland": {
-    "version": "6.5.1",
-    "url": "mirror://kde/stable/plasma/6.5.1/kwayland-6.5.1.tar.xz",
-    "hash": "sha256-ViLuJRfsgOncYCA+BLWtur0M6t380oLES4VCZEuAh2c="
+    "version": "6.5.2",
+    "url": "mirror://kde/stable/plasma/6.5.2/kwayland-6.5.2.tar.xz",
+    "hash": "sha256-qmPjdT4kHzlV64Bq6Rrx85Y+QuxzHyuKIzARm2XLVXo="
   },
   "kwayland-integration": {
-    "version": "6.5.1",
-    "url": "mirror://kde/stable/plasma/6.5.1/kwayland-integration-6.5.1.tar.xz",
-    "hash": "sha256-XOSNwGHrx5r/P0WBZcat7NNFFxFnkWv9Nf4Rn5klYro="
+    "version": "6.5.2",
+    "url": "mirror://kde/stable/plasma/6.5.2/kwayland-integration-6.5.2.tar.xz",
+    "hash": "sha256-TRCULpmoY3aEoT4b5HIeIFdEgrUr8b6yXRf99QG9XQY="
   },
   "kwin": {
-    "version": "6.5.1",
-    "url": "mirror://kde/stable/plasma/6.5.1/kwin-6.5.1.tar.xz",
-    "hash": "sha256-xDagByiELpL2W+tlWOBXdUhF9GNOW+wpFKLRsbOLyvs="
+    "version": "6.5.2",
+    "url": "mirror://kde/stable/plasma/6.5.2/kwin-6.5.2.tar.xz",
+    "hash": "sha256-O+DVaf40La3e6Fm6tq79oy1wVrYB6EA46K+SWT8UB3Q="
   },
   "kwin-x11": {
-    "version": "6.5.1",
-    "url": "mirror://kde/stable/plasma/6.5.1/kwin-x11-6.5.1.tar.xz",
-    "hash": "sha256-8X78YWnPFB99DG+ocb1j+mn+PunXDxxRVFDwol3OShI="
+    "version": "6.5.2",
+    "url": "mirror://kde/stable/plasma/6.5.2/kwin-x11-6.5.2.tar.xz",
+    "hash": "sha256-Yy5rFMfTArbv7GKrCEJqkkynIMtvsgfw+SLln39oklY="
   },
   "kwrited": {
-    "version": "6.5.1",
-    "url": "mirror://kde/stable/plasma/6.5.1/kwrited-6.5.1.tar.xz",
-    "hash": "sha256-CuPbsbWjuk4EkOrv1OJOZbcDvQv9cn5hNSgOXqTOSBY="
+    "version": "6.5.2",
+    "url": "mirror://kde/stable/plasma/6.5.2/kwrited-6.5.2.tar.xz",
+    "hash": "sha256-AJVfKaxwbM6qYDhz80NHQ5VtrERNHJDYUnqj87MrCYk="
   },
   "layer-shell-qt": {
-    "version": "6.5.1",
-    "url": "mirror://kde/stable/plasma/6.5.1/layer-shell-qt-6.5.1.tar.xz",
-    "hash": "sha256-9zZ9afjRMy3X3GMpUhQl/ru4E/qn8Jp6bhA9Qb+3CsI="
+    "version": "6.5.2",
+    "url": "mirror://kde/stable/plasma/6.5.2/layer-shell-qt-6.5.2.tar.xz",
+    "hash": "sha256-RTC7iOP7K2NYuoFpoMg5ItnbwzIQ+NjSt9BHndRJYz0="
   },
   "libkscreen": {
-    "version": "6.5.1",
-    "url": "mirror://kde/stable/plasma/6.5.1/libkscreen-6.5.1.tar.xz",
-    "hash": "sha256-k4wPRsM3OGc/drZKb3Unh3eGkfpOHRTHAh5uTO+Cbco="
+    "version": "6.5.2",
+    "url": "mirror://kde/stable/plasma/6.5.2/libkscreen-6.5.2.tar.xz",
+    "hash": "sha256-KAmXVDSKfTr3TXm0Q9f96OaisyxuVJG1IBgNZdHhumE="
   },
   "libksysguard": {
-    "version": "6.5.1",
-    "url": "mirror://kde/stable/plasma/6.5.1/libksysguard-6.5.1.tar.xz",
-    "hash": "sha256-xO4fo0qS1TIUAUE5hBbV9yUmfIrutg+7mWmJbMzIHC8="
+    "version": "6.5.2",
+    "url": "mirror://kde/stable/plasma/6.5.2/libksysguard-6.5.2.tar.xz",
+    "hash": "sha256-TSOiKHHKlHz2/Loh47xNGr0WqrsvchGZ36NP0z+JRfs="
   },
   "libplasma": {
-    "version": "6.5.1",
-    "url": "mirror://kde/stable/plasma/6.5.1/libplasma-6.5.1.tar.xz",
-    "hash": "sha256-UvIXUqOUfPVCvsO30+WXnXzcFSt7R/5kk7itsFHVihg="
+    "version": "6.5.2",
+    "url": "mirror://kde/stable/plasma/6.5.2/libplasma-6.5.2.tar.xz",
+    "hash": "sha256-GU/P2XK3wIguiFKGA9iu9pqgpe8ZlzC/Wx4zAi8h5uE="
   },
   "milou": {
-    "version": "6.5.1",
-    "url": "mirror://kde/stable/plasma/6.5.1/milou-6.5.1.tar.xz",
-    "hash": "sha256-vtlXntxcvjcCqNZkGSD07ANgXx6NTyPHixg18HzncTQ="
+    "version": "6.5.2",
+    "url": "mirror://kde/stable/plasma/6.5.2/milou-6.5.2.tar.xz",
+    "hash": "sha256-hLN5xBoVTqJMAiPEbLf5HqVBDyejz/AStK7cOEHnm70="
   },
   "ocean-sound-theme": {
-    "version": "6.5.1",
-    "url": "mirror://kde/stable/plasma/6.5.1/ocean-sound-theme-6.5.1.tar.xz",
-    "hash": "sha256-vncLjtOad9ZES6XwpkA3IDOOiu5DjRGnDMfwh73Ixqg="
+    "version": "6.5.2",
+    "url": "mirror://kde/stable/plasma/6.5.2/ocean-sound-theme-6.5.2.tar.xz",
+    "hash": "sha256-fju1kwnlT4qj5jA6cNrA66kWYuCgcJ0EH9Bzci8G7pE="
   },
   "oxygen": {
-    "version": "6.5.1",
-    "url": "mirror://kde/stable/plasma/6.5.1/oxygen-6.5.1.tar.xz",
-    "hash": "sha256-vxV5odEM/ncTMS5f8hvK6fk5i5CFIolmrGqmlmq+rwo="
+    "version": "6.5.2",
+    "url": "mirror://kde/stable/plasma/6.5.2/oxygen-6.5.2.tar.xz",
+    "hash": "sha256-00nHko8GiYIze7RUgewZ2UKmj0fg8KJeuDnqL/NYVWo="
   },
   "oxygen-sounds": {
-    "version": "6.5.1",
-    "url": "mirror://kde/stable/plasma/6.5.1/oxygen-sounds-6.5.1.tar.xz",
-    "hash": "sha256-pkqkMjSSrgn+le8TSjtKrXKg68RD7L5uI5W6q/awmK8="
+    "version": "6.5.2",
+    "url": "mirror://kde/stable/plasma/6.5.2/oxygen-sounds-6.5.2.tar.xz",
+    "hash": "sha256-EPWqgfxNIUhCKu6OBpKI1SJnISPjEId90hBUN7ai5hc="
   },
   "plasma-activities": {
-    "version": "6.5.1",
-    "url": "mirror://kde/stable/plasma/6.5.1/plasma-activities-6.5.1.tar.xz",
-    "hash": "sha256-Hz46eBr0UQAVTIT7jIuv8FVo5ApMFGvyDSwAoW/iQdE="
+    "version": "6.5.2",
+    "url": "mirror://kde/stable/plasma/6.5.2/plasma-activities-6.5.2.tar.xz",
+    "hash": "sha256-OXg9Mk88A0BFIbSSZNNBNXVtALzq1GF3pLmJ+L6nRJo="
   },
   "plasma-activities-stats": {
-    "version": "6.5.1",
-    "url": "mirror://kde/stable/plasma/6.5.1/plasma-activities-stats-6.5.1.tar.xz",
-    "hash": "sha256-H2vfj9mXTAq4aM42fk9rm/EO1IzWak5bgusJ2xKQcBc="
+    "version": "6.5.2",
+    "url": "mirror://kde/stable/plasma/6.5.2/plasma-activities-stats-6.5.2.tar.xz",
+    "hash": "sha256-uaZbFk7XowEhGOCJFnDKXoKHssuPQvVi3H9kmFL0kAA="
   },
   "plasma-browser-integration": {
-    "version": "6.5.1",
-    "url": "mirror://kde/stable/plasma/6.5.1/plasma-browser-integration-6.5.1.tar.xz",
-    "hash": "sha256-bjrq5mwWJ9SSHPBtpNs7/b6F+hq/wgx7xTg20M6uIi4="
+    "version": "6.5.2",
+    "url": "mirror://kde/stable/plasma/6.5.2/plasma-browser-integration-6.5.2.tar.xz",
+    "hash": "sha256-gVtIMUrwSqvnghJe+eut59UIedqe471+2yOEnNpmAqs="
   },
   "plasma-desktop": {
-    "version": "6.5.1",
-    "url": "mirror://kde/stable/plasma/6.5.1/plasma-desktop-6.5.1.tar.xz",
-    "hash": "sha256-VU3r3ENWYUUNIrv+EqlBwL/4IjqmYpIL9fAb4MKvPx8="
+    "version": "6.5.2",
+    "url": "mirror://kde/stable/plasma/6.5.2/plasma-desktop-6.5.2.tar.xz",
+    "hash": "sha256-sLKzNR/I5vU/BnPnu04HctnfYg6dPeZeZR09cDBselg="
   },
   "plasma-dialer": {
-    "version": "6.5.1",
-    "url": "mirror://kde/stable/plasma/6.5.1/plasma-dialer-6.5.1.tar.xz",
-    "hash": "sha256-ohwRgQIIxSw9iCW1cr1xPWaXsctP6xQG/LkNOBR/jhQ="
+    "version": "6.5.2",
+    "url": "mirror://kde/stable/plasma/6.5.2/plasma-dialer-6.5.2.tar.xz",
+    "hash": "sha256-Sr/LxXutBI5pAv6s2uDtCGnLBr6fkgTQ89Mq4TrWeHg="
   },
   "plasma-disks": {
-    "version": "6.5.1",
-    "url": "mirror://kde/stable/plasma/6.5.1/plasma-disks-6.5.1.tar.xz",
-    "hash": "sha256-/g6LsGG+wiXYs0gNFsnYvunwYG8HT6UWV1f0jnIOQUM="
+    "version": "6.5.2",
+    "url": "mirror://kde/stable/plasma/6.5.2/plasma-disks-6.5.2.tar.xz",
+    "hash": "sha256-msmFPznZ1Npyt/sP2FimSvmSuWprwl6BtVEZiN31HXs="
   },
   "plasma-firewall": {
-    "version": "6.5.1",
-    "url": "mirror://kde/stable/plasma/6.5.1/plasma-firewall-6.5.1.tar.xz",
-    "hash": "sha256-61e9xjoyYWfJohxfM8yyXrB+1Kd0ODU+7zpfCC+EKoY="
+    "version": "6.5.2",
+    "url": "mirror://kde/stable/plasma/6.5.2/plasma-firewall-6.5.2.tar.xz",
+    "hash": "sha256-2hMkTe+ntKtu+1kHIQmo0zJ6fshR0V5Ho7wauhVaQd8="
   },
   "plasma-integration": {
-    "version": "6.5.1",
-    "url": "mirror://kde/stable/plasma/6.5.1/plasma-integration-6.5.1.tar.xz",
-    "hash": "sha256-YnEY51CVNdtBYN1LCUcA+V3PI5ILGPDVFOW0YwMzVDM="
+    "version": "6.5.2",
+    "url": "mirror://kde/stable/plasma/6.5.2/plasma-integration-6.5.2.tar.xz",
+    "hash": "sha256-ihP8/Vphz5/2g3VP5wE+JPIoW4859nmbod97ye5ffuQ="
   },
   "plasma-mobile": {
-    "version": "6.5.1",
-    "url": "mirror://kde/stable/plasma/6.5.1/plasma-mobile-6.5.1.tar.xz",
-    "hash": "sha256-BC7NnyvgMr1b+Ui4QYu0D0w9ysaN78Kvq+iHGnj7TI4="
+    "version": "6.5.2",
+    "url": "mirror://kde/stable/plasma/6.5.2/plasma-mobile-6.5.2.tar.xz",
+    "hash": "sha256-bspdBG7Uas2u3GShUIwG6BzJogWgyhYJ6IqU6QeLgGc="
   },
   "plasma-nano": {
-    "version": "6.5.1",
-    "url": "mirror://kde/stable/plasma/6.5.1/plasma-nano-6.5.1.tar.xz",
-    "hash": "sha256-KCeNaa09wjkpZTbej+5CJTHvan8emzZwsAAqWAZEyYg="
+    "version": "6.5.2",
+    "url": "mirror://kde/stable/plasma/6.5.2/plasma-nano-6.5.2.tar.xz",
+    "hash": "sha256-wjzWhBCqU7CAmWhPDCg4RH24FhX79o2pN95uW4VUsgM="
   },
   "plasma-nm": {
-    "version": "6.5.1",
-    "url": "mirror://kde/stable/plasma/6.5.1/plasma-nm-6.5.1.tar.xz",
-    "hash": "sha256-xPZUtUc62W8xGeylc6Gk7F7eCl9hKbLIt+sCMP3rPpw="
+    "version": "6.5.2",
+    "url": "mirror://kde/stable/plasma/6.5.2/plasma-nm-6.5.2.tar.xz",
+    "hash": "sha256-58Ppw4m45tjerF2eOhA74JIRH8/o3sVxg1agf7p4f9w="
   },
   "plasma-pa": {
-    "version": "6.5.1",
-    "url": "mirror://kde/stable/plasma/6.5.1/plasma-pa-6.5.1.tar.xz",
-    "hash": "sha256-oNip/KNERP6jRqHcIWYjNf+CrLn9Ba9FfeBun6bUB80="
+    "version": "6.5.2",
+    "url": "mirror://kde/stable/plasma/6.5.2/plasma-pa-6.5.2.tar.xz",
+    "hash": "sha256-hReGSd+zf2XYON5UFRsT8KFFxBesyHm1P2L0ptLwQaE="
   },
   "plasma-sdk": {
-    "version": "6.5.1",
-    "url": "mirror://kde/stable/plasma/6.5.1/plasma-sdk-6.5.1.tar.xz",
-    "hash": "sha256-MImo+N0mvSI7zRxj9GNPLr9lVH1M7QIxYTeodUxWQ4c="
+    "version": "6.5.2",
+    "url": "mirror://kde/stable/plasma/6.5.2/plasma-sdk-6.5.2.tar.xz",
+    "hash": "sha256-EgWo57nBxQ7LKjBWLEU6Mge9e/rmhufrzyCrkZOvIj0="
   },
   "plasma-systemmonitor": {
-    "version": "6.5.1",
-    "url": "mirror://kde/stable/plasma/6.5.1/plasma-systemmonitor-6.5.1.tar.xz",
-    "hash": "sha256-ZwiX9A8NxkcL6Hya3zbnFPpTavMy28Rmzax9+ce0Yp8="
+    "version": "6.5.2",
+    "url": "mirror://kde/stable/plasma/6.5.2/plasma-systemmonitor-6.5.2.tar.xz",
+    "hash": "sha256-CjMpu9ex9MunQ000eJXH7hgUuwZD0SALv+D/HPi8yiE="
   },
   "plasma-thunderbolt": {
-    "version": "6.5.1",
-    "url": "mirror://kde/stable/plasma/6.5.1/plasma-thunderbolt-6.5.1.tar.xz",
-    "hash": "sha256-pdfEjdQ5b4rnp89BCLs7GB6RD60hHIQogjMzOBTJtlY="
+    "version": "6.5.2",
+    "url": "mirror://kde/stable/plasma/6.5.2/plasma-thunderbolt-6.5.2.tar.xz",
+    "hash": "sha256-V23b746OP6RNCQwj3DvT5eclgkr5Ih/dU1rUj6J/l7A="
   },
   "plasma-vault": {
-    "version": "6.5.1",
-    "url": "mirror://kde/stable/plasma/6.5.1/plasma-vault-6.5.1.tar.xz",
-    "hash": "sha256-k08VPD0hieSjU4YqWXF4Zszw/fOsvkdWyEruCGEuhUg="
+    "version": "6.5.2",
+    "url": "mirror://kde/stable/plasma/6.5.2/plasma-vault-6.5.2.tar.xz",
+    "hash": "sha256-wFX4WGh+tvYibTjPhFW99VEG6e+mvbPXsDuQqf+mzmk="
   },
   "plasma-welcome": {
-    "version": "6.5.1",
-    "url": "mirror://kde/stable/plasma/6.5.1/plasma-welcome-6.5.1.tar.xz",
-    "hash": "sha256-KgG52Y2NBPnFqOcDT+Tuq+FRuvrZP3Eym2psD4hwLnM="
+    "version": "6.5.2",
+    "url": "mirror://kde/stable/plasma/6.5.2/plasma-welcome-6.5.2.tar.xz",
+    "hash": "sha256-gJhnSo+0yycl3DwHDol9hHBHaVk2FZsASNXV0aA2lWM="
   },
   "plasma-workspace": {
-    "version": "6.5.1",
-    "url": "mirror://kde/stable/plasma/6.5.1/plasma-workspace-6.5.1.tar.xz",
-    "hash": "sha256-e+2icLSptdmoAWvw43MimvD+4CQkIxiuL5RcwyuAfKI="
+    "version": "6.5.2",
+    "url": "mirror://kde/stable/plasma/6.5.2/plasma-workspace-6.5.2.tar.xz",
+    "hash": "sha256-i/f6U7M+J0SOKxUfX8CGzsxdf1FjxKnY8Th15WduC6Y="
   },
   "plasma-workspace-wallpapers": {
-    "version": "6.5.1",
-    "url": "mirror://kde/stable/plasma/6.5.1/plasma-workspace-wallpapers-6.5.1.tar.xz",
-    "hash": "sha256-AlkQ+7dpRilxTxfgfc4niA2dozqPPQHAuq5mPpQVals="
+    "version": "6.5.2",
+    "url": "mirror://kde/stable/plasma/6.5.2/plasma-workspace-wallpapers-6.5.2.tar.xz",
+    "hash": "sha256-BawdOsYHVjvxjeXOxJ9sClv1HILmuL9EZohuDRnTWTs="
   },
   "plasma5support": {
-    "version": "6.5.1",
-    "url": "mirror://kde/stable/plasma/6.5.1/plasma5support-6.5.1.tar.xz",
-    "hash": "sha256-cLn5YSLxnO+kyl77aZC5aJ4onphq9snj7KTnTPVZ0nk="
+    "version": "6.5.2",
+    "url": "mirror://kde/stable/plasma/6.5.2/plasma5support-6.5.2.tar.xz",
+    "hash": "sha256-gRVRyYxL8EK3keJjWpAP52qvKw3HG1TeyA+cOH90uO8="
   },
   "plymouth-kcm": {
-    "version": "6.5.1",
-    "url": "mirror://kde/stable/plasma/6.5.1/plymouth-kcm-6.5.1.tar.xz",
-    "hash": "sha256-LN0hfUkMIzLHXdhS3+WnZ+JNXc4Ot55HsDsp+kjYpmM="
+    "version": "6.5.2",
+    "url": "mirror://kde/stable/plasma/6.5.2/plymouth-kcm-6.5.2.tar.xz",
+    "hash": "sha256-CdRfq03ykcO/58b8FC4uomReON/UWZZ1zRpOzBRmOPA="
   },
   "polkit-kde-agent-1": {
-    "version": "6.5.1",
-    "url": "mirror://kde/stable/plasma/6.5.1/polkit-kde-agent-1-6.5.1.tar.xz",
-    "hash": "sha256-D+hTTQ/yazWUlIM3Qi3yAavAhwSD3bEOifatuZJMbWI="
+    "version": "6.5.2",
+    "url": "mirror://kde/stable/plasma/6.5.2/polkit-kde-agent-1-6.5.2.tar.xz",
+    "hash": "sha256-NRzNYj/uhzwdenD0DgoFv5hOrRR5HNkleyt73S3cBMw="
   },
   "powerdevil": {
-    "version": "6.5.1",
-    "url": "mirror://kde/stable/plasma/6.5.1/powerdevil-6.5.1.tar.xz",
-    "hash": "sha256-UZnkM1StUkGaH1PmoVsWcjuPf3N2ouR2bjqSC337dD8="
+    "version": "6.5.2",
+    "url": "mirror://kde/stable/plasma/6.5.2/powerdevil-6.5.2.tar.xz",
+    "hash": "sha256-fP6wi+s8xErGrlJWE830CFXdETcIOwUNxeZdN2TL9Ms="
   },
   "print-manager": {
-    "version": "6.5.1",
-    "url": "mirror://kde/stable/plasma/6.5.1/print-manager-6.5.1.tar.xz",
-    "hash": "sha256-anMpNCJBDNqHE/sIQQJrJxjY0pWHAKW+WtK8zHaGQRI="
+    "version": "6.5.2",
+    "url": "mirror://kde/stable/plasma/6.5.2/print-manager-6.5.2.tar.xz",
+    "hash": "sha256-Ti90yOpXgYRlJqQOwyE0UvRq+S0vsrL1vYel0OR/Eu0="
   },
   "qqc2-breeze-style": {
-    "version": "6.5.1",
-    "url": "mirror://kde/stable/plasma/6.5.1/qqc2-breeze-style-6.5.1.tar.xz",
-    "hash": "sha256-jKOgmWpNzgbJphmYr+FAIB9gwBGaA3rrvAf8PXoo0KA="
+    "version": "6.5.2",
+    "url": "mirror://kde/stable/plasma/6.5.2/qqc2-breeze-style-6.5.2.tar.xz",
+    "hash": "sha256-1Ug9q2fFeCMMfnjJ+lS7kA2eGTVvkVBY5IKoTZGVbIE="
   },
   "sddm-kcm": {
-    "version": "6.5.1",
-    "url": "mirror://kde/stable/plasma/6.5.1/sddm-kcm-6.5.1.tar.xz",
-    "hash": "sha256-HYgzqCLhg7vq2Z7HaECsLU7RMZ6CNeiocZ8xxwNEk9E="
+    "version": "6.5.2",
+    "url": "mirror://kde/stable/plasma/6.5.2/sddm-kcm-6.5.2.tar.xz",
+    "hash": "sha256-w5E/2Z+vRLwdKKDmQxbHvfwBmzjNfrgIABRuDH811yk="
   },
   "spacebar": {
-    "version": "6.5.1",
-    "url": "mirror://kde/stable/plasma/6.5.1/spacebar-6.5.1.tar.xz",
-    "hash": "sha256-rBx6xeWY24v1IESCv7osWY+p4jxhSLJVjdqfHeZHCbw="
+    "version": "6.5.2",
+    "url": "mirror://kde/stable/plasma/6.5.2/spacebar-6.5.2.tar.xz",
+    "hash": "sha256-IxRtwvvg2AVzsVilWZOKiObVpEBdOVgrM2V6guMnUso="
   },
   "spectacle": {
-    "version": "6.5.1",
-    "url": "mirror://kde/stable/plasma/6.5.1/spectacle-6.5.1.tar.xz",
-    "hash": "sha256-pG0uZ/ujsSnCUScbxsJGMyOAHKVWajyFRVMH0fP78Lo="
+    "version": "6.5.2",
+    "url": "mirror://kde/stable/plasma/6.5.2/spectacle-6.5.2.tar.xz",
+    "hash": "sha256-RkH7Fk3bPP3vd1l9jbdSGODIt6tjwL38IMoMeiQgmS4="
   },
   "systemsettings": {
-    "version": "6.5.1",
-    "url": "mirror://kde/stable/plasma/6.5.1/systemsettings-6.5.1.tar.xz",
-    "hash": "sha256-SPlwgXloDwJ08RlFedkUsWXcIcM7BY3h0hAkCgdhxjY="
+    "version": "6.5.2",
+    "url": "mirror://kde/stable/plasma/6.5.2/systemsettings-6.5.2.tar.xz",
+    "hash": "sha256-9vOyGSFg8IyCnAD+TAMV+cBiiNTE2vKHFB4R6D2KS84="
   },
   "wacomtablet": {
-    "version": "6.5.1",
-    "url": "mirror://kde/stable/plasma/6.5.1/wacomtablet-6.5.1.tar.xz",
-    "hash": "sha256-lCG21PeqOcwosg0Rh+w9mN4ChfhYHo4VwQfHIjSCaIs="
+    "version": "6.5.2",
+    "url": "mirror://kde/stable/plasma/6.5.2/wacomtablet-6.5.2.tar.xz",
+    "hash": "sha256-wA1Zo3rYbWim9fESCwm02Ub6HNjEjFddZnH4VmR5vGM="
   },
   "xdg-desktop-portal-kde": {
-    "version": "6.5.1",
-    "url": "mirror://kde/stable/plasma/6.5.1/xdg-desktop-portal-kde-6.5.1.tar.xz",
-    "hash": "sha256-+qFye0L1+XGNz+3C+5lgaG+NkznZlXXABnkymP2Zrlo="
+    "version": "6.5.2",
+    "url": "mirror://kde/stable/plasma/6.5.2/xdg-desktop-portal-kde-6.5.2.tar.xz",
+    "hash": "sha256-ai6dwu0QV9+DaAI+o2mKzzCS5N7jHf/zC5X6gb16skk="
   }
 }
\ No newline at end of file
