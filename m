From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kicad-testing-small: 10.0-2026-04-22 -> 10.0-2026-04-24
Date: Wed, 01 Apr 2026 06:57:28 +0000
Message-ID: <505621.patch.c811625838ea@nixpkgs.nixlore.dev>
In-Reply-To: <505621@nixpkgs.nixlore.dev>
References: <505621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505621/commits/c811625838ea39f2d2f94dc1b4d077d460d91e3c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kicad/versions.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ki/kicad/versions.nix b/pkgs/by-name/ki/kicad/versions.nix
index 211d194c9b9b..2c2288e38f2b 100644
--- a/pkgs/by-name/ki/kicad/versions.nix
+++ b/pkgs/by-name/ki/kicad/versions.nix
@@ -25,14 +25,14 @@
   };
   "kicad-testing" = {
     kicadVersion = {
-      version = "10.0-2026-04-22";
+      version = "10.0-2026-04-24";
       src = {
-        rev = "704a11803d7b882dec23c4fa8623253ba380aadb";
-        sha256 = "04y8vfg5ffx1aawcy4np66jv7k2gqv9yvcagnqlh3k4b3adn7g3b";
+        rev = "af3087321723164309476c75bc60776c70471fc9";
+        sha256 = "1afbky7kbfk8z65jmnfky5p7icjvxv0qm8yikbhmxmzj61ry4fhy";
       };
     };
     libVersion = {
-      version = "10.0-2026-04-22";
+      version = "10.0-2026-04-24";
       libSources = {
         symbols.rev = "49f3091e7fea8d9b935635f3328cbf07b7548625";
         symbols.sha256 = "0iz4lb33wdsw4f82a0ln8ycgaf39gjws03mvl2j1q9npwj6xl1cm";
