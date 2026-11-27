From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tack: add qweered to maintainers
Date: Fri, 27 Nov 2026 05:33:26 +0000
Message-ID: <593975.patch.cad3623aab9e@nixpkgs.nixlore.dev>
In-Reply-To: <593975@nixpkgs.nixlore.dev>
References: <593975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593975/commits/cad3623aab9e807f62b574c1341c2337dd899279
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tack/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ta/tack/package.nix b/pkgs/by-name/ta/tack/package.nix
index d8b14f469cd5..883944479725 100644
--- a/pkgs/by-name/ta/tack/package.nix
+++ b/pkgs/by-name/ta/tack/package.nix
@@ -61,6 +61,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       faukah
       max
       NotAShelf
+      qweered
     ];
   };
 })
