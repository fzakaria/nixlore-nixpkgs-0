From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-php-only: 0.25.0-unstable-2026-09-24 -> 0.25.1-unstable-2026-10-06
Date: Wed, 07 Oct 2026 12:49:53 +0000
Message-ID: <571308.patch.7e45206eb23d@nixpkgs.nixlore.dev>
In-Reply-To: <571308@nixpkgs.nixlore.dev>
References: <571308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571308/commits/7e45206eb23d30338db7a97c826cb7d6e3c0a379
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 0bb9f071739e..92be48f7dd7d 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -2260,10 +2260,10 @@
   };
 
   php-only = {
-    version = "0.25.0-unstable-2026-09-24";
+    version = "0.25.1-unstable-2026-10-06";
     url = "github:tree-sitter/tree-sitter-php";
-    rev = "92b5271b60bec77fb65b5e5bc41561e8dac81299";
-    hash = "sha256-EkKYb9jatSl0/o+7tO2O3vx44ufDmZ4YJ/6t4il/Yk0=";
+    rev = "58d5643086ae60e93a3746cca648363ee97c8761";
+    hash = "sha256-L8c2OkkwryR5wpqYS++Zn8ZJ85wr//dvH2oe1PJcE8o=";
     meta = {
       license = lib.licenses.mit;
       maintainers = with lib.maintainers; [
