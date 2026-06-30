From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kicad-testing: 10.0-2026-06-26 -> 10.0-2026-07-09
Date: Tue, 30 Jun 2026 23:57:08 +0000
Message-ID: <537232.patch.3b60cb6988be@nixpkgs.nixlore.dev>
In-Reply-To: <537232@nixpkgs.nixlore.dev>
References: <537232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537232/commits/3b60cb6988be23b679dca1a04603948f298569bc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kicad/versions.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ki/kicad/versions.nix b/pkgs/by-name/ki/kicad/versions.nix
index 1585e6514867..faf8d0d696cf 100644
--- a/pkgs/by-name/ki/kicad/versions.nix
+++ b/pkgs/by-name/ki/kicad/versions.nix
@@ -25,14 +25,14 @@
   };
   "kicad-testing" = {
     kicadVersion = {
-      version = "10.0-2026-06-26";
+      version = "10.0-2026-07-09";
       src = {
-        rev = "688f1186b437515b35a0619c1d5e9df6171b80e3";
-        sha256 = "1n2qh2daz5avncwc0r65bwjdfrw7bzh11mzrwv57avl9bm2dk9mj";
+        rev = "d3b8ca6d7d750e499b96306ba56888aefb0d0936";
+        sha256 = "07shf3nfn9jz5m4r4kskvgx157sx4q62zl4cqn7vy2x8vxlhgsxh";
       };
     };
     libVersion = {
-      version = "10.0-2026-06-26";
+      version = "10.0-2026-07-09";
       libSources = {
         symbols.rev = "5a6700bbb3f2a3b05d123a1a1af770cfbb5bc7d3";
         symbols.sha256 = "1ns0lg360h3h55w2xv5lyj0qzy6nc1cr02vll95c0vma34rc1qwa";
