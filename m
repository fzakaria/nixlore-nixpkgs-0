From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kicad-testing-small: 10.0-2026-11-20 -> 10.0-2026-11-21
Date: Wed, 25 Nov 2026 05:35:32 +0000
Message-ID: <592833.patch.a1b11acc48d4@nixpkgs.nixlore.dev>
In-Reply-To: <592833@nixpkgs.nixlore.dev>
References: <592833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592833/commits/a1b11acc48d49895d29df6d6cfdbffb3a532d0c3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kicad/versions.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ki/kicad/versions.nix b/pkgs/by-name/ki/kicad/versions.nix
index 8de29e0494fc..6e677870d22b 100644
--- a/pkgs/by-name/ki/kicad/versions.nix
+++ b/pkgs/by-name/ki/kicad/versions.nix
@@ -25,14 +25,14 @@
   };
   "kicad-testing" = {
     kicadVersion = {
-      version = "10.0-2026-11-20";
+      version = "10.0-2026-11-21";
       src = {
-        rev = "8d1aa23b624f170f762f012e732170313e74a901";
-        sha256 = "136f6dccz6f8ak26j0h5q89rq9nxllm9q5gp5drk8n410hnmszbg";
+        rev = "db68fe6344f642d1e25c3c6a387700a183f8fa14";
+        sha256 = "0gs3n7vcmdban4aqshdck5hqsf8spmv6pm0lvjaxnrrhmydkl5rv";
       };
     };
     libVersion = {
-      version = "10.0-2026-11-20";
+      version = "10.0-2026-11-21";
       libSources = {
         symbols.rev = "402e704beb3ed5d6d15f689d31a3273fdce7240f";
         symbols.sha256 = "043jj2wadj5w9f0w9rh3fr2c36cf5alb4qyd16x8gr9h87v7grg1";
