From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages: Plasma 6.7.3 -> 6.7.4
Date: Tue, 04 Aug 2026 11:45:47 +0000
Message-ID: <549118.patch.8895a364e726@nixpkgs.nixlore.dev>
In-Reply-To: <549118@nixpkgs.nixlore.dev>
References: <549118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549118/commits/8895a364e726177e4b1ea538a1e0d9eed5d81043
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/generated/sources/plasma.json | 450 ++++++++++++-------------
 1 file changed, 225 insertions(+), 225 deletions(-)

diff --git a/pkgs/kde/generated/sources/plasma.json b/pkgs/kde/generated/sources/plasma.json
index 9865bb76459d..5bfd0cf29b94 100644
--- a/pkgs/kde/generated/sources/plasma.json
+++ b/pkgs/kde/generated/sources/plasma.json
@@ -1,377 +1,377 @@
 {
   "aurorae": {
-    "version": "6.7.3",
-    "url": "mirror://kde/stable/plasma/6.7.3/aurorae-6.7.3.tar.xz",
-    "hash": "sha256-p5U+jGXKZToBAl92qgbOwTxAmZZl95JR8Ab28BJI7Ow="
+    "version": "6.7.4",
+    "url": "mirror://kde/stable/plasma/6.7.4/aurorae-6.7.4.tar.xz",
+    "hash": "sha256-sc7qGW/JWtsUGRfiMPsmCZINQgqdskUeuKaQObTJZiM="
   },
   "bluedevil": {
-    "version": "6.7.3",
-    "url": "mirror://kde/stable/plasma/6.7.3/bluedevil-6.7.3.tar.xz",
-    "hash": "sha256-8ciQQrUTmixvXGjFdMiD/T+0JZr4wH2slmz8ZeGT3NE="
+    "version": "6.7.4",
+    "url": "mirror://kde/stable/plasma/6.7.4/bluedevil-6.7.4.tar.xz",
+    "hash": "sha256-iju30wBbCgGvFxvbQb7OzVhI3nXEpNaNOZpJxRd5FlI="
   },
   "breeze": {
-    "version": "6.7.3",
-    "url": "mirror://kde/stable/plasma/6.7.3/breeze-6.7.3.tar.xz",
-    "hash": "sha256-2FP8RaQ+ZO5tkBhgsZ54pQyKA8/pEn8qV4HVDxP/6Dg="
+    "version": "6.7.4",
+    "url": "mirror://kde/stable/plasma/6.7.4/breeze-6.7.4.tar.xz",
+    "hash": "sha256-MdyI+SSl9cl58JJ1zMiXywABvaRWBFYcjxjrNbLji1o="
   },
   "breeze-grub": {
-    "version": "6.7.3",
-    "url": "mirror://kde/stable/plasma/6.7.3/breeze-grub-6.7.3.tar.xz",
-    "hash": "sha256-sVmO8iHflWn0jpUVwoOebI/ePEZjU+kTNEqQGFZ/z0c="
+    "version": "6.7.4",
+    "url": "mirror://kde/stable/plasma/6.7.4/breeze-grub-6.7.4.tar.xz",
+    "hash": "sha256-pXHRV9JCtxVg9Gww/Abkud4DBlCAyvCXTaJLAOgtBag="
   },
   "breeze-gtk": {
-    "version": "6.7.3",
-    "url": "mirror://kde/stable/plasma/6.7.3/breeze-gtk-6.7.3.tar.xz",
-    "hash": "sha256-+pO2gZ3F5Ky26W7A27PU3n7r/y8d5IC+AXdqgBB6CHs="
+    "version": "6.7.4",
+    "url": "mirror://kde/stable/plasma/6.7.4/breeze-gtk-6.7.4.tar.xz",
+    "hash": "sha256-8w/FrmCAA3rY5ALlkIf3aqUnCuvH+g1dG7dECrq0ss4="
   },
   "breeze-plymouth": {
-    "version": "6.7.3",
-    "url": "mirror://kde/stable/plasma/6.7.3/breeze-plymouth-6.7.3.tar.xz",
-    "hash": "sha256-T6UQTxqQG+wHFBJevKg4HQP1K5ecHP3MRFUJDRoR7yc="
+    "version": "6.7.4",
+    "url": "mirror://kde/stable/plasma/6.7.4/breeze-plymouth-6.7.4.tar.xz",
+    "hash": "sha256-L95FqWz+HXMKTpncyJFWcZdTLSGE7ILHGNOIksc5tqw="
   },
   "discover": {
-    "version": "6.7.3",
-    "url": "mirror://kde/stable/plasma/6.7.3/discover-6.7.3.tar.xz",
-    "hash": "sha256-8oxHVp3f/ZXBCV6mxzz+AaaUO7s75dgVjVQxxENDnxw="
+    "version": "6.7.4",
+    "url": "mirror://kde/stable/plasma/6.7.4/discover-6.7.4.tar.xz",
+    "hash": "sha256-+LgJyaqiXB1jawvfFE2Ho+5lnV2A8mlh0xFqYn/vhZ0="
   },
   "drkonqi": {
-    "version": "6.7.3",
-    "url": "mirror://kde/stable/plasma/6.7.3/drkonqi-6.7.3.tar.xz",
-    "hash": "sha256-0uLBWMDj9+R/GiUpwwyv/Dv/Gqg5jdbf+MlkUkT5ziY="
+    "version": "6.7.4",
+    "url": "mirror://kde/stable/plasma/6.7.4/drkonqi-6.7.4.tar.xz",
+    "hash": "sha256-x/lAK3oy4HeyPTTQg5Jrx6ePGLkxhFEN7z/MMlMtaVk="
   },
   "flatpak-kcm": {
-    "version": "6.7.3",
-    "url": "mirror://kde/stable/plasma/6.7.3/flatpak-kcm-6.7.3.tar.xz",
-    "hash": "sha256-ADdm/seYB/htw9UEv4iNqdNx67jdCukoDfmzjtBT/tI="
+    "version": "6.7.4",
+    "url": "mirror://kde/stable/plasma/6.7.4/flatpak-kcm-6.7.4.tar.xz",
+    "hash": "sha256-ETO0Dk1/rSNJqEteDxKsqqIqCUD6T8FQDix5SCU14hk="
   },
   "kactivitymanagerd": {
-    "version": "6.7.3",
-    "url": "mirror://kde/stable/plasma/6.7.3/kactivitymanagerd-6.7.3.tar.xz",
-    "hash": "sha256-UzbZrd68iehdO2E/8RNsfIQvdMqYbdHUbAovdzPcCVo="
+    "version": "6.7.4",
+    "url": "mirror://kde/stable/plasma/6.7.4/kactivitymanagerd-6.7.4.tar.xz",
+    "hash": "sha256-sunCU33cwkN3TUE1VCgzUWfCu46fxIFDxORnUoU2yH8="
   },
   "kde-cli-tools": {
-    "version": "6.7.3",
-    "url": "mirror://kde/stable/plasma/6.7.3/kde-cli-tools-6.7.3.tar.xz",
-    "hash": "sha256-8u8t+Cm1Y2XoZO7MjVBA2bJYOtuP5nMjT4P1gdiQifE="
+    "version": "6.7.4",
+    "url": "mirror://kde/stable/plasma/6.7.4/kde-cli-tools-6.7.4.tar.xz",
+    "hash": "sha256-m5NzDL6p7s0rF8hGA8FJbRjQh0nShh+Hp1UvRj167LA="
   },
   "kde-gtk-config": {
-    "version": "6.7.3",
-    "url": "mirror://kde/stable/plasma/6.7.3/kde-gtk-config-6.7.3.tar.xz",
-    "hash": "sha256-wHZx76h5iI6BvdrkEbyyWoHuOEU7TuLGheWGT6Mp1hQ="
+    "version": "6.7.4",
+    "url": "mirror://kde/stable/plasma/6.7.4/kde-gtk-config-6.7.4.tar.xz",
+    "hash": "sha256-Uuqx6fceCpLVQu4cxlWJXtS5manjlNRo9O8sg48Mc5s="
   },
   "kdecoration": {
-    "version": "6.7.3",
-    "url": "mirror://kde/stable/plasma/6.7.3/kdecoration-6.7.3.tar.xz",
-    "hash": "sha256-aWkHE9IhYyPa6W1h104Ie9nl5bPv/PHFT3o+gjZy0Oc="
+    "version": "6.7.4",
+    "url": "mirror://kde/stable/plasma/6.7.4/kdecoration-6.7.4.tar.xz",
+    "hash": "sha256-rzZrq6hpThYiaESpS0dypjp+jY1D5MGVAhXrFjtMpZA="
   },
   "kdeplasma-addons": {
-    "version": "6.7.3",
-    "url": "mirror://kde/stable/plasma/6.7.3/kdeplasma-addons-6.7.3.tar.xz",
-    "hash": "sha256-eoaZSv6R9U/FYkzF8+kgZMK015AEfmV8kwO/AbSWbKg="
+    "version": "6.7.4",
+    "url": "mirror://kde/stable/plasma/6.7.4/kdeplasma-addons-6.7.4.tar.xz",
+    "hash": "sha256-UJjCi35ODByTINsowud48+zVxi1lXJWYOZP2YAOYDsE="
   },
   "kgamma": {
-    "version": "6.7.3",
-    "url": "mirror://kde/stable/plasma/6.7.3/kgamma-6.7.3.tar.xz",
-    "hash": "sha256-HN9bYzQ+oFJacmQt2ISXhiiQYVUkJJUglgO9bXayA6A="
+    "version": "6.7.4",
+    "url": "mirror://kde/stable/plasma/6.7.4/kgamma-6.7.4.tar.xz",
+    "hash": "sha256-sI0uunFIZ3mA07YHskD/xwte0K4USUVykL5eWxGz2IY="
   },
   "kglobalacceld": {
-    "version": "6.7.3",
-    "url": "mirror://kde/stable/plasma/6.7.3/kglobalacceld-6.7.3.tar.xz",
-    "hash": "sha256-zZQNIbsFDW7midWWLTEpLFLzHPqSEep4nb7U/wUCLx0="
+    "version": "6.7.4",
+    "url": "mirror://kde/stable/plasma/6.7.4/kglobalacceld-6.7.4.tar.xz",
+    "hash": "sha256-U4+IPnsEOX0MWxdW51ARcCL+agOkO6iQ9l1i4s9F54M="
   },
   "kinfocenter": {
-    "version": "6.7.3",
-    "url": "mirror://kde/stable/plasma/6.7.3/kinfocenter-6.7.3.tar.xz",
-    "hash": "sha256-Q2636V4GHr3bhNDlG1q/R3paOyaYRi6iR+prpjOohlU="
+    "version": "6.7.4",
+    "url": "mirror://kde/stable/plasma/6.7.4/kinfocenter-6.7.4.tar.xz",
+    "hash": "sha256-uC9/rmlBq54DJ6BXmtpRsSrTxaT6X82CcscK6gmh/yM="
   },
   "kmenuedit": {
-    "version": "6.7.3",
-    "url": "mirror://kde/stable/plasma/6.7.3/kmenuedit-6.7.3.tar.xz",
-    "hash": "sha256-3ZLunDvz/ebXvEmQRTucciOLUbhtUQ2UPWi7HRYC4uw="
+    "version": "6.7.4",
+    "url": "mirror://kde/stable/plasma/6.7.4/kmenuedit-6.7.4.tar.xz",
+    "hash": "sha256-vI2u1chZkE5YDKhBW4iDb83hmJV/pnK1so3kAXOYsMM="
   },
   "knighttime": {
-    "version": "6.7.3",
-    "url": "mirror://kde/stable/plasma/6.7.3/knighttime-6.7.3.tar.xz",
-    "hash": "sha256-Iilc82QOFesE0oNQk0odRXpOxXgDOvjCiUi9EKjHU4c="
+    "version": "6.7.4",
+    "url": "mirror://kde/stable/plasma/6.7.4/knighttime-6.7.4.tar.xz",
+    "hash": "sha256-3zZ0iPCHiXFWUj6pjNI5KXZC3hDl4FO45yVelOeTXt4="
   },
   "kpipewire": {
-    "version": "6.7.3",
-    "url": "mirror://kde/stable/plasma/6.7.3/kpipewire-6.7.3.tar.xz",
-    "hash": "sha256-tiLz0tjUOvF5UQPse0a5DxGvVZJFyfE3H71WY9DY7jM="
+    "version": "6.7.4",
+    "url": "mirror://kde/stable/plasma/6.7.4/kpipewire-6.7.4.tar.xz",
+    "hash": "sha256-ICCmqUu3cm7GgATHlGrX9u1FDc7o9Oi3EMNoB1Wvsas="
   },
   "krdp": {
-    "version": "6.7.3",
-    "url": "mirror://kde/stable/plasma/6.7.3/krdp-6.7.3.tar.xz",
-    "hash": "sha256-TYAZsAsg6R6E802g1Ty8wrGuWleh9DekJsZzX8+kFNA="
+    "version": "6.7.4",
+    "url": "mirror://kde/stable/plasma/6.7.4/krdp-6.7.4.tar.xz",
+    "hash": "sha256-3ZUokr+v0GKB/Z/SOftfO1gH8/NGvkVlVAYRg4gav4s="
   },
   "kscreen": {
-    "version": "6.7.3",
-    "url": "mirror://kde/stable/plasma/6.7.3/kscreen-6.7.3.tar.xz",
-    "hash": "sha256-3+anJN11jV2VElYvWVWZRMXJTh0qJZ0P1h2Ot0Q580w="
+    "version": "6.7.4",
+    "url": "mirror://kde/stable/plasma/6.7.4/kscreen-6.7.4.tar.xz",
+    "hash": "sha256-iRjJcK42PHwbjbdrIdyWkWK19BNT/Yi96GZ7RlNuuKY="
   },
   "kscreenlocker": {
-    "version": "6.7.3",
-    "url": "mirror://kde/stable/plasma/6.7.3/kscreenlocker-6.7.3.tar.xz",
-    "hash": "sha256-dtS7sSARAuG13TQULFUAa/J/PO05+mTJen9Eux5TTf4="
+    "version": "6.7.4",
+    "url": "mirror://kde/stable/plasma/6.7.4/kscreenlocker-6.7.4.tar.xz",
+    "hash": "sha256-+c1SXVAfCJMfLAtNCPU4RYiWe8ifrGLjntSuLaKSWjk="
   },
   "ksshaskpass": {
-    "version": "6.7.3",
-    "url": "mirror://kde/stable/plasma/6.7.3/ksshaskpass-6.7.3.tar.xz",
-    "hash": "sha256-0nXms0J+bxIMl/em5k2dFXgpl2oSQSd/E83vHH4rGTo="
+    "version": "6.7.4",
+    "url": "mirror://kde/stable/plasma/6.7.4/ksshaskpass-6.7.4.tar.xz",
+    "hash": "sha256-04QwYVhPJSaXcbLPcrpKkw9rIePaaXsO+dVpqZ6ZXGc="
   },
   "ksystemstats": {
-    "version": "6.7.3",
-    "url": "mirror://kde/stable/plasma/6.7.3/ksystemstats-6.7.3.tar.xz",
-    "hash": "sha256-OUptNCofiiw9YnP7hgTBgiD5E10jS9LmUe92+Z0Zwlk="
+    "version": "6.7.4",
+    "url": "mirror://kde/stable/plasma/6.7.4/ksystemstats-6.7.4.tar.xz",
+    "hash": "sha256-kZ8kNv+NqP9up9LAB72va82KLwltBUS6RQEk/6xW3JQ="
   },
   "kwallet-pam": {
-    "version": "6.7.3",
-    "url": "mirror://kde/stable/plasma/6.7.3/kwallet-pam-6.7.3.tar.xz",
-    "hash": "sha256-pyChRA7fhzTkuNTU1eqW/BSUbCHzj2pcobc42KjcWDs="
+    "version": "6.7.4",
+    "url": "mirror://kde/stable/plasma/6.7.4/kwallet-pam-6.7.4.tar.xz",
+    "hash": "sha256-JEMO9b74t8Brj2dwBYr6q4+7wWY5JTVAi04dnpmhypw="
   },
   "kwayland": {
-    "version": "6.7.3",
-    "url": "mirror://kde/stable/plasma/6.7.3/kwayland-6.7.3.tar.xz",
-    "hash": "sha256-DjMdyhKKni8LQI4QIOW2E+JNdCzBv9i7X4lFn+4Rwhc="
+    "version": "6.7.4",
+    "url": "mirror://kde/stable/plasma/6.7.4/kwayland-6.7.4.tar.xz",
+    "hash": "sha256-LLOtJgoPwHUzseDp4pTaLsm+gwlakBFA6fqxb6F6VQ0="
   },
   "kwayland-integration": {
-    "version": "6.7.3",
-    "url": "mirror://kde/stable/plasma/6.7.3/kwayland-integration-6.7.3.tar.xz",
-    "hash": "sha256-guCscD7uZbPoO0xpcwIM7gMrecLdQeQ8tl9yhtB2WWI="
+    "version": "6.7.4",
+    "url": "mirror://kde/stable/plasma/6.7.4/kwayland-integration-6.7.4.tar.xz",
+    "hash": "sha256-gfDmUnFkjGEsaJmn0tOg0Xt3iW3glpNODnk7EzdUYoI="
   },
   "kwin": {
-    "version": "6.7.3",
-    "url": "mirror://kde/stable/plasma/6.7.3/kwin-6.7.3.tar.xz",
-    "hash": "sha256-NFtF1ACITMawD0s1hcwFaqJ4DzKv4t85TSDFqYJzxVk="
+    "version": "6.7.4",
+    "url": "mirror://kde/stable/plasma/6.7.4/kwin-6.7.4.tar.xz",
+    "hash": "sha256-23p9unGqyh5SGHM7gPkKmY2E4qs25NYtDj6gA3bFgC0="
   },
   "kwin-x11": {
-    "version": "6.7.3",
-    "url": "mirror://kde/stable/plasma/6.7.3/kwin-x11-6.7.3.tar.xz",
-    "hash": "sha256-pEATYMGrgytEizYsMwnwIrMi2kxCuvzslwgSjdIprHE="
+    "version": "6.7.4",
+    "url": "mirror://kde/stable/plasma/6.7.4/kwin-x11-6.7.4.tar.xz",
+    "hash": "sha256-LEcewHZTK2V6EBdho1Ba5FIayj2QyG14PIE/QmIqHi4="
   },
   "kwrited": {
-    "version": "6.7.3",
-    "url": "mirror://kde/stable/plasma/6.7.3/kwrited-6.7.3.tar.xz",
-    "hash": "sha256-DiBpY1OpnGzE8YgkCxqbUf0Hewy7IMnVEjuaKo+3/C0="
+    "version": "6.7.4",
+    "url": "mirror://kde/stable/plasma/6.7.4/kwrited-6.7.4.tar.xz",
+    "hash": "sha256-5Va7aqCWzMFGxM3fjB6j+Z12woP5nx1h1J1OwrDp6rY="
   },
   "layer-shell-qt": {
-    "version": "6.7.3",
-    "url": "mirror://kde/stable/plasma/6.7.3/layer-shell-qt-6.7.3.tar.xz",
-    "hash": "sha256-UZJPoU0FMg6s743v6lGJXJYRe8id1wnnRTbdjs37RYE="
+    "version": "6.7.4",
+    "url": "mirror://kde/stable/plasma/6.7.4/layer-shell-qt-6.7.4.tar.xz",
+    "hash": "sha256-alsGRhlznG9KLecMVqv7rfwzTctiYVKh6BiKgHyoZWc="
   },
   "libkscreen": {
-    "version": "6.7.3",
-    "url": "mirror://kde/stable/plasma/6.7.3/libkscreen-6.7.3.tar.xz",
-    "hash": "sha256-Jt/iPyDq+VtdT6JZXVWpx0DRNW1eMXtI7esQl16mNZ4="
+    "version": "6.7.4",
+    "url": "mirror://kde/stable/plasma/6.7.4/libkscreen-6.7.4.tar.xz",
+    "hash": "sha256-9Av72DFHp8f/OH/+UFPMLqAAvbIVVaCz0G2jxZ17SXc="
   },
   "libksysguard": {
-    "version": "6.7.3",
-    "url": "mirror://kde/stable/plasma/6.7.3/libksysguard-6.7.3.tar.xz",
-    "hash": "sha256-IFnzDWhAeHBEk4cKf116oxv5WMg0dneMCL7IYw5bv80="
+    "version": "6.7.4",
+    "url": "mirror://kde/stable/plasma/6.7.4/libksysguard-6.7.4.tar.xz",
+    "hash": "sha256-OIL+c1oAET1vx1TV1CVwO6tCtru/8WeI6VrbTvEbsEw="
   },
   "libplasma": {
-    "version": "6.7.3",
-    "url": "mirror://kde/stable/plasma/6.7.3/libplasma-6.7.3.tar.xz",
-    "hash": "sha256-ljTqdDLQX8dCmlEtPOVnPYv/9Z+WGKoEAT6k8Jq4sBA="
+    "version": "6.7.4",
+    "url": "mirror://kde/stable/plasma/6.7.4/libplasma-6.7.4.tar.xz",
+    "hash": "sha256-jxh4UOoM1G5UWzN4dhn6KPaCOI5Lgo0JCgaSh0p8mVU="
   },
   "milou": {
-    "version": "6.7.3",
-    "url": "mirror://kde/stable/plasma/6.7.3/milou-6.7.3.tar.xz",
-    "hash": "sha256-ILjZ4ED/vu6+BbJ9iXWcjoyJCBq6Rj464NOEfmCtTVI="
+    "version": "6.7.4",
+    "url": "mirror://kde/stable/plasma/6.7.4/milou-6.7.4.tar.xz",
+    "hash": "sha256-iO2RGbd3xxB2V7R7aK80osLeQi9wnRQJt8LXchRj4kc="
   },
   "ocean-sound-theme": {
-    "version": "6.7.3",
-    "url": "mirror://kde/stable/plasma/6.7.3/ocean-sound-theme-6.7.3.tar.xz",
-    "hash": "sha256-mtEv2thR5p9P99lm6Lhbk8I8/HsB+QQ0kUMAxgFA6XE="
+    "version": "6.7.4",
+    "url": "mirror://kde/stable/plasma/6.7.4/ocean-sound-theme-6.7.4.tar.xz",
+    "hash": "sha256-PQNo6ZI4j84AFeNiJ3gGKmeCe2YLrmq1UehzrhijBFw="
   },
   "oxygen": {
-    "version": "6.7.3",
-    "url": "mirror://kde/stable/plasma/6.7.3/oxygen-6.7.3.tar.xz",
-    "hash": "sha256-1FN9x9WvoqdUJ4q+8yzurYLaQajIyhnmy9b2ePSa6pw="
+    "version": "6.7.4",
+    "url": "mirror://kde/stable/plasma/6.7.4/oxygen-6.7.4.tar.xz",
+    "hash": "sha256-nmSsgKAe2QQRC4gjLlCceukg1tixICiA/1V+XGIZGa8="
   },
   "oxygen-sounds": {
-    "version": "6.7.3",
-    "url": "mirror://kde/stable/plasma/6.7.3/oxygen-sounds-6.7.3.tar.xz",
-    "hash": "sha256-eZoSvDe2MMoP1lCC4ufYka/3bP34FAb/jHbOtIe81lc="
+    "version": "6.7.4",
+    "url": "mirror://kde/stable/plasma/6.7.4/oxygen-sounds-6.7.4.tar.xz",
+    "hash": "sha256-TnuUJUTl697NpesjpoWKwqlCnAxU/7qKJFXx/0ucqd4="
   },
   "plasma-activities": {
-    "version": "6.7.3",
-    "url": "mirror://kde/stable/plasma/6.7.3/plasma-activities-6.7.3.tar.xz",
-    "hash": "sha256-Op+/ADlGQnAji4Q0SxBkxX+xGmql15APCKCoaAY6Yuo="
+    "version": "6.7.4",
+    "url": "mirror://kde/stable/plasma/6.7.4/plasma-activities-6.7.4.tar.xz",
+    "hash": "sha256-+ZDohxWGx7r+NUVgmwcbFMMCEQXMkPYD2s9F4uAYXCo="
   },
   "plasma-activities-stats": {
-    "version": "6.7.3",
-    "url": "mirror://kde/stable/plasma/6.7.3/plasma-activities-stats-6.7.3.tar.xz",
-    "hash": "sha256-RIuF1WnzkS+Mk8HEEuNlUbq33+iZG6oMYgbGAiPpigg="
+    "version": "6.7.4",
+    "url": "mirror://kde/stable/plasma/6.7.4/plasma-activities-stats-6.7.4.tar.xz",
+    "hash": "sha256-mLiINyx/dMYLAq9uHKixj+gmJ0j+v14EgL0OzJ4r3e8="
   },
   "plasma-bigscreen": {
-    "version": "6.7.3",
-    "url": "mirror://kde/stable/plasma/6.7.3/plasma-bigscreen-6.7.3.tar.xz",
-    "hash": "sha256-2yE976OjqCcaVNowdgwt8BL6bukUO5D7KvBgrR+hrg4="
+    "version": "6.7.4",
+    "url": "mirror://kde/stable/plasma/6.7.4/plasma-bigscreen-6.7.4.tar.xz",
+    "hash": "sha256-X7duN3fOA71N7RGfsWnv6zCKOPQ97ACRlxWKvsE0RBw="
   },
   "plasma-browser-integration": {
-    "version": "6.7.3",
-    "url": "mirror://kde/stable/plasma/6.7.3/plasma-browser-integration-6.7.3.tar.xz",
-    "hash": "sha256-mpfsZsKbmBflCBJZt6LIl0rr9g8KoTI/P38/uyR2dNI="
+    "version": "6.7.4",
+    "url": "mirror://kde/stable/plasma/6.7.4/plasma-browser-integration-6.7.4.tar.xz",
+    "hash": "sha256-KY7l4UyTXdgRrTaGoqZCL+jS6n8LaUZZUmjGrGslIyU="
   },
   "plasma-desktop": {
-    "version": "6.7.3",
-    "url": "mirror://kde/stable/plasma/6.7.3/plasma-desktop-6.7.3.tar.xz",
-    "hash": "sha256-jBu3JbQjdejOIX+wQyytMPzKDLMV2GSzGLdrOLXwdMY="
+    "version": "6.7.4",
+    "url": "mirror://kde/stable/plasma/6.7.4/plasma-desktop-6.7.4.tar.xz",
+    "hash": "sha256-wvDCt6twy9me8X/61MMRfasS72pxeQ2jPjlog4ZHSWI="
   },
   "plasma-dialer": {
-    "version": "6.7.3",
-    "url": "mirror://kde/stable/plasma/6.7.3/plasma-dialer-6.7.3.tar.xz",
-    "hash": "sha256-+e+WIOQv2eBjlFV0pZtcRz5ASsGtVhNcETnNLnyoAvI="
+    "version": "6.7.4",
+    "url": "mirror://kde/stable/plasma/6.7.4/plasma-dialer-6.7.4.tar.xz",
+    "hash": "sha256-vvIiQ9ZLtrPt3sPbEzTZs97rwOoGXnHgWK760TUOtYc="
   },
   "plasma-disks": {
-    "version": "6.7.3",
-    "url": "mirror://kde/stable/plasma/6.7.3/plasma-disks-6.7.3.tar.xz",
-    "hash": "sha256-x6dgRYHWRrBOKqTizg4w993iBKhT3JWMyzkqz4nM4lk="
+    "version": "6.7.4",
+    "url": "mirror://kde/stable/plasma/6.7.4/plasma-disks-6.7.4.tar.xz",
+    "hash": "sha256-Iy1/Y0PlyKXFz8/04PgP39AGPkq6eevYpDHGbZpYwTo="
   },
   "plasma-firewall": {
-    "version": "6.7.3",
-    "url": "mirror://kde/stable/plasma/6.7.3/plasma-firewall-6.7.3.tar.xz",
-    "hash": "sha256-bDIutWbTbSjCN5XVdghl+tjUFB2+ODqNXt8keugw+ao="
+    "version": "6.7.4",
+    "url": "mirror://kde/stable/plasma/6.7.4/plasma-firewall-6.7.4.tar.xz",
+    "hash": "sha256-fybCo7/JNd3pk28cxhHaxM+TbX19PLPqQfFBBk66rFY="
   },
   "plasma-integration": {
-    "version": "6.7.3",
-    "url": "mirror://kde/stable/plasma/6.7.3/plasma-integration-6.7.3.tar.xz",
-    "hash": "sha256-q2Bt+HzDT7ioXOLFScxh4SbN8hCsFqHoWU+jYxc+idw="
+    "version": "6.7.4",
+    "url": "mirror://kde/stable/plasma/6.7.4/plasma-integration-6.7.4.tar.xz",
+    "hash": "sha256-VOZbEXBJnMxWf5u3WGgJ1HOepyjvzxvId9FwnbbnNHo="
   },
   "plasma-keyboard": {
-    "version": "6.7.3",
-    "url": "mirror://kde/stable/plasma/6.7.3/plasma-keyboard-6.7.3.tar.xz",
-    "hash": "sha256-w3HZjEWI22ZyqTqhO1PRePLcODvbWAyL7WXRhJvnyX4="
+    "version": "6.7.4",
+    "url": "mirror://kde/stable/plasma/6.7.4/plasma-keyboard-6.7.4.tar.xz",
+    "hash": "sha256-e7z23z5POqLwxZ4z/cXPyTN3wENpKD8ZAL6Pe4/hlKE="
   },
   "plasma-login-manager": {
-    "version": "6.7.3",
-    "url": "mirror://kde/stable/plasma/6.7.3/plasma-login-manager-6.7.3.tar.xz",
-    "hash": "sha256-GZzASx78/PTUzv0CeGGQIBPQw0K7x1TQIxhZ+hdWf9k="
+    "version": "6.7.4",
+    "url": "mirror://kde/stable/plasma/6.7.4/plasma-login-manager-6.7.4.tar.xz",
+    "hash": "sha256-i6X5pbMbLLCdaEbFkNCYkdrbmlYlQmuFUldymQk7Z/0="
   },
   "plasma-mobile": {
-    "version": "6.7.3",
-    "url": "mirror://kde/stable/plasma/6.7.3/plasma-mobile-6.7.3.tar.xz",
-    "hash": "sha256-RASTkicy0CMFsqniDFMN/MWwPfKJH5RQkKVmVhH0kCc="
+    "version": "6.7.4",
+    "url": "mirror://kde/stable/plasma/6.7.4/plasma-mobile-6.7.4.tar.xz",
+    "hash": "sha256-N4CF91ywN4pG+hLMZ4oOh/K/nxdx61FHMNqLCmF+i+w="
   },
   "plasma-nano": {
-    "version": "6.7.3",
-    "url": "mirror://kde/stable/plasma/6.7.3/plasma-nano-6.7.3.tar.xz",
-    "hash": "sha256-y1hXOPO/9I4kvGAluzLj/Bdx67/OlUWdQwj0RTAuIgE="
+    "version": "6.7.4",
+    "url": "mirror://kde/stable/plasma/6.7.4/plasma-nano-6.7.4.tar.xz",
+    "hash": "sha256-A+qXtXhW3xurYYWVuHd+UZ2OJExvLZ13/a/PVTx9WIU="
   },
   "plasma-nm": {
-    "version": "6.7.3",
-    "url": "mirror://kde/stable/plasma/6.7.3/plasma-nm-6.7.3.tar.xz",
-    "hash": "sha256-tDi/EegrIWn83bcV8yTqLgFpM0LGysbDkiQPnGewm+Q="
+    "version": "6.7.4",
+    "url": "mirror://kde/stable/plasma/6.7.4/plasma-nm-6.7.4.tar.xz",
+    "hash": "sha256-xNSeCAclEO0dLqnhJNz0k6hkWDkcdW0UqqwowsCn5IQ="
   },
   "plasma-pa": {
-    "version": "6.7.3",
-    "url": "mirror://kde/stable/plasma/6.7.3/plasma-pa-6.7.3.tar.xz",
-    "hash": "sha256-yX6YXTdJTDYXr8vh1D4DneAGjtU+I3CD8n3ARuINFmU="
+    "version": "6.7.4",
+    "url": "mirror://kde/stable/plasma/6.7.4/plasma-pa-6.7.4.tar.xz",
+    "hash": "sha256-QZw8/hXy8wk8QlXYSiRwjdetKNos6Az+41Ifdhumk34="
   },
   "plasma-sdk": {
-    "version": "6.7.3",
-    "url": "mirror://kde/stable/plasma/6.7.3/plasma-sdk-6.7.3.tar.xz",
-    "hash": "sha256-sC2rfCIFGwHv9T4AOO9EVkcWF2l2YmXDtD+NpMrA3mE="
+    "version": "6.7.4",
+    "url": "mirror://kde/stable/plasma/6.7.4/plasma-sdk-6.7.4.tar.xz",
+    "hash": "sha256-nJfD79gh6L0hTx05Ph+bJiQqq5uAmRRtN+qt3wnZEHA="
   },
   "plasma-setup": {
-    "version": "6.7.3",
-    "url": "mirror://kde/stable/plasma/6.7.3/plasma-setup-6.7.3.tar.xz",
-    "hash": "sha256-uAvesgJk/HEQ8XFnDX5oQEjLWMBhMU26HlUbAuOvvCY="
+    "version": "6.7.4",
+    "url": "mirror://kde/stable/plasma/6.7.4/plasma-setup-6.7.4.tar.xz",
+    "hash": "sha256-2Ndhx4xOpR634rk0LxD74LRtTO3+7rUVDJ04ey63nQM="
   },
   "plasma-systemmonitor": {
-    "version": "6.7.3",
-    "url": "mirror://kde/stable/plasma/6.7.3/plasma-systemmonitor-6.7.3.tar.xz",
-    "hash": "sha256-XBGQxh0golTOjzad5VqDffLuMzZueBJLAVy7PWLRSQw="
+    "version": "6.7.4",
+    "url": "mirror://kde/stable/plasma/6.7.4/plasma-systemmonitor-6.7.4.tar.xz",
+    "hash": "sha256-gGlPnWg6NyARYZf3iZ5HoLEPAaRqZq9l7geeIUWJeo0="
   },
   "plasma-thunderbolt": {
-    "version": "6.7.3",
-    "url": "mirror://kde/stable/plasma/6.7.3/plasma-thunderbolt-6.7.3.tar.xz",
-    "hash": "sha256-TOhi0C0wqZizYvcNbdg0wH8Oz8BA0zS5C/uaN2dDJvI="
+    "version": "6.7.4",
+    "url": "mirror://kde/stable/plasma/6.7.4/plasma-thunderbolt-6.7.4.tar.xz",
+    "hash": "sha256-zEBiX8UdHRV24C50EfJCb+9h94/257wU2z8oGAMqUwk="
   },
   "plasma-vault": {
-    "version": "6.7.3",
-    "url": "mirror://kde/stable/plasma/6.7.3/plasma-vault-6.7.3.tar.xz",
-    "hash": "sha256-jF2RrXds7h7x7KL7ObXagtEpVntG0klMMXHhej6SOic="
+    "version": "6.7.4",
+    "url": "mirror://kde/stable/plasma/6.7.4/plasma-vault-6.7.4.tar.xz",
+    "hash": "sha256-bxi4XJvaaMwnGpDS8nW/rUFPWIglwyQx4muEP4/FcRM="
   },
   "plasma-welcome": {
-    "version": "6.7.3",
-    "url": "mirror://kde/stable/plasma/6.7.3/plasma-welcome-6.7.3.tar.xz",
-    "hash": "sha256-/x198bN75SospvTRsCrrWsfqKkrzO9a2KF1ejQtzhBA="
+    "version": "6.7.4",
+    "url": "mirror://kde/stable/plasma/6.7.4/plasma-welcome-6.7.4.tar.xz",
+    "hash": "sha256-2YYkQKFoIMoAq7IjY75X6bFWrcdttpLU0Eyr0+hiqz0="
   },
   "plasma-workspace": {
-    "version": "6.7.3",
-    "url": "mirror://kde/stable/plasma/6.7.3/plasma-workspace-6.7.3.tar.xz",
-    "hash": "sha256-Q4hRcIpweB7POvoKCEiP3Gdotu1avKXyAqh+OVqmN28="
+    "version": "6.7.4",
+    "url": "mirror://kde/stable/plasma/6.7.4/plasma-workspace-6.7.4.tar.xz",
+    "hash": "sha256-Iew8ACkp62U3ehrg6xBbmrb2CASdrFST4Yj1G9UDmNU="
   },
   "plasma-workspace-wallpapers": {
-    "version": "6.7.3",
-    "url": "mirror://kde/stable/plasma/6.7.3/plasma-workspace-wallpapers-6.7.3.tar.xz",
-    "hash": "sha256-uPXbayVP3XX58o0Mb/Cvh9y8PsacGjiB1b23ADUHFVE="
+    "version": "6.7.4",
+    "url": "mirror://kde/stable/plasma/6.7.4/plasma-workspace-wallpapers-6.7.4.tar.xz",
+    "hash": "sha256-0Lq5sBgkgKQf4MZ3ofXU0cMIjg86pog6C8JUI9lOz9A="
   },
   "plasma5support": {
-    "version": "6.7.3",
-    "url": "mirror://kde/stable/plasma/6.7.3/plasma5support-6.7.3.tar.xz",
-    "hash": "sha256-+nrWak0yFF7mqR7NafGUQMVU0GKvqTDiyFl+Ms/FD3w="
+    "version": "6.7.4",
+    "url": "mirror://kde/stable/plasma/6.7.4/plasma5support-6.7.4.tar.xz",
+    "hash": "sha256-eT/WdgRUfzTG7MiRBMnTnFbTiLa3MYEwLlyNd1eC5t0="
   },
   "plymouth-kcm": {
-    "version": "6.7.3",
-    "url": "mirror://kde/stable/plasma/6.7.3/plymouth-kcm-6.7.3.tar.xz",
-    "hash": "sha256-NUvGwFg/MbAICnNLFsJvYQPrVi5axqYF7xGcNxCleEQ="
+    "version": "6.7.4",
+    "url": "mirror://kde/stable/plasma/6.7.4/plymouth-kcm-6.7.4.tar.xz",
+    "hash": "sha256-zGVlGUkxnJnaQLyYceL+Z8o9kb9BTnN4T/oHbMh0yzU="
   },
   "polkit-kde-agent-1": {
-    "version": "6.7.3",
-    "url": "mirror://kde/stable/plasma/6.7.3/polkit-kde-agent-1-6.7.3.tar.xz",
-    "hash": "sha256-i3jeIBZogRWZVTWs03J+gnPkWCwbXNyIP0NoMiOXCyo="
+    "version": "6.7.4",
+    "url": "mirror://kde/stable/plasma/6.7.4/polkit-kde-agent-1-6.7.4.tar.xz",
+    "hash": "sha256-2AaZV1wIgkr4H8DircHEjF6apGapuAvCluA5STZzbgo="
   },
   "powerdevil": {
-    "version": "6.7.3",
-    "url": "mirror://kde/stable/plasma/6.7.3/powerdevil-6.7.3.tar.xz",
-    "hash": "sha256-cuNilj1nSIy1W51sVjpmu+BDVTmAJp8uLCtpHwI+LzU="
+    "version": "6.7.4",
+    "url": "mirror://kde/stable/plasma/6.7.4/powerdevil-6.7.4.tar.xz",
+    "hash": "sha256-z9UxcvFotagMunq4XnuSn218fg+oDtDUjaFAtafWmOM="
   },
   "print-manager": {
-    "version": "6.7.3",
-    "url": "mirror://kde/stable/plasma/6.7.3/print-manager-6.7.3.tar.xz",
-    "hash": "sha256-neMdnhIyRDHc0u+5gwFvlehXSoqnnmv3YXd9ZmrOF7I="
+    "version": "6.7.4",
+    "url": "mirror://kde/stable/plasma/6.7.4/print-manager-6.7.4.tar.xz",
+    "hash": "sha256-S84JXG3JYHsgVRsOpcXry1aklRDuDALTRFcmBNdBaGg="
   },
   "qqc2-breeze-style": {
-    "version": "6.7.3",
-    "url": "mirror://kde/stable/plasma/6.7.3/qqc2-breeze-style-6.7.3.tar.xz",
-    "hash": "sha256-45na9M7iQeS8r3e2lUj3ufaxVQzA99xc5vLsT5nYKJk="
+    "version": "6.7.4",
+    "url": "mirror://kde/stable/plasma/6.7.4/qqc2-breeze-style-6.7.4.tar.xz",
+    "hash": "sha256-OuDJjTvb49GQn4ZucxtKCXH5C4wnQ1PWflgdIxR0ypg="
   },
   "sddm-kcm": {
-    "version": "6.7.3",
-    "url": "mirror://kde/stable/plasma/6.7.3/sddm-kcm-6.7.3.tar.xz",
-    "hash": "sha256-NFrPXPPPK1/rLuCzFHFSHnkmhJEBmmuu+zGyNpD2Lg8="
+    "version": "6.7.4",
+    "url": "mirror://kde/stable/plasma/6.7.4/sddm-kcm-6.7.4.tar.xz",
+    "hash": "sha256-4pSYZ0v1QUDf7ISAGGzdDaUVouYpLHMyCK3rQXVRKWk="
   },
   "spacebar": {
-    "version": "6.7.3",
-    "url": "mirror://kde/stable/plasma/6.7.3/spacebar-6.7.3.tar.xz",
-    "hash": "sha256-enyu7rn2urzUn9u5+U/oL/v9UMkUQohnOfi3y3mQPC0="
+    "version": "6.7.4",
+    "url": "mirror://kde/stable/plasma/6.7.4/spacebar-6.7.4.tar.xz",
+    "hash": "sha256-BLcNuG/AAosztkYhhSXDvwgUgLEAScjPtKT1I2lU6S4="
   },
   "spectacle": {
-    "version": "6.7.3",
-    "url": "mirror://kde/stable/plasma/6.7.3/spectacle-6.7.3.tar.xz",
-    "hash": "sha256-T1yHWS81uxvVj6jnKCnDkElkasw9L3lFHao0DA27EVQ="
+    "version": "6.7.4",
+    "url": "mirror://kde/stable/plasma/6.7.4/spectacle-6.7.4.tar.xz",
+    "hash": "sha256-XGH/2bN8pjhLdU1EoFHI+Xmrd5hPkufd86HBUVbWVmU="
   },
   "systemsettings": {
-    "version": "6.7.3",
-    "url": "mirror://kde/stable/plasma/6.7.3/systemsettings-6.7.3.tar.xz",
-    "hash": "sha256-lynNSHqDjIDIpa3Ji1DYS6QjHLR/VbXvqJciE7iOFkA="
+    "version": "6.7.4",
+    "url": "mirror://kde/stable/plasma/6.7.4/systemsettings-6.7.4.tar.xz",
+    "hash": "sha256-WiVLz3y+7QTuP0B7XoZgmZL5eNhzTnb6JLSvr71mODw="
   },
   "union": {
-    "version": "6.7.3",
-    "url": "mirror://kde/stable/plasma/6.7.3/union-6.7.3.tar.xz",
-    "hash": "sha256-7pHo7PBm1bxy1lPlMnzvBYDYKqYOD86bR/lFgE05kZk="
+    "version": "6.7.4",
+    "url": "mirror://kde/stable/plasma/6.7.4/union-6.7.4.tar.xz",
+    "hash": "sha256-sag9xrgx+z5G0Y1MZEGCLJTjhime83uBYUghVIDTJaw="
   },
   "wacomtablet": {
-    "version": "6.7.3",
-    "url": "mirror://kde/stable/plasma/6.7.3/wacomtablet-6.7.3.tar.xz",
-    "hash": "sha256-yPrxfXYqVUHt8fKqoY9xIXBQvXDza5+nEN8FGS7hXvI="
+    "version": "6.7.4",
+    "url": "mirror://kde/stable/plasma/6.7.4/wacomtablet-6.7.4.tar.xz",
+    "hash": "sha256-I2xnFHstpwHkK9nj6pnMRE4GFTk9Ag4CkIPASs1YZWk="
   },
   "xdg-desktop-portal-kde": {
-    "version": "6.7.3",
-    "url": "mirror://kde/stable/plasma/6.7.3/xdg-desktop-portal-kde-6.7.3.tar.xz",
-    "hash": "sha256-3pznR182cOVmLeijrZAC35GKte6UtEAePMsdZ/RtSRk="
+    "version": "6.7.4",
+    "url": "mirror://kde/stable/plasma/6.7.4/xdg-desktop-portal-kde-6.7.4.tar.xz",
+    "hash": "sha256-u0uVXi9SqDLyIdP7cYLOv5IGU6CtHjIBq9KfE01MM/M="
   }
 }
\ No newline at end of file
