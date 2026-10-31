From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-dune: 0-unstable-2026-05-21 -> 0.1.1-unstable-2026-11-11
Date: Sat, 31 Oct 2026 03:04:46 +0000
Message-ID: <581247.patch.81554f3534b1@nixpkgs.nixlore.dev>
In-Reply-To: <581247@nixpkgs.nixlore.dev>
References: <581247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581247/commits/81554f3534b107d3ff4a13e78759e5ba09bf1ca7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 526026eaf0c9..abee08d86bc5 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -595,10 +595,10 @@
   };
 
   dune = {
-    version = "0-unstable-2026-05-21";
+    version = "0.1.1-unstable-2026-11-11";
     url = "github:tmcgilchrist/tree-sitter-dune";
-    rev = "dd00f0d232e5f081b583966a414994338614b35b";
-    hash = "sha256-yJYuK1uPgN2DH8SIq67prQ1eEazPeBQNlPgGdkEjjHg=";
+    rev = "85420ce227000091fe759add76f73d088f6b79c4";
+    hash = "sha256-8mQLq+vu7ypfkXZ9Lx1FYlh5m/Z4f/7CyYnB4Ve/D+A=";
     meta = {
       license = lib.licenses.mit;
       maintainers = with lib.maintainers; [
