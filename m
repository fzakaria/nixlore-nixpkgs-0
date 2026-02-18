From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-ghostty: 0-unstable-2025-11-27 -> 1.2-unstable-2026-01-02
Date: Wed, 18 Feb 2026 04:22:02 +0000
Message-ID: <491615.patch.48f8973de575@nixpkgs.nixlore.dev>
In-Reply-To: <491615@nixpkgs.nixlore.dev>
References: <491615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491615/commits/48f8973de5758b3b75505306c2b9664e71c74bb1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/parsing/tree-sitter/grammars/grammar-sources.nix  | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
index d17653b7d2b8..11228c9b8efe 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
@@ -734,9 +734,9 @@
   };
 
   ghostty = {
-    version = "0-unstable-2025-11-27";
-    url = "github:bezhermoso/tree-sitter-ghostty/c2f7af6d7250f63f01401a6d84b3e353e71ff3c3";
-    hash = "sha256-d9cJWhEHiAMxyNhUt7VR5IU5z/5oXn3m9aMsknexaNM=";
+    version = "1.2-unstable-2026-01-02";
+    url = "github:bezhermoso/tree-sitter-ghostty/c14d6cb4dd36ff9dd569978491aa52e4726cbe86";
+    hash = "sha256-sVPr8jR6z0G68z3ZTdlMOXWguNGbZ/5apffNefm9apU=";
     meta = {
       license = lib.licenses.mit;
       maintainers = with lib.maintainers; [
