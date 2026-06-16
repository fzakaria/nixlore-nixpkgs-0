From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wt: 4.13.2 -> 4.14.1
Date: Tue, 16 Jun 2026 09:50:38 +0000
Message-ID: <532262.patch.b0f6776ea308@nixpkgs.nixlore.dev>
In-Reply-To: <532262@nixpkgs.nixlore.dev>
References: <532262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532262/commits/b0f6776ea3084c1a48b8eab4cfde03093a531311
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/wt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/wt/default.nix b/pkgs/development/libraries/wt/default.nix
index a12fa1fc08e0..689aff5f062d 100644
--- a/pkgs/development/libraries/wt/default.nix
+++ b/pkgs/development/libraries/wt/default.nix
@@ -87,7 +87,7 @@ let
 in
 {
   wt4 = generic {
-    version = "4.13.2";
-    sha256 = "sha256-UK0r99f8ub7YPETiz3Ka/jCkJmF4qc7R8ZLkb/RWQCI=";
+    version = "4.14.1";
+    sha256 = "sha256-9ABX6ZyZmiTjWskre4slbSVa/OHyvoLGANHtM04LBmY=";
   };
 }
