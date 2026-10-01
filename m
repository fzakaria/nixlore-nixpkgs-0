From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wt: 4.14.3 -> 4.14.4
Date: Thu, 01 Oct 2026 12:42:19 +0000
Message-ID: <569015.patch.d3b402b61a95@nixpkgs.nixlore.dev>
In-Reply-To: <569015@nixpkgs.nixlore.dev>
References: <569015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569015/commits/d3b402b61a9508105ca1c77b931195ec203cce66
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/wt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/wt/default.nix b/pkgs/development/libraries/wt/default.nix
index a3f317ea361f..925c041c5657 100644
--- a/pkgs/development/libraries/wt/default.nix
+++ b/pkgs/development/libraries/wt/default.nix
@@ -87,7 +87,7 @@ let
 in
 {
   wt4 = generic {
-    version = "4.14.3";
-    hash = "sha256-fESauuMQIQIY/pl2D9KSoRHrijzZN6g6j+S9cHB++Ps=";
+    version = "4.14.4";
+    hash = "sha256-Hx3Sc6m+diFjyc+j+lJAOKsT9q3PzbyUE36k7G95Iy8=";
   };
 }
