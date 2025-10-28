From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kdePackages: Plasma 6.5.0 -> 6.5.1
Date: Tue, 28 Oct 2025 12:08:39 +0000
Message-ID: <456434.patch.f43181efdfac@nixpkgs.nixlore.dev>
In-Reply-To: <456434@nixpkgs.nixlore.dev>
References: <456434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456434/commits/f43181efdfac24825e9504cce105a751c5c63a62
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/generated/sources/plasma.json | 420 ++++++++++++-------------
 1 file changed, 210 insertions(+), 210 deletions(-)

diff --git a/pkgs/kde/generated/sources/plasma.json b/pkgs/kde/generated/sources/plasma.json
index c070b4587fa8..789639040d18 100644
--- a/pkgs/kde/generated/sources/plasma.json
+++ b/pkgs/kde/generated/sources/plasma.json
@@ -1,352 +1,352 @@
 {
   "aurorae": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/plasma/6.5.0/aurorae-6.5.0.tar.xz",
-    "hash": "sha256-jlHm8t9NPAclO06UtVo+FY3B72OARKaNrKaB7oKw+1s="
+    "version": "6.5.1",
+    "url": "mirror://kde/stable/plasma/6.5.1/aurorae-6.5.1.tar.xz",
+    "hash": "sha256-nDDvI4iVQ19V93RNHlQYwQqO7xt52XNBQmJ+VZeKG+w="
   },
   "bluedevil": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/plasma/6.5.0/bluedevil-6.5.0.tar.xz",
-    "hash": "sha256-N2W9EvEPVChFR750P8mcECLLvzjg7lbYYxY7iWm7jZg="
+    "version": "6.5.1",
+    "url": "mirror://kde/stable/plasma/6.5.1/bluedevil-6.5.1.tar.xz",
+    "hash": "sha256-MJXnrL4UCeni/hgN1ZFWiPwqJGqvIf/WiL55E+rPug8="
   },
   "breeze": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/plasma/6.5.0/breeze-6.5.0.tar.xz",
-    "hash": "sha256-Sa9bwnEicCjfcLIhSf5vz7FbbUuObz6zKd7N465N82k="
+    "version": "6.5.1",
+    "url": "mirror://kde/stable/plasma/6.5.1/breeze-6.5.1.tar.xz",
+    "hash": "sha256-ibmXbCrjdnezbJyIaG7pXsUOpPbtm1d8R7WnEixqUvM="
   },
   "breeze-grub": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/plasma/6.5.0/breeze-grub-6.5.0.tar.xz",
-    "hash": "sha256-UumPPwodqDVRAfGeTzxz7tzst0imxyKVkk5sp2+cAJg="
+    "version": "6.5.1",
+    "url": "mirror://kde/stable/plasma/6.5.1/breeze-grub-6.5.1.tar.xz",
+    "hash": "sha256-3u4ntMB5fL5i2lgcg0yc/Ec7mTuv2bUeLLJNhEVKAvI="
   },
   "breeze-gtk": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/plasma/6.5.0/breeze-gtk-6.5.0.tar.xz",
-    "hash": "sha256-ul8FewjjgtngeQq1HXqhzFAXyVLrxGdlQAgVUn3IFHA="
+    "version": "6.5.1",
+    "url": "mirror://kde/stable/plasma/6.5.1/breeze-gtk-6.5.1.tar.xz",
+    "hash": "sha256-Gx3ok+uS4cnA/x3WFp1Vw8BipJvSy6spNsFv6PoGAJY="
   },
   "breeze-plymouth": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/plasma/6.5.0/breeze-plymouth-6.5.0.tar.xz",
-    "hash": "sha256-nK75hcMHirIp3u7DBFmw+Ms2mY8c63OuKpeMPipGGd8="
+    "version": "6.5.1",
+    "url": "mirror://kde/stable/plasma/6.5.1/breeze-plymouth-6.5.1.tar.xz",
+    "hash": "sha256-WSKhstRDkYOMlI84ckkUUI5nUHTksY0BozemblJYHbk="
   },
   "discover": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/plasma/6.5.0/discover-6.5.0.tar.xz",
-    "hash": "sha256-k+Q7823cRxPLTsxtDwCkT9rmQmp9pScPcmRX5joPKD0="
+    "version": "6.5.1",
+    "url": "mirror://kde/stable/plasma/6.5.1/discover-6.5.1.tar.xz",
+    "hash": "sha256-euUVqa013W21aOwj3F7GwkwcVV3fQS8EHt5L6dzz88w="
   },
   "drkonqi": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/plasma/6.5.0/drkonqi-6.5.0.tar.xz",
-    "hash": "sha256-MQaismj2cY82kH02+sol8RlFg5oW/2uLdKE81wjvjLE="
+    "version": "6.5.1",
+    "url": "mirror://kde/stable/plasma/6.5.1/drkonqi-6.5.1.tar.xz",
+    "hash": "sha256-pSYFVQEOV2KB0wQXZCctUSX110+N8/cX/CzRmaH2nH0="
   },
   "flatpak-kcm": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/plasma/6.5.0/flatpak-kcm-6.5.0.tar.xz",
-    "hash": "sha256-0zqrUc9bpv37EvY4vH6LhSW55nMNFO7hRISN4XalGEU="
+    "version": "6.5.1",
+    "url": "mirror://kde/stable/plasma/6.5.1/flatpak-kcm-6.5.1.tar.xz",
+    "hash": "sha256-o6y3kVVzyUJb+qdcENrroNxMgU2ecY7XVq1D12ZtlbY="
   },
   "kactivitymanagerd": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/plasma/6.5.0/kactivitymanagerd-6.5.0.tar.xz",
-    "hash": "sha256-owsjDL3o7SGwtJQjVRXrv+7JFvf+TxW7uSdUaEZ4Ppg="
+    "version": "6.5.1",
+    "url": "mirror://kde/stable/plasma/6.5.1/kactivitymanagerd-6.5.1.tar.xz",
+    "hash": "sha256-Skge3EiRK1XeNk8WirpbXNICJjpMn9aOYz5QADaleCk="
   },
   "kde-cli-tools": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/plasma/6.5.0/kde-cli-tools-6.5.0.tar.xz",
-    "hash": "sha256-3qIPn6Ni5ZBog7X4yZnuplGQYPEka9LyFJLYX17+QS0="
+    "version": "6.5.1",
+    "url": "mirror://kde/stable/plasma/6.5.1/kde-cli-tools-6.5.1.tar.xz",
+    "hash": "sha256-dGYdjccaNFuQZRd1mAsK06+yiBlK8GqjOrxpjgGD4sM="
   },
   "kde-gtk-config": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/plasma/6.5.0/kde-gtk-config-6.5.0.tar.xz",
-    "hash": "sha256-7fdYusB3N9/l394LeXuGRqhmnINp8PnUoroaAv5GLg4="
+    "version": "6.5.1",
+    "url": "mirror://kde/stable/plasma/6.5.1/kde-gtk-config-6.5.1.tar.xz",
+    "hash": "sha256-dqJ+aMXb0z8XavtJ21DwnBElIf0lqAUx9EdZUz4I2U0="
   },
   "kdecoration": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/plasma/6.5.0/kdecoration-6.5.0.tar.xz",
-    "hash": "sha256-+a4ZT+UfpkbSyGU++tU2KgrZJT48KLcOjkKpwDKLnBs="
+    "version": "6.5.1",
+    "url": "mirror://kde/stable/plasma/6.5.1/kdecoration-6.5.1.tar.xz",
+    "hash": "sha256-tZQC0jv8mWpXWvU/aTl3hGyX9sGpyTSvqVrCzv01jCQ="
   },
   "kdeplasma-addons": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/plasma/6.5.0/kdeplasma-addons-6.5.0.tar.xz",
-    "hash": "sha256-zApdSDB9URDAE8CLLsOCqrqfZsNwyOSrRuxxq2aTuQs="
+    "version": "6.5.1",
+    "url": "mirror://kde/stable/plasma/6.5.1/kdeplasma-addons-6.5.1.tar.xz",
+    "hash": "sha256-pLGc1rKKulcxWOh4yUm6qSfrp3/raZH0N9R9Q5KQ/58="
   },
   "kgamma": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/plasma/6.5.0/kgamma-6.5.0.tar.xz",
-    "hash": "sha256-woA1Ln611Ot95e3uNtv6I1plpbtetNk9rxblD1TaC/M="
+    "version": "6.5.1",
+    "url": "mirror://kde/stable/plasma/6.5.1/kgamma-6.5.1.tar.xz",
+    "hash": "sha256-A90ydZsEziJamA8GB4+ze5WDivDLiDplFC+nUxpKcOw="
   },
   "kglobalacceld": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/plasma/6.5.0/kglobalacceld-6.5.0.tar.xz",
-    "hash": "sha256-XcstQngVKSCOy/TS6yMfmuwp79EsLSTsn4ppBKxvddU="
+    "version": "6.5.1",
+    "url": "mirror://kde/stable/plasma/6.5.1/kglobalacceld-6.5.1.tar.xz",
+    "hash": "sha256-X3pmjbrldu7w0WBYGDsAiadiO+wAg8XKWjcJrJe6yeM="
   },
   "kinfocenter": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/plasma/6.5.0/kinfocenter-6.5.0.tar.xz",
-    "hash": "sha256-3Dy9o60aZax+vbAvaTer1UZ9M9STjWDDO1tIeP442Ds="
+    "version": "6.5.1",
+    "url": "mirror://kde/stable/plasma/6.5.1/kinfocenter-6.5.1.tar.xz",
+    "hash": "sha256-GcL1WJrBF+B9Kdz6PaBlcXdKYHdEhy7WNcgius9Itiw="
   },
   "kmenuedit": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/plasma/6.5.0/kmenuedit-6.5.0.tar.xz",
-    "hash": "sha256-WmGVESlpgfw3f/ASnIZYtMS5BDc+/XpjUahqPUxgXjg="
+    "version": "6.5.1",
+    "url": "mirror://kde/stable/plasma/6.5.1/kmenuedit-6.5.1.tar.xz",
+    "hash": "sha256-buDijgNUeHpyAplToypkwLYDngDBArk4RxF4qNt8zKA="
   },
   "knighttime": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/plasma/6.5.0/knighttime-6.5.0.tar.xz",
-    "hash": "sha256-rHrxaKAcoZv8cchJ11hyPdgcHxz+THs8ijYCGtXRuq8="
+    "version": "6.5.1",
+    "url": "mirror://kde/stable/plasma/6.5.1/knighttime-6.5.1.tar.xz",
+    "hash": "sha256-Xlzj5SWZRSDm8Hni2m3wBNnk1yu1GcYAMTUF7+Q4Qgw="
   },
   "kpipewire": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/plasma/6.5.0/kpipewire-6.5.0.tar.xz",
-    "hash": "sha256-BlG46jhi/+PqTwiiRDGrRnJXQCIfBSxDKAMzYr4iC6c="
+    "version": "6.5.1",
+    "url": "mirror://kde/stable/plasma/6.5.1/kpipewire-6.5.1.tar.xz",
+    "hash": "sha256-Tm4RImeWUA6P2bc5J06WCQ6HT43rKUxXDPMJkQd42a0="
   },
   "krdp": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/plasma/6.5.0/krdp-6.5.0.tar.xz",
-    "hash": "sha256-cQZct0KurdNq4k4pxb8eiDzQhNMPsjlCFcWJJ0AStYs="
+    "version": "6.5.1",
+    "url": "mirror://kde/stable/plasma/6.5.1/krdp-6.5.1.tar.xz",
+    "hash": "sha256-mO/GHKT8GAevIsqcUlEEd0PCe+hHDEPJZROsXi8LtDw="
   },
   "kscreen": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/plasma/6.5.0/kscreen-6.5.0.tar.xz",
-    "hash": "sha256-kesy8PcBFlWqOXK2wjXQaOI6/GugivBKMerJkt5zHZ4="
+    "version": "6.5.1",
+    "url": "mirror://kde/stable/plasma/6.5.1/kscreen-6.5.1.tar.xz",
+    "hash": "sha256-2dMEroOMQEyHKkL7/ahyikXvQyPX4QcU0VcEZqk1OEs="
   },
   "kscreenlocker": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/plasma/6.5.0/kscreenlocker-6.5.0.tar.xz",
-    "hash": "sha256-DsR9SjPkfIbgnpsIrnaRXfZa+oDSjIm1Tiv7l60uwys="
+    "version": "6.5.1",
+    "url": "mirror://kde/stable/plasma/6.5.1/kscreenlocker-6.5.1.tar.xz",
+    "hash": "sha256-N9+IanbW/wlKQk5YJ1/okxQDjW7CHGilunPar1fM8sc="
   },
   "ksshaskpass": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/plasma/6.5.0/ksshaskpass-6.5.0.tar.xz",
-    "hash": "sha256-MWm4rL+HHSvGYWVAWNjjzhLRJRP9Id3Y8IrD9gT+2kk="
+    "version": "6.5.1",
+    "url": "mirror://kde/stable/plasma/6.5.1/ksshaskpass-6.5.1.tar.xz",
+    "hash": "sha256-aobW64ouchh1cAv+cmT936e973HRJavYoPzRYXQIdM4="
   },
   "ksystemstats": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/plasma/6.5.0/ksystemstats-6.5.0.tar.xz",
-    "hash": "sha256-wNbYkC8aRQfclV0owhvQhHJQwb+kofAwre5gskljYOo="
+    "version": "6.5.1",
+    "url": "mirror://kde/stable/plasma/6.5.1/ksystemstats-6.5.1.tar.xz",
+    "hash": "sha256-KJX6eX/mTBrlhvoe/R9uLuEQIG5Kc6bdreadHL0BMjQ="
   },
   "kwallet-pam": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/plasma/6.5.0/kwallet-pam-6.5.0.tar.xz",
-    "hash": "sha256-M2OXxp7XwhtK0plDQyTHGrBP+J5kagdeeTmal62/3sw="
+    "version": "6.5.1",
+    "url": "mirror://kde/stable/plasma/6.5.1/kwallet-pam-6.5.1.tar.xz",
+    "hash": "sha256-NGCI2FVg/rhxSmxmyOeuXjC1gJYMv8aIEvJ9gFKoj7w="
   },
   "kwayland": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/plasma/6.5.0/kwayland-6.5.0.tar.xz",
-    "hash": "sha256-YLfslWNtnsTRbYC8IWEcLD1SVRStCiPwM6IGpTxLJ8E="
+    "version": "6.5.1",
+    "url": "mirror://kde/stable/plasma/6.5.1/kwayland-6.5.1.tar.xz",
+    "hash": "sha256-ViLuJRfsgOncYCA+BLWtur0M6t380oLES4VCZEuAh2c="
   },
   "kwayland-integration": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/plasma/6.5.0/kwayland-integration-6.5.0.tar.xz",
-    "hash": "sha256-wq2mdIbNFNW2Mr8g/j9vC5q/aRk+bQIOlZXdtvQwNbo="
+    "version": "6.5.1",
+    "url": "mirror://kde/stable/plasma/6.5.1/kwayland-integration-6.5.1.tar.xz",
+    "hash": "sha256-XOSNwGHrx5r/P0WBZcat7NNFFxFnkWv9Nf4Rn5klYro="
   },
   "kwin": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/plasma/6.5.0/kwin-6.5.0.tar.xz",
-    "hash": "sha256-4OqmeYAmb+J/4y0VyfGPggZ3aRn4HU4aiJ00xfZc+YI="
+    "version": "6.5.1",
+    "url": "mirror://kde/stable/plasma/6.5.1/kwin-6.5.1.tar.xz",
+    "hash": "sha256-xDagByiELpL2W+tlWOBXdUhF9GNOW+wpFKLRsbOLyvs="
   },
   "kwin-x11": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/plasma/6.5.0/kwin-x11-6.5.0.tar.xz",
-    "hash": "sha256-p52Pe0YQtI8dj1EylCKyiC7U2q3zjlyQQtJbFZQXZRM="
+    "version": "6.5.1",
+    "url": "mirror://kde/stable/plasma/6.5.1/kwin-x11-6.5.1.tar.xz",
+    "hash": "sha256-8X78YWnPFB99DG+ocb1j+mn+PunXDxxRVFDwol3OShI="
   },
   "kwrited": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/plasma/6.5.0/kwrited-6.5.0.tar.xz",
-    "hash": "sha256-IPMgzjtDD2RSppFqQpKQs8xFHZoroGrgh8PP0ZPWMes="
+    "version": "6.5.1",
+    "url": "mirror://kde/stable/plasma/6.5.1/kwrited-6.5.1.tar.xz",
+    "hash": "sha256-CuPbsbWjuk4EkOrv1OJOZbcDvQv9cn5hNSgOXqTOSBY="
   },
   "layer-shell-qt": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/plasma/6.5.0/layer-shell-qt-6.5.0.tar.xz",
-    "hash": "sha256-cg8ZPxGaR+44mktSs23cr+yk6SV/O33LVq4GI52xovc="
+    "version": "6.5.1",
+    "url": "mirror://kde/stable/plasma/6.5.1/layer-shell-qt-6.5.1.tar.xz",
+    "hash": "sha256-9zZ9afjRMy3X3GMpUhQl/ru4E/qn8Jp6bhA9Qb+3CsI="
   },
   "libkscreen": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/plasma/6.5.0/libkscreen-6.5.0.tar.xz",
-    "hash": "sha256-nEJXf6qbuqSBl4KEcJr93DEPUqzJe2YTujxs7pFhzCw="
+    "version": "6.5.1",
+    "url": "mirror://kde/stable/plasma/6.5.1/libkscreen-6.5.1.tar.xz",
+    "hash": "sha256-k4wPRsM3OGc/drZKb3Unh3eGkfpOHRTHAh5uTO+Cbco="
   },
   "libksysguard": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/plasma/6.5.0/libksysguard-6.5.0.tar.xz",
-    "hash": "sha256-LxyTJGzbBXhlG3CNAP4rbAxkEfSh8shGTlrqyBaXHIU="
+    "version": "6.5.1",
+    "url": "mirror://kde/stable/plasma/6.5.1/libksysguard-6.5.1.tar.xz",
+    "hash": "sha256-xO4fo0qS1TIUAUE5hBbV9yUmfIrutg+7mWmJbMzIHC8="
   },
   "libplasma": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/plasma/6.5.0/libplasma-6.5.0.tar.xz",
-    "hash": "sha256-vJ+BSURzEpfhfZPQjxOQUGxdmtVfWoR+CuUHloN7bOg="
+    "version": "6.5.1",
+    "url": "mirror://kde/stable/plasma/6.5.1/libplasma-6.5.1.tar.xz",
+    "hash": "sha256-UvIXUqOUfPVCvsO30+WXnXzcFSt7R/5kk7itsFHVihg="
   },
   "milou": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/plasma/6.5.0/milou-6.5.0.tar.xz",
-    "hash": "sha256-zuWqoW96kV0YdrL5GvDNchGmGNJwjle2frTfrs6ngR8="
+    "version": "6.5.1",
+    "url": "mirror://kde/stable/plasma/6.5.1/milou-6.5.1.tar.xz",
+    "hash": "sha256-vtlXntxcvjcCqNZkGSD07ANgXx6NTyPHixg18HzncTQ="
   },
   "ocean-sound-theme": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/plasma/6.5.0/ocean-sound-theme-6.5.0.tar.xz",
-    "hash": "sha256-yRLlOTCCZELphComNnnxkguaPcO2PZsCIJ/Pt2nXWg4="
+    "version": "6.5.1",
+    "url": "mirror://kde/stable/plasma/6.5.1/ocean-sound-theme-6.5.1.tar.xz",
+    "hash": "sha256-vncLjtOad9ZES6XwpkA3IDOOiu5DjRGnDMfwh73Ixqg="
   },
   "oxygen": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/plasma/6.5.0/oxygen-6.5.0.tar.xz",
-    "hash": "sha256-rQGEkahM32n7uiCXUiYRBql+G6oCqp21HXaysSC2GKM="
+    "version": "6.5.1",
+    "url": "mirror://kde/stable/plasma/6.5.1/oxygen-6.5.1.tar.xz",
+    "hash": "sha256-vxV5odEM/ncTMS5f8hvK6fk5i5CFIolmrGqmlmq+rwo="
   },
   "oxygen-sounds": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/plasma/6.5.0/oxygen-sounds-6.5.0.tar.xz",
-    "hash": "sha256-XBJk1xNXsu0OJthXDnly9ZZcEjkROTqn5LTnDvgowm8="
+    "version": "6.5.1",
+    "url": "mirror://kde/stable/plasma/6.5.1/oxygen-sounds-6.5.1.tar.xz",
+    "hash": "sha256-pkqkMjSSrgn+le8TSjtKrXKg68RD7L5uI5W6q/awmK8="
   },
   "plasma-activities": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/plasma/6.5.0/plasma-activities-6.5.0.tar.xz",
-    "hash": "sha256-DbhyvFaqhNIv5lsZxbNkzBT0SkBAHqqvv42iegS4iD8="
+    "version": "6.5.1",
+    "url": "mirror://kde/stable/plasma/6.5.1/plasma-activities-6.5.1.tar.xz",
+    "hash": "sha256-Hz46eBr0UQAVTIT7jIuv8FVo5ApMFGvyDSwAoW/iQdE="
   },
   "plasma-activities-stats": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/plasma/6.5.0/plasma-activities-stats-6.5.0.tar.xz",
-    "hash": "sha256-YdcjGKwdTN7WFS8Jfuj0SzsyYXkaaELcrYZo59Bj9RU="
+    "version": "6.5.1",
+    "url": "mirror://kde/stable/plasma/6.5.1/plasma-activities-stats-6.5.1.tar.xz",
+    "hash": "sha256-H2vfj9mXTAq4aM42fk9rm/EO1IzWak5bgusJ2xKQcBc="
   },
   "plasma-browser-integration": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/plasma/6.5.0/plasma-browser-integration-6.5.0.tar.xz",
-    "hash": "sha256-HwFDyglLrMMPtphYVOnI+9ktFJU7O7MSGTIrozFwnf8="
+    "version": "6.5.1",
+    "url": "mirror://kde/stable/plasma/6.5.1/plasma-browser-integration-6.5.1.tar.xz",
+    "hash": "sha256-bjrq5mwWJ9SSHPBtpNs7/b6F+hq/wgx7xTg20M6uIi4="
   },
   "plasma-desktop": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/plasma/6.5.0/plasma-desktop-6.5.0.tar.xz",
-    "hash": "sha256-wn3CwSeVSDp3ohvMcAKbmDRHTtQj3NuT3A6IV9Te3kI="
+    "version": "6.5.1",
+    "url": "mirror://kde/stable/plasma/6.5.1/plasma-desktop-6.5.1.tar.xz",
+    "hash": "sha256-VU3r3ENWYUUNIrv+EqlBwL/4IjqmYpIL9fAb4MKvPx8="
   },
   "plasma-dialer": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/plasma/6.5.0/plasma-dialer-6.5.0.tar.xz",
-    "hash": "sha256-dTUxwFguIe6cJURMOn1gahNZ7MKKn2Ds/jCPS26d6Mg="
+    "version": "6.5.1",
+    "url": "mirror://kde/stable/plasma/6.5.1/plasma-dialer-6.5.1.tar.xz",
+    "hash": "sha256-ohwRgQIIxSw9iCW1cr1xPWaXsctP6xQG/LkNOBR/jhQ="
   },
   "plasma-disks": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/plasma/6.5.0/plasma-disks-6.5.0.tar.xz",
-    "hash": "sha256-6KThaCHyXGzC74JYcVQHfdfZi3Upiqh/6KxpXmo8+Po="
+    "version": "6.5.1",
+    "url": "mirror://kde/stable/plasma/6.5.1/plasma-disks-6.5.1.tar.xz",
+    "hash": "sha256-/g6LsGG+wiXYs0gNFsnYvunwYG8HT6UWV1f0jnIOQUM="
   },
   "plasma-firewall": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/plasma/6.5.0/plasma-firewall-6.5.0.tar.xz",
-    "hash": "sha256-7fZeXA4jfFkyiZMxYx3XK6LZtp6cl/906P/AUEuQ9cs="
+    "version": "6.5.1",
+    "url": "mirror://kde/stable/plasma/6.5.1/plasma-firewall-6.5.1.tar.xz",
+    "hash": "sha256-61e9xjoyYWfJohxfM8yyXrB+1Kd0ODU+7zpfCC+EKoY="
   },
   "plasma-integration": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/plasma/6.5.0/plasma-integration-6.5.0.tar.xz",
-    "hash": "sha256-AqfgvOVrqpPG9xNrljC5ulEJ19Kcb2wRDMcWEL3SDg4="
+    "version": "6.5.1",
+    "url": "mirror://kde/stable/plasma/6.5.1/plasma-integration-6.5.1.tar.xz",
+    "hash": "sha256-YnEY51CVNdtBYN1LCUcA+V3PI5ILGPDVFOW0YwMzVDM="
   },
   "plasma-mobile": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/plasma/6.5.0/plasma-mobile-6.5.0.tar.xz",
-    "hash": "sha256-Ib9k7bv5RGJuBX3CLpIugWxbVVIuh57rnLYQ/UhYNQU="
+    "version": "6.5.1",
+    "url": "mirror://kde/stable/plasma/6.5.1/plasma-mobile-6.5.1.tar.xz",
+    "hash": "sha256-BC7NnyvgMr1b+Ui4QYu0D0w9ysaN78Kvq+iHGnj7TI4="
   },
   "plasma-nano": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/plasma/6.5.0/plasma-nano-6.5.0.tar.xz",
-    "hash": "sha256-GhFhF6XAaAwycZU6UMmKsN4y9qfwM9i1Zov+WtMr0RY="
+    "version": "6.5.1",
+    "url": "mirror://kde/stable/plasma/6.5.1/plasma-nano-6.5.1.tar.xz",
+    "hash": "sha256-KCeNaa09wjkpZTbej+5CJTHvan8emzZwsAAqWAZEyYg="
   },
   "plasma-nm": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/plasma/6.5.0/plasma-nm-6.5.0.tar.xz",
-    "hash": "sha256-ZIpHqoghXPIbtsbHnwwgvcqsn5/8VAKiPDQbpAApQZU="
+    "version": "6.5.1",
+    "url": "mirror://kde/stable/plasma/6.5.1/plasma-nm-6.5.1.tar.xz",
+    "hash": "sha256-xPZUtUc62W8xGeylc6Gk7F7eCl9hKbLIt+sCMP3rPpw="
   },
   "plasma-pa": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/plasma/6.5.0/plasma-pa-6.5.0.tar.xz",
-    "hash": "sha256-JNdY8tVUhoSluNT+igowS7z23gLkijfLGji6eaQoJYw="
+    "version": "6.5.1",
+    "url": "mirror://kde/stable/plasma/6.5.1/plasma-pa-6.5.1.tar.xz",
+    "hash": "sha256-oNip/KNERP6jRqHcIWYjNf+CrLn9Ba9FfeBun6bUB80="
   },
   "plasma-sdk": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/plasma/6.5.0/plasma-sdk-6.5.0.tar.xz",
-    "hash": "sha256-vCRMPWMXNepo7uQlrcfWCwnxcSi6ZT986jAxNGBr24E="
+    "version": "6.5.1",
+    "url": "mirror://kde/stable/plasma/6.5.1/plasma-sdk-6.5.1.tar.xz",
+    "hash": "sha256-MImo+N0mvSI7zRxj9GNPLr9lVH1M7QIxYTeodUxWQ4c="
   },
   "plasma-systemmonitor": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/plasma/6.5.0/plasma-systemmonitor-6.5.0.tar.xz",
-    "hash": "sha256-AFXX6Cs+4VcYf7DHl/KGfD2mLVZJDJ02/VdvAmuTRbQ="
+    "version": "6.5.1",
+    "url": "mirror://kde/stable/plasma/6.5.1/plasma-systemmonitor-6.5.1.tar.xz",
+    "hash": "sha256-ZwiX9A8NxkcL6Hya3zbnFPpTavMy28Rmzax9+ce0Yp8="
   },
   "plasma-thunderbolt": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/plasma/6.5.0/plasma-thunderbolt-6.5.0.tar.xz",
-    "hash": "sha256-1kXh2Tri9kHO1u5fds/6vgTHqj6i3xjbiFyoyTTHIyI="
+    "version": "6.5.1",
+    "url": "mirror://kde/stable/plasma/6.5.1/plasma-thunderbolt-6.5.1.tar.xz",
+    "hash": "sha256-pdfEjdQ5b4rnp89BCLs7GB6RD60hHIQogjMzOBTJtlY="
   },
   "plasma-vault": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/plasma/6.5.0/plasma-vault-6.5.0.tar.xz",
-    "hash": "sha256-umka8KaosOmZYH2UJOu6TVDKQwSgcTA3ypwhf9OrSJQ="
+    "version": "6.5.1",
+    "url": "mirror://kde/stable/plasma/6.5.1/plasma-vault-6.5.1.tar.xz",
+    "hash": "sha256-k08VPD0hieSjU4YqWXF4Zszw/fOsvkdWyEruCGEuhUg="
   },
   "plasma-welcome": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/plasma/6.5.0/plasma-welcome-6.5.0.tar.xz",
-    "hash": "sha256-TcElW4McRGt+izc1RR/M+j34DCsoJdhQa7NWkM/LhbY="
+    "version": "6.5.1",
+    "url": "mirror://kde/stable/plasma/6.5.1/plasma-welcome-6.5.1.tar.xz",
+    "hash": "sha256-KgG52Y2NBPnFqOcDT+Tuq+FRuvrZP3Eym2psD4hwLnM="
   },
   "plasma-workspace": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/plasma/6.5.0/plasma-workspace-6.5.0.tar.xz",
-    "hash": "sha256-ZJHq+/q8UzXFx6e21ohKEfkQdVh7SRJAHP/oMJZvLyA="
+    "version": "6.5.1",
+    "url": "mirror://kde/stable/plasma/6.5.1/plasma-workspace-6.5.1.tar.xz",
+    "hash": "sha256-e+2icLSptdmoAWvw43MimvD+4CQkIxiuL5RcwyuAfKI="
   },
   "plasma-workspace-wallpapers": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/plasma/6.5.0/plasma-workspace-wallpapers-6.5.0.tar.xz",
-    "hash": "sha256-MsHBoBVYlfTbU0M/pJKBH0VFth0jfHez0FzYP7b0yX0="
+    "version": "6.5.1",
+    "url": "mirror://kde/stable/plasma/6.5.1/plasma-workspace-wallpapers-6.5.1.tar.xz",
+    "hash": "sha256-AlkQ+7dpRilxTxfgfc4niA2dozqPPQHAuq5mPpQVals="
   },
   "plasma5support": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/plasma/6.5.0/plasma5support-6.5.0.tar.xz",
-    "hash": "sha256-lyp3VujiH0mkJHnU4PW+tkT4/64V2lI3dk0k28UJ49o="
+    "version": "6.5.1",
+    "url": "mirror://kde/stable/plasma/6.5.1/plasma5support-6.5.1.tar.xz",
+    "hash": "sha256-cLn5YSLxnO+kyl77aZC5aJ4onphq9snj7KTnTPVZ0nk="
   },
   "plymouth-kcm": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/plasma/6.5.0/plymouth-kcm-6.5.0.tar.xz",
-    "hash": "sha256-Q2bI4WelqoBhc1wNK+VoNgLxJTMQEBvtc0bLPdMTyUk="
+    "version": "6.5.1",
+    "url": "mirror://kde/stable/plasma/6.5.1/plymouth-kcm-6.5.1.tar.xz",
+    "hash": "sha256-LN0hfUkMIzLHXdhS3+WnZ+JNXc4Ot55HsDsp+kjYpmM="
   },
   "polkit-kde-agent-1": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/plasma/6.5.0/polkit-kde-agent-1-6.5.0.tar.xz",
-    "hash": "sha256-pLJ7seqVF1jRG3jAhTyB73EigBqkGkSIQk2qWiCM5rE="
+    "version": "6.5.1",
+    "url": "mirror://kde/stable/plasma/6.5.1/polkit-kde-agent-1-6.5.1.tar.xz",
+    "hash": "sha256-D+hTTQ/yazWUlIM3Qi3yAavAhwSD3bEOifatuZJMbWI="
   },
   "powerdevil": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/plasma/6.5.0/powerdevil-6.5.0.tar.xz",
-    "hash": "sha256-9+fb6mSvwVxd4YEA4zkr3eXM3HNfb1FpcyCBWZMfwYc="
+    "version": "6.5.1",
+    "url": "mirror://kde/stable/plasma/6.5.1/powerdevil-6.5.1.tar.xz",
+    "hash": "sha256-UZnkM1StUkGaH1PmoVsWcjuPf3N2ouR2bjqSC337dD8="
   },
   "print-manager": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/plasma/6.5.0/print-manager-6.5.0.tar.xz",
-    "hash": "sha256-D3R2h6DRWewhVkXY96g0RlDxojwmbEuysN7zH9G8O88="
+    "version": "6.5.1",
+    "url": "mirror://kde/stable/plasma/6.5.1/print-manager-6.5.1.tar.xz",
+    "hash": "sha256-anMpNCJBDNqHE/sIQQJrJxjY0pWHAKW+WtK8zHaGQRI="
   },
   "qqc2-breeze-style": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/plasma/6.5.0/qqc2-breeze-style-6.5.0.tar.xz",
-    "hash": "sha256-Zx3ipLD8F8qCIvkRuK3mxM7X/nb9n2BcIUyx5X72Jtk="
+    "version": "6.5.1",
+    "url": "mirror://kde/stable/plasma/6.5.1/qqc2-breeze-style-6.5.1.tar.xz",
+    "hash": "sha256-jKOgmWpNzgbJphmYr+FAIB9gwBGaA3rrvAf8PXoo0KA="
   },
   "sddm-kcm": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/plasma/6.5.0/sddm-kcm-6.5.0.tar.xz",
-    "hash": "sha256-cfMwxsiQp7LAcYiqnHd8arZvTLHbq4lP0hKkiR6fRSg="
+    "version": "6.5.1",
+    "url": "mirror://kde/stable/plasma/6.5.1/sddm-kcm-6.5.1.tar.xz",
+    "hash": "sha256-HYgzqCLhg7vq2Z7HaECsLU7RMZ6CNeiocZ8xxwNEk9E="
   },
   "spacebar": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/plasma/6.5.0/spacebar-6.5.0.tar.xz",
-    "hash": "sha256-nUU0uHx+lrDB/VSmg21fnKsexoGbmwriysrutBQpdNg="
+    "version": "6.5.1",
+    "url": "mirror://kde/stable/plasma/6.5.1/spacebar-6.5.1.tar.xz",
+    "hash": "sha256-rBx6xeWY24v1IESCv7osWY+p4jxhSLJVjdqfHeZHCbw="
   },
   "spectacle": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/plasma/6.5.0/spectacle-6.5.0.tar.xz",
-    "hash": "sha256-4UZXxvHyU4o3lvkVv9K4IV9GfLNqQrwtrYhsqevw3PE="
+    "version": "6.5.1",
+    "url": "mirror://kde/stable/plasma/6.5.1/spectacle-6.5.1.tar.xz",
+    "hash": "sha256-pG0uZ/ujsSnCUScbxsJGMyOAHKVWajyFRVMH0fP78Lo="
   },
   "systemsettings": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/plasma/6.5.0/systemsettings-6.5.0.tar.xz",
-    "hash": "sha256-u2XQzDPoqguIupyTAKHnGwDi4LoCiMQcFAG0q+g9JZw="
+    "version": "6.5.1",
+    "url": "mirror://kde/stable/plasma/6.5.1/systemsettings-6.5.1.tar.xz",
+    "hash": "sha256-SPlwgXloDwJ08RlFedkUsWXcIcM7BY3h0hAkCgdhxjY="
   },
   "wacomtablet": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/plasma/6.5.0/wacomtablet-6.5.0.tar.xz",
-    "hash": "sha256-jqzMQN1kSaWJCOkJsq7cuJ1vuiVC7F+kbttrJpGYJBc="
+    "version": "6.5.1",
+    "url": "mirror://kde/stable/plasma/6.5.1/wacomtablet-6.5.1.tar.xz",
+    "hash": "sha256-lCG21PeqOcwosg0Rh+w9mN4ChfhYHo4VwQfHIjSCaIs="
   },
   "xdg-desktop-portal-kde": {
-    "version": "6.5.0",
-    "url": "mirror://kde/stable/plasma/6.5.0/xdg-desktop-portal-kde-6.5.0.tar.xz",
-    "hash": "sha256-9aRIU7Lm0IWKhigDiu6L/22EsewlsE7nqWHXPpYmGbc="
+    "version": "6.5.1",
+    "url": "mirror://kde/stable/plasma/6.5.1/xdg-desktop-portal-kde-6.5.1.tar.xz",
+    "hash": "sha256-+qFye0L1+XGNz+3C+5lgaG+NkznZlXXABnkymP2Zrlo="
   }
 }
\ No newline at end of file
