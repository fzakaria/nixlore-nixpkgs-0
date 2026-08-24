From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arcanist: 0-unstable-2026-07-19 -> 2026.27
Date: Mon, 24 Aug 2026 10:28:07 +0000
Message-ID: <556036.patch.e8efcbaab128@nixpkgs.nixlore.dev>
In-Reply-To: <556036@nixpkgs.nixlore.dev>
References: <556036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556036/commits/e8efcbaab1285e31b92fc7671c0a9e9e607b6d27
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arcanist/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ar/arcanist/package.nix b/pkgs/by-name/ar/arcanist/package.nix
index 287a40c7d53c..cf0bc092e0ac 100644
--- a/pkgs/by-name/ar/arcanist/package.nix
+++ b/pkgs/by-name/ar/arcanist/package.nix
@@ -28,7 +28,7 @@ let
 in
 stdenv.mkDerivation {
   pname = "arcanist";
-  version = "0-unstable-2026-07-19";
+  version = "2026.27";
 
   # The phorgeit fork is the maintained continuation of the upstream
   # (archived) phacility/arcanist.
