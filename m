From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-pkl: 0-unstable-2025-12-12 -> 0.20.0-unstable-2026-02-04
Date: Wed, 18 Feb 2026 04:28:19 +0000
Message-ID: <491619.patch.f1f2bc3537d4@nixpkgs.nixlore.dev>
In-Reply-To: <491619@nixpkgs.nixlore.dev>
References: <491619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491619/commits/f1f2bc3537d4c49b09f81bf6c3a743ac02487994
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/parsing/tree-sitter/grammars/grammar-sources.nix  | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
index d17653b7d2b8..17cdf751481e 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
@@ -1813,9 +1813,9 @@
   };
 
   pkl = {
-    version = "0-unstable-2025-12-12";
-    url = "github:apple/tree-sitter-pkl/ac58931956c000d3aeefbb55a81fc3c5bd6aecf0";
-    hash = "sha256-R0p9ceNjd9xnikxaCjDFwN4HkfRr+4ezVSlXqLP/YuQ=";
+    version = "0.20.0-unstable-2026-02-04";
+    url = "github:apple/tree-sitter-pkl/0be2b56dec91cf03d6b653dcbb24188dd5c44dd6";
+    hash = "sha256-KFXJR346h4ZR53EzhQRkThL7eFn0kb0z622jDHuHkEw=";
     meta = {
       license = lib.licenses.asl20;
       maintainers = with lib.maintainers; [
