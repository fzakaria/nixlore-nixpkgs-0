From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cen64: 0.3-unstable-2025-10-24 -> 0.3-unstable-2025-10-26
Date: Sun, 16 Nov 2025 19:07:10 +0000
Message-ID: <462326.patch.e25113dd1433@nixpkgs.nixlore.dev>
In-Reply-To: <462326@nixpkgs.nixlore.dev>
References: <462326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462326/commits/e25113dd1433b44b2fc8c963b90a1fb482457d9f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/cen64/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ce/cen64/package.nix b/pkgs/by-name/ce/cen64/package.nix
index 38f8abc10daa..7153d395105a 100644
--- a/pkgs/by-name/ce/cen64/package.nix
+++ b/pkgs/by-name/ce/cen64/package.nix
@@ -12,7 +12,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cen64";
-  version = "0.3-unstable-2025-10-24";
+  version = "0.3-unstable-2025-10-26";
 
   src = fetchFromGitHub {
     owner = "n64dev";
