From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kicad-testing: 10.0-2026-11-02 -> 10.0-2026-11-20
Date: Sun, 08 Nov 2026 15:10:50 +0000
Message-ID: <584968.patch.4df0d3520701@nixpkgs.nixlore.dev>
In-Reply-To: <584968@nixpkgs.nixlore.dev>
References: <584968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584968/commits/4df0d35207018d11cc6128a95188813213033f91
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kicad/versions.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ki/kicad/versions.nix b/pkgs/by-name/ki/kicad/versions.nix
index d407c5a7783f..8de29e0494fc 100644
--- a/pkgs/by-name/ki/kicad/versions.nix
+++ b/pkgs/by-name/ki/kicad/versions.nix
@@ -25,14 +25,14 @@
   };
   "kicad-testing" = {
     kicadVersion = {
-      version = "10.0-2026-11-02";
+      version = "10.0-2026-11-20";
       src = {
-        rev = "393c65ff26e7aecc472fbc62b811ed71e17f06a2";
-        sha256 = "0ngsqrwvhriw2xnxnirix2igmaqgs833drjrd3l89ha8ngdah1j6";
+        rev = "8d1aa23b624f170f762f012e732170313e74a901";
+        sha256 = "136f6dccz6f8ak26j0h5q89rq9nxllm9q5gp5drk8n410hnmszbg";
       };
     };
     libVersion = {
-      version = "10.0-2026-11-02";
+      version = "10.0-2026-11-20";
       libSources = {
         symbols.rev = "402e704beb3ed5d6d15f689d31a3273fdce7240f";
         symbols.sha256 = "043jj2wadj5w9f0w9rh3fr2c36cf5alb4qyd16x8gr9h87v7grg1";
