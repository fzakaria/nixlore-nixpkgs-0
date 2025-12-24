From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sdl-jstest: 0.2.2-unstable-2025-12-05 -> 0.2.2-unstable-2025-11-28
Date: Wed, 24 Dec 2025 23:32:20 +0000
Message-ID: <473955.patch.a6ad7ad231f4@nixpkgs.nixlore.dev>
In-Reply-To: <473955@nixpkgs.nixlore.dev>
References: <473955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473955/commits/a6ad7ad231f494417e40453a5f029803ee2746e6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/sdl-jstest/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sd/sdl-jstest/package.nix b/pkgs/by-name/sd/sdl-jstest/package.nix
index 7eb0e8a218eb..e7b66c27ad24 100644
--- a/pkgs/by-name/sd/sdl-jstest/package.nix
+++ b/pkgs/by-name/sd/sdl-jstest/package.nix
@@ -13,7 +13,7 @@
 
 stdenv.mkDerivation {
   pname = "sdl-jstest";
-  version = "0.2.2-unstable-2025-12-05";
+  version = "0.2.2-unstable-2025-11-28";
 
   src = fetchFromGitHub {
     owner = "Grumbel";
