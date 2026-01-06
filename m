From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bruijn: 0-unstable-2025-11-01 -> 0-unstable-2025-12-07
Date: Tue, 06 Jan 2026 15:32:56 +0000
Message-ID: <477471.patch.c5d36d11b554@nixpkgs.nixlore.dev>
In-Reply-To: <477471@nixpkgs.nixlore.dev>
References: <477471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477471/commits/c5d36d11b5540258f7ac07de4f11fb79fe9a83c4
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/marvinborner/bruijn/compare/c37a9d27b9f654b1e0118d32269a1548800b062b...3f329f0299c944205293eceec72be25418fd9f0b
---
 pkgs/by-name/br/bruijn/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/br/bruijn/generated.nix b/pkgs/by-name/br/bruijn/generated.nix
index 4f1bf046f911..e1111044faf4 100644
--- a/pkgs/by-name/br/bruijn/generated.nix
+++ b/pkgs/by-name/br/bruijn/generated.nix
@@ -22,10 +22,10 @@
 }:
 mkDerivation {
   pname = "bruijn";
-  version = "0-unstable-2025-11-01";
+  version = "0-unstable-2025-12-07";
   src = fetchzip {
-    url = "https://github.com/marvinborner/bruijn/archive/c37a9d27b9f654b1e0118d32269a1548800b062b.tar.gz";
-    sha256 = "1a667693agsc559yy4k04gxv1hlsgkn3aw64yvg876fbn5dr7sk3";
+    url = "https://github.com/marvinborner/bruijn/archive/3f329f0299c944205293eceec72be25418fd9f0b.tar.gz";
+    sha256 = "0qx7x50bz0yw0iwg4ymxipzqbh7ki729rbfwxrmijnwbxijlsr01";
   };
   isLibrary = true;
   isExecutable = true;
