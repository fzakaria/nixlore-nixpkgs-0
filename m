From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kicad-testing: 10.0-2026-11-20 -> 10.0-2026-11-30
Date: Tue, 01 Dec 2026 04:41:09 +0000
Message-ID: <595941.patch.98644cee05eb@nixpkgs.nixlore.dev>
In-Reply-To: <595941@nixpkgs.nixlore.dev>
References: <595941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595941/commits/98644cee05eba475a46e74e78ceed570b9889e68
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kicad/versions.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ki/kicad/versions.nix b/pkgs/by-name/ki/kicad/versions.nix
index 8de29e0494fc..5b71012e28b9 100644
--- a/pkgs/by-name/ki/kicad/versions.nix
+++ b/pkgs/by-name/ki/kicad/versions.nix
@@ -25,14 +25,14 @@
   };
   "kicad-testing" = {
     kicadVersion = {
-      version = "10.0-2026-11-20";
+      version = "10.0-2026-11-30";
       src = {
-        rev = "8d1aa23b624f170f762f012e732170313e74a901";
-        sha256 = "136f6dccz6f8ak26j0h5q89rq9nxllm9q5gp5drk8n410hnmszbg";
+        rev = "f4cfff52e14d81108e68d1a74d9404bc664621ef";
+        sha256 = "1xlgzsc95crn5f7scg29grn8qam5wd0xnpcwnylrbjhm9aalnwx6";
       };
     };
     libVersion = {
-      version = "10.0-2026-11-20";
+      version = "10.0-2026-11-30";
       libSources = {
         symbols.rev = "402e704beb3ed5d6d15f689d31a3273fdce7240f";
         symbols.sha256 = "043jj2wadj5w9f0w9rh3fr2c36cf5alb4qyd16x8gr9h87v7grg1";
