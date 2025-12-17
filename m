From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-comment: 0.1.0 -> 0.3.0
Date: Wed, 17 Dec 2025 19:03:47 +0000
Message-ID: <471758.patch.b15b6a7ccbe6@nixpkgs.nixlore.dev>
In-Reply-To: <471758@nixpkgs.nixlore.dev>
References: <471758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471758/commits/b15b6a7ccbe651d8e1325fa84d7b90b47cb28f2f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/parsing/tree-sitter/grammars/grammar-sources.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
index 2fa19af65f72..44a4804d3190 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
@@ -54,9 +54,9 @@
   };
 
   comment = {
-    version = "0.1.0";
+    version = "0.3.0";
     url = "github:stsewd/tree-sitter-comment";
-    hash = "sha256-XfHUHWenRjjQer9N4jhkFjNDlvz8ZI8Qep5eiWIyr7Q=";
+    hash = "sha256-O9BBcsMfIfDDzvm2eWuOhgLclUNdgZ/GsQd0kuFFFPQ=";
   };
 
   commonlisp = {
