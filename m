From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-t32: 9.0.3 -> 10.0.0
Date: Sat, 14 Nov 2026 19:01:40 +0000
Message-ID: <588303.patch.a2785a760986@nixpkgs.nixlore.dev>
In-Reply-To: <588303@nixpkgs.nixlore.dev>
References: <588303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588303/commits/a2785a7609862fbf818bd66a04588e7d3cf9b4a5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 680d67c91d0d..d02e647fdcd1 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -3051,9 +3051,9 @@
   };
 
   t32 = {
-    version = "9.0.3";
+    version = "10.0.0";
     url = "github:xasc/tree-sitter-t32";
-    hash = "sha256-tM0xN+boHCJzK16jRZKQYk/KkwEBut7KGZxj8KDHMMg=";
+    hash = "sha256-2hev+G+wDfrPlSjsgCKAg5/xvHF90ggWEnHICKl30e4=";
     meta = {
       license = lib.licenses.mit;
       maintainers = with lib.maintainers; [
