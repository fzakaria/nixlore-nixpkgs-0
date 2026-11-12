From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aspino: update homepage
Date: Thu, 12 Nov 2026 12:29:32 +0000
Message-ID: <587168.patch.098249b0989e@nixpkgs.nixlore.dev>
In-Reply-To: <587168@nixpkgs.nixlore.dev>
References: <587168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587168/commits/098249b0989e05d85bd6bfecdfb0c5dbbd372a0a
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/aspino/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/as/aspino/package.nix b/pkgs/by-name/as/aspino/package.nix
index bf76293354d2..6642d43ba11c 100644
--- a/pkgs/by-name/as/aspino/package.nix
+++ b/pkgs/by-name/as/aspino/package.nix
@@ -56,6 +56,6 @@ stdenv.mkDerivation {
     maintainers = [ ];
     platforms = lib.platforms.unix;
     license = lib.licenses.asl20;
-    homepage = "https://alviano.net/software/maxino/";
+    homepage = "https://github.com/alviano/aspino";
   };
 }
