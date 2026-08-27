From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-vhdl: 1.5.0-unstable-2026-08-10 -> 2.0.3-unstable-2026-09-14
Date: Thu, 27 Aug 2026 02:50:18 +0000
Message-ID: <556898.patch.a7edaa622eae@nixpkgs.nixlore.dev>
In-Reply-To: <556898@nixpkgs.nixlore.dev>
References: <556898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556898/commits/a7edaa622eaeb45c7bd7aeb4514943787822cbdf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 238644870d58..e131a7a970fc 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -3396,10 +3396,10 @@
   };
 
   vhdl = {
-    version = "1.5.0-unstable-2026-08-10";
+    version = "2.0.3-unstable-2026-09-14";
     url = "github:jpt13653903/tree-sitter-vhdl";
-    rev = "68dc07f69d9571c2ebea6b32f995925905d09741";
-    hash = "sha256-TWn6KXkn+FTIATpATrMTCWk8HknZCUEK0dllkljP/z4=";
+    rev = "9be8e45c3ae7e7a4373a943a5c81ff92ce3656f8";
+    hash = "sha256-TU1dnMty8+OD24993bb7PB2M0RuzvKElWk4IkTCwGeg=";
     meta = {
       license = lib.licenses.mit;
       maintainers = with lib.maintainers; [
