From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-scala: 0.24.0 -> 0.25.0
Date: Thu, 12 Mar 2026 11:37:28 +0000
Message-ID: <499229.patch.6923f19a69f4@nixpkgs.nixlore.dev>
In-Reply-To: <499229@nixpkgs.nixlore.dev>
References: <499229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499229/commits/6923f19a69f47a475608d558c146d69a6a66464a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/parsing/tree-sitter/grammars/grammar-sources.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
index d3dc2d7673a5..5355e03da91d 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
@@ -2257,9 +2257,9 @@
   };
 
   scala = {
-    version = "0.24.0";
+    version = "0.25.0";
     url = "github:tree-sitter/tree-sitter-scala";
-    hash = "sha256-ZE+zjpb52hvehJjNchJYK81XZbGAudeTRxlczuoix5g=";
+    hash = "sha256-xDp1+i0QLnY18EtiwurW1B4bbeS1qZKNJRxS6Qeb3pw=";
     meta = {
       license = lib.licenses.mit;
     };
