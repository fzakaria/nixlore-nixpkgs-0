From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] quartus-prime-lite: add myself to maintainers
Date: Mon, 27 Jul 2026 14:35:09 +0000
Message-ID: <546323.patch.e9119f072f4f@nixpkgs.nixlore.dev>
In-Reply-To: <546323@nixpkgs.nixlore.dev>
References: <546323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546323/commits/e9119f072f4f397f4fee46b67986dc76abe239b8
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quartus-prime-lite/quartus.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/qu/quartus-prime-lite/quartus.nix b/pkgs/by-name/qu/quartus-prime-lite/quartus.nix
index 1c4e231c1451..8958d44984fe 100644
--- a/pkgs/by-name/qu/quartus-prime-lite/quartus.nix
+++ b/pkgs/by-name/qu/quartus-prime-lite/quartus.nix
@@ -133,6 +133,7 @@ stdenv.mkDerivation {
       bjornfor
       kwohlfahrt
       zainkergaye
+      doronbehar
     ];
   };
 }
