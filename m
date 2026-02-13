From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blend2d: 0.21.2-unstable-2025-11-29 -> 0-unstable-2025-11-29
Date: Fri, 13 Feb 2026 01:56:00 +0000
Message-ID: <489985.patch.2072a646c2f7@nixpkgs.nixlore.dev>
In-Reply-To: <489985@nixpkgs.nixlore.dev>
References: <489985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489985/commits/2072a646c2f73dd1e5a5b7727181650db7218b29
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blend2d/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bl/blend2d/package.nix b/pkgs/by-name/bl/blend2d/package.nix
index 717608aca030..f59631a3bbe2 100644
--- a/pkgs/by-name/bl/blend2d/package.nix
+++ b/pkgs/by-name/bl/blend2d/package.nix
@@ -9,7 +9,7 @@
 
 stdenv.mkDerivation {
   pname = "blend2d";
-  version = "0.21.2-unstable-2025-11-29";
+  version = "0-unstable-2025-11-29";
 
   src = fetchFromGitHub {
     owner = "blend2d";
