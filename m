From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-wesl: 0-unstable-2025-09-26 -> 0.1.0-unstable-2026-10-02
Date: Sat, 03 Oct 2026 03:03:37 +0000
Message-ID: <569653.patch.9ebc688dd605@nixpkgs.nixlore.dev>
In-Reply-To: <569653@nixpkgs.nixlore.dev>
References: <569653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569653/commits/9ebc688dd605cc61a3ecddfd7ac5549d720aaeb4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 2b626ef3801e..4967abf6e5f8 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -3495,10 +3495,10 @@
   };
 
   wesl = {
-    version = "0-unstable-2025-09-26";
+    version = "0.1.0-unstable-2026-10-02";
     url = "github:wgsl-tooling-wg/tree-sitter-wesl";
-    rev = "3fa2b96bf5c217dae9bf663e2051fcdad0762c19";
-    hash = "sha256-O3n65StgGhxfdwYF/QPBTdkXEGjY2ajHeLpF5JWuTc8=";
+    rev = "b600a65818e4dd7f4d32407d1427643c27f3c389";
+    hash = "sha256-hf/dSdWkvmEICrHRNq6HNz2RqOWt5bMEhd+1RUOs/W4=";
     meta = {
       license = lib.licenses.mit;
       maintainers = with lib.maintainers; [
