From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kicad-testing-small: 10.0-2026-05-30 -> 10.0-2026-06-17
Date: Mon, 08 Jun 2026 02:43:07 +0000
Message-ID: <529362.patch.03ac78d9f568@nixpkgs.nixlore.dev>
In-Reply-To: <529362@nixpkgs.nixlore.dev>
References: <529362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529362/commits/03ac78d9f56869007536dfc14ec21e4482ee2070
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kicad/versions.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ki/kicad/versions.nix b/pkgs/by-name/ki/kicad/versions.nix
index db36a9ae69da..2d03e64711f2 100644
--- a/pkgs/by-name/ki/kicad/versions.nix
+++ b/pkgs/by-name/ki/kicad/versions.nix
@@ -25,14 +25,14 @@
   };
   "kicad-testing" = {
     kicadVersion = {
-      version = "10.0-2026-05-30";
+      version = "10.0-2026-06-17";
       src = {
-        rev = "81d0ec2f35bd2ce905e006d38274a5ab37d6baa9";
-        sha256 = "1ajnh1d8gpyyh53s766cr7n6x3h4z0hrlhmyi9dx86p4c6138qly";
+        rev = "b41b0e5630a4d8d9a12cf4c142f5e07343811257";
+        sha256 = "1bnbas2fshhh0dajq64d1jpiw3xp9zmxz0zzfvasz4bfc6gd89sq";
       };
     };
     libVersion = {
-      version = "10.0-2026-05-30";
+      version = "10.0-2026-06-17";
       libSources = {
         symbols.rev = "299c330ab364cfc3989d1ab6e82f1eabb9ddd915";
         symbols.sha256 = "05h8dbygch2kp4s5ikspxngwv999j7jwsiwm4pzwwcrir7dqzdfl";
