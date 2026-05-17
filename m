From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sdl-jstest: 0.2.2-unstable-2025-11-28 -> 0-unstable-2025-11-28
Date: Sun, 17 May 2026 16:51:24 +0000
Message-ID: <521298.patch.8de2af90da78@nixpkgs.nixlore.dev>
In-Reply-To: <521298@nixpkgs.nixlore.dev>
References: <521298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521298/commits/8de2af90da78a277d39da4e8359b2da22955f299
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/sdl-jstest/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sd/sdl-jstest/package.nix b/pkgs/by-name/sd/sdl-jstest/package.nix
index e7b66c27ad24..08914da91f35 100644
--- a/pkgs/by-name/sd/sdl-jstest/package.nix
+++ b/pkgs/by-name/sd/sdl-jstest/package.nix
@@ -13,7 +13,7 @@
 
 stdenv.mkDerivation {
   pname = "sdl-jstest";
-  version = "0.2.2-unstable-2025-11-28";
+  version = "0-unstable-2025-11-28";
 
   src = fetchFromGitHub {
     owner = "Grumbel";
