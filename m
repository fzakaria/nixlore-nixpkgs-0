From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kicad-testing: 9.0-2026-01-10 -> 9.0-2026-02-08
Date: Sun, 18 Jan 2026 20:42:54 +0000
Message-ID: <481424.patch.ec9883f14950@nixpkgs.nixlore.dev>
In-Reply-To: <481424@nixpkgs.nixlore.dev>
References: <481424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481424/commits/ec9883f14950fc157acc966fc91c9743ae2ccb20
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kicad/versions.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ki/kicad/versions.nix b/pkgs/by-name/ki/kicad/versions.nix
index 1db754067278..7e46e4e184ea 100644
--- a/pkgs/by-name/ki/kicad/versions.nix
+++ b/pkgs/by-name/ki/kicad/versions.nix
@@ -25,14 +25,14 @@
   };
   "kicad-testing" = {
     kicadVersion = {
-      version = "9.0-2026-01-10";
+      version = "9.0-2026-02-08";
       src = {
-        rev = "f6fb40f1108f3a7f9c78ad9d8d1f0fda1cf0069b";
-        sha256 = "1lg7jjl80x8apy98fxs6fjxqdkdji7kw195qwjhrwl1vlxlmd3y0";
+        rev = "05004b802679b8cca354ff36618be3aece49fbd6";
+        sha256 = "1w6pm243plbql1ylyjb2x8hvkcbbs7ijdh4r8ivlc2dhhr9pihb9";
       };
     };
     libVersion = {
-      version = "9.0-2026-01-10";
+      version = "9.0-2026-02-08";
       libSources = {
         symbols.rev = "65d897cc92950ff2af888eb67e527ba7a2b99fe8";
         symbols.sha256 = "08qb4rqxsyhrcvj1k200m2c06jjy7jwjmf9n1qkcm0biqqc5dba4";
