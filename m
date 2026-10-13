From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-inko: 0.5.1 -> 0.9.0
Date: Tue, 13 Oct 2026 19:02:31 +0000
Message-ID: <573725.patch.48ea3fa7e444@nixpkgs.nixlore.dev>
In-Reply-To: <573725@nixpkgs.nixlore.dev>
References: <573725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573725/commits/48ea3fa7e4443bc05d5a80197b8822af5f69abf3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 6cff2008cada..efa5fe52804d 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -1422,9 +1422,9 @@
   };
 
   inko = {
-    version = "0.5.1";
+    version = "0.9.0";
     url = "github:inko-lang/tree-sitter-inko";
-    hash = "sha256-bt/T6O/7of8r9DrA6DU8pM4vWlBCgWWzw89GZbDyJnw=";
+    hash = "sha256-thSOSJLxRztyp3krxS2yGUTCof42JotCcFmK08/Lb4M=";
     meta = {
       license = lib.licenses.mpl20;
       maintainers = with lib.maintainers; [
