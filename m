From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] haskell.compiler.ghc912: 9.12.2 -> 9.12.4
Date: Sun, 29 Mar 2026 12:42:01 +0000
Message-ID: <504678.patch.630292d1706d@nixpkgs.nixlore.dev>
In-Reply-To: <504678@nixpkgs.nixlore.dev>
References: <504678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504678/commits/630292d1706d8455094fa95adf90db1bd5259d23
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/haskell-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 5c5c7fff8c94..21ffa44ee393 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -66,7 +66,7 @@ let
     ghc96 = sets.ghc967;
     ghc98 = sets.ghc984;
     ghc910 = sets.ghc9103;
-    ghc912 = sets.ghc9122;
+    ghc912 = sets.ghc9124;
     ghc914 = sets.ghc9141;
   };
 in
