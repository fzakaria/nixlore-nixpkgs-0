From: "raducu427" <marius-catalin.raducan@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] corrected maintainer's name
Date: Tue, 18 Aug 2026 21:51:22 +0000
Message-ID: <554080.patch.285aaccd0b3b@nixpkgs.nixlore.dev>
In-Reply-To: <554080@nixpkgs.nixlore.dev>
References: <554080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554080/commits/285aaccd0b3b6ee7c3ad753f154d1c41e22329f9
X-GitHub-Login: raducu427
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sk/sweet-kde/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sk/sweet-kde/package.nix b/pkgs/by-name/sk/sweet-kde/package.nix
index efbd106bbd75..371a83a0bf71 100644
--- a/pkgs/by-name/sk/sweet-kde/package.nix
+++ b/pkgs/by-name/sk/sweet-kde/package.nix
@@ -41,7 +41,7 @@ stdenvNoCC.mkDerivation {
     description = "Sweet plasma style theme";
     homepage = "https://github.com/EliverLara/Sweet-kde";
     license = lib.licenses.gpl3Only;
-    maintainers = [ lib.maintainers.raducu42 ];
+    maintainers = [ lib.maintainers.raducu427 ];
     platforms = lib.platforms.all;
   };
 }
