From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cen64: 0.3-unstable-2025-10-26 -> 0-unstable-2025-10-26
Date: Sun, 10 May 2026 18:27:38 +0000
Message-ID: <518789.patch.0025a4d105a2@nixpkgs.nixlore.dev>
In-Reply-To: <518789@nixpkgs.nixlore.dev>
References: <518789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518789/commits/0025a4d105a28e22015ca418b0212271ded6f10a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/cen64/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ce/cen64/package.nix b/pkgs/by-name/ce/cen64/package.nix
index 3301875adc2f..15c130e1f231 100644
--- a/pkgs/by-name/ce/cen64/package.nix
+++ b/pkgs/by-name/ce/cen64/package.nix
@@ -12,7 +12,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cen64";
-  version = "0.3-unstable-2025-10-26";
+  version = "0-unstable-2025-10-26";
 
   src = fetchFromGitHub {
     owner = "n64dev";
