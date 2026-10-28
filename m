From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wt: 4.14.4 -> 4.15.0
Date: Wed, 28 Oct 2026 15:25:57 +0000
Message-ID: <580094.patch.d50ea65d0fee@nixpkgs.nixlore.dev>
In-Reply-To: <580094@nixpkgs.nixlore.dev>
References: <580094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580094/commits/d50ea65d0fee570cdcdc692fb6b22e2050b989ae
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/wt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/wt/default.nix b/pkgs/development/libraries/wt/default.nix
index 925c041c5657..1c00c024644a 100644
--- a/pkgs/development/libraries/wt/default.nix
+++ b/pkgs/development/libraries/wt/default.nix
@@ -87,7 +87,7 @@ let
 in
 {
   wt4 = generic {
-    version = "4.14.4";
-    hash = "sha256-Hx3Sc6m+diFjyc+j+lJAOKsT9q3PzbyUE36k7G95Iy8=";
+    version = "4.15.0";
+    hash = "sha256-vaT3kjTva6jI3f9LBDZ6dS06f91xOHpuVn582czdm2I=";
   };
 }
