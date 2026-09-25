From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tlottie: 0-unstable-2026-09-11 -> 1.0.6
Date: Fri, 25 Sep 2026 15:36:06 +0000
Message-ID: <566890.patch.14692336deb5@nixpkgs.nixlore.dev>
In-Reply-To: <566890@nixpkgs.nixlore.dev>
References: <566890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566890/commits/14692336deb585842be15eecde0b8010817f4f39
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tl/tlottie/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tl/tlottie/package.nix b/pkgs/by-name/tl/tlottie/package.nix
index de0e931d2dee..71d392e0bafa 100644
--- a/pkgs/by-name/tl/tlottie/package.nix
+++ b/pkgs/by-name/tl/tlottie/package.nix
@@ -9,7 +9,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tlottie";
-  version = "0-unstable-2026-09-11";
+  version = "1.0.6";
 
   __structuredAttrs = true;
 
