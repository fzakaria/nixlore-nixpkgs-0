From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wt: 4.11.4 -> 4.12.0
Date: Fri, 01 Aug 2025 02:47:13 +0000
Message-ID: <430014.patch.188a82889e1c@nixpkgs.nixlore.dev>
In-Reply-To: <430014@nixpkgs.nixlore.dev>
References: <430014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430014/commits/188a82889e1caee540600a78c1461ee36bd5bf41
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/wt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/wt/default.nix b/pkgs/development/libraries/wt/default.nix
index e88e45afdbf3..4f5580fac787 100644
--- a/pkgs/development/libraries/wt/default.nix
+++ b/pkgs/development/libraries/wt/default.nix
@@ -79,7 +79,7 @@ let
 in
 {
   wt4 = generic {
-    version = "4.11.4";
-    sha256 = "sha256-ynmOUONHo8VTq8nmD+/SpDPR7bHILw8mArvY2DZJ5Hk=";
+    version = "4.12.0";
+    sha256 = "sha256-/SM/iTp/TQU8nq647UAHexFb3S5n6pk3lDkra3AEjis=";
   };
 }
