From: "LodWKobku" <101132529+LodWKobku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pear-desktop: fix minor formating error found by treefmt
Date: Tue, 28 Apr 2026 16:15:50 +0000
Message-ID: <514459.patch.c68f1c976b31@nixpkgs.nixlore.dev>
In-Reply-To: <514459@nixpkgs.nixlore.dev>
References: <514459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514459/commits/c68f1c976b31a2c2b8505e5711e5524cd5006027
X-GitHub-Login: LodWKobku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/pear-desktop/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pe/pear-desktop/package.nix b/pkgs/by-name/pe/pear-desktop/package.nix
index c1b51043cc0d..f139bfdd5c3a 100644
--- a/pkgs/by-name/pe/pear-desktop/package.nix
+++ b/pkgs/by-name/pe/pear-desktop/package.nix
@@ -12,7 +12,7 @@
   pnpmConfigHook,
   makeDesktopItem,
   nix-update-script,
-  noto-fonts-cjk-sans, 
+  noto-fonts-cjk-sans,
   writeText,
 }:
 
