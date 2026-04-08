From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-yuck: 0.0.2-unstable-2024-05-05 -> 0.0.2-unstable-2026-04-03
Date: Wed, 08 Apr 2026 17:14:04 +0000
Message-ID: <508006.patch.d7ee3ed670d5@nixpkgs.nixlore.dev>
In-Reply-To: <508006@nixpkgs.nixlore.dev>
References: <508006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508006/commits/d7ee3ed670d5e19857dba627091f1546c718493a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/parsing/tree-sitter/grammars/grammar-sources.nix  | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
index bf672fccf608..27471548c6b2 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
@@ -3127,10 +3127,10 @@
   };
 
   yuck = {
-    version = "0.0.2-unstable-2024-05-05";
+    version = "0.0.2-unstable-2026-04-03";
     url = "github:Philipp-M/tree-sitter-yuck";
-    rev = "e877f6ade4b77d5ef8787075141053631ba12318";
-    hash = "sha256-l8c1/7q8S78jGyl+VAVVgs8wq58PrrjycyJfWXsCgAI=";
+    rev = "6c60112b3b3e739fb1ca4a8ea4bea2b6ffe11318";
+    hash = "sha256-ZbUN9lv2nGgpQ0rU+H38gSCdCSav//47ESHXDMuQX7c=";
     meta = {
       license = lib.licenses.mit;
       maintainers = with lib.maintainers; [
