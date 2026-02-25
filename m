From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-pkl: 0.20.0-unstable-2025-12-12 -> 0.20.0-unstable-2026-02-24
Date: Wed, 25 Feb 2026 10:13:32 +0000
Message-ID: <493976.patch.599ddeb6c6e2@nixpkgs.nixlore.dev>
In-Reply-To: <493976@nixpkgs.nixlore.dev>
References: <493976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493976/commits/599ddeb6c6e2339f6558b677a2c5d5f2a407effe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/parsing/tree-sitter/grammars/grammar-sources.nix  | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
index ddd1e0082771..646aea019f12 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
@@ -1914,10 +1914,10 @@
   };
 
   pkl = {
-    version = "0.20.0-unstable-2025-12-12";
+    version = "0.20.0-unstable-2026-02-24";
     url = "github:apple/tree-sitter-pkl";
-    rev = "ac58931956c000d3aeefbb55a81fc3c5bd6aecf0";
-    hash = "sha256-R0p9ceNjd9xnikxaCjDFwN4HkfRr+4ezVSlXqLP/YuQ=";
+    rev = "a02fc36f6001a22e7fdf35eaabbadb7b39c74ba5";
+    hash = "sha256-t+N4oxqZpzm3qHkbjUVyGzeVS56u1oFVx0MtgTBe0bk=";
     meta = {
       license = lib.licenses.asl20;
       maintainers = with lib.maintainers; [
