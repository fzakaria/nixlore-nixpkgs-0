From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-ghostty: 1.2-unstable-2025-11-27 -> 1.2-unstable-2026-01-02
Date: Wed, 25 Feb 2026 10:00:19 +0000
Message-ID: <493970.patch.c48d85cd2717@nixpkgs.nixlore.dev>
In-Reply-To: <493970@nixpkgs.nixlore.dev>
References: <493970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493970/commits/c48d85cd2717da1ab6dfff4d7bcffc2d359e3c13
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/parsing/tree-sitter/grammars/grammar-sources.nix  | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
index ddd1e0082771..77d0f6dc1b22 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
@@ -771,10 +771,10 @@
   };
 
   ghostty = {
-    version = "1.2-unstable-2025-11-27";
+    version = "1.2-unstable-2026-01-02";
     url = "github:bezhermoso/tree-sitter-ghostty";
-    rev = "c2f7af6d7250f63f01401a6d84b3e353e71ff3c3";
-    hash = "sha256-d9cJWhEHiAMxyNhUt7VR5IU5z/5oXn3m9aMsknexaNM=";
+    rev = "c14d6cb4dd36ff9dd569978491aa52e4726cbe86";
+    hash = "sha256-sVPr8jR6z0G68z3ZTdlMOXWguNGbZ/5apffNefm9apU=";
     meta = {
       license = lib.licenses.mit;
       maintainers = with lib.maintainers; [
