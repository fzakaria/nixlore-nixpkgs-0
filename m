From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-markdown-inline: 0.5.3 -> 0.5.4
Date: Sat, 24 Oct 2026 11:04:02 +0000
Message-ID: <578281.patch.f3715f064665@nixpkgs.nixlore.dev>
In-Reply-To: <578281@nixpkgs.nixlore.dev>
References: <578281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578281/commits/f3715f0646655c9f9b84d4a7c88639279cde875a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 7ef479bba8d7..38b98f5cb010 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -1855,9 +1855,9 @@
 
   markdown-inline = {
     language = "markdown_inline";
-    version = "0.5.3";
+    version = "0.5.4";
     url = "github:tree-sitter-grammars/tree-sitter-markdown";
-    hash = "sha256-WUVN7+lzDI+VC5PuJjhHiS4JpVr1x0Ic30i2tVrI6W8=";
+    hash = "sha256-8T5EiN8t6nMaKndAxff1hl2DIAhTQY/58oavD9ZrJ5c=";
     location = "tree-sitter-markdown-inline";
     meta = {
       license = lib.licenses.mit;
