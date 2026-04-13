From: "Maga" <magahupper25@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix typo in version number
Date: Mon, 13 Apr 2026 16:45:22 +0000
Message-ID: <509624.patch.c8a61391f0b7@nixpkgs.nixlore.dev>
In-Reply-To: <509624@nixpkgs.nixlore.dev>
References: <509624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509624/commits/c8a61391f0b70fe4dc1e96805e7b7c247ee0f9ef
X-GitHub-Login: Maga-pium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/ankama-launcher/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/an/ankama-launcher/package.nix b/pkgs/by-name/an/ankama-launcher/package.nix
index 1813948f2086..8b7510c8831e 100644
--- a/pkgs/by-name/an/ankama-launcher/package.nix
+++ b/pkgs/by-name/an/ankama-launcher/package.nix
@@ -5,7 +5,7 @@
 }:
 let
   pname = "ankama-launcher";
-  version = "3.4.8";
+  version = "3.14.8";
 
   # The original URL for the launcher is:
   # https://launcher.cdn.ankama.com/installers/production/Ankama%20Launcher-Setup-x86_64.AppImage
