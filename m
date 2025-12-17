From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-bash: 0.23.3 -> 0.25.1
Date: Wed, 17 Dec 2025 19:07:34 +0000
Message-ID: <471763.patch.a911d41274a1@nixpkgs.nixlore.dev>
In-Reply-To: <471763@nixpkgs.nixlore.dev>
References: <471763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471763/commits/a911d41274a1321043b1714cb6f9519e7dfdbed5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/parsing/tree-sitter/grammars/grammar-sources.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
index 2fa19af65f72..89d1305dd0df 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
@@ -1,8 +1,8 @@
 {
   bash = {
-    version = "0.23.3";
+    version = "0.25.1";
     url = "github:tree-sitter/tree-sitter-bash";
-    hash = "sha256-7N1PLVMJxwN5FzHW9NbXZTzGhvziwLCC8tDO3qdjtOo=";
+    hash = "sha256-ONQ1Ljk3aRWjElSWD2crCFZraZoRj3b3/VELz1789GE=";
   };
 
   beancount = {
