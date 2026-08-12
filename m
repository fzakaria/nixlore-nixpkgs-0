From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pitchfork: remove unused 3 dots
Date: Wed, 12 Aug 2026 15:44:27 +0000
Message-ID: <551924.patch.906422d7dc6c@nixpkgs.nixlore.dev>
In-Reply-To: <551924@nixpkgs.nixlore.dev>
References: <551924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551924/commits/906422d7dc6cc7f859750cdbadfaa388dd09b813
X-GitHub-Login: esteve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pitchfork/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/pi/pitchfork/package.nix b/pkgs/by-name/pi/pitchfork/package.nix
index f5bb6aa350c0..a85640f5ebbd 100644
--- a/pkgs/by-name/pi/pitchfork/package.nix
+++ b/pkgs/by-name/pi/pitchfork/package.nix
@@ -7,7 +7,6 @@
   pnpmConfigHook,
   rustPlatform,
   stdenv,
-  ...
 }:
 
 let
