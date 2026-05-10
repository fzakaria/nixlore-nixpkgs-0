From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-ocaml-interface: 0.24.2 -> 0.26.0
Date: Sun, 10 May 2026 03:04:59 +0000
Message-ID: <518562.patch.fee2beb23db1@nixpkgs.nixlore.dev>
In-Reply-To: <518562@nixpkgs.nixlore.dev>
References: <518562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518562/commits/fee2beb23db17361f0a2d52589c169796cad73d9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 238644870d58..827b944feaaa 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -2048,7 +2048,7 @@
   ocaml = {
     version = "0.25.0";
     url = "github:tree-sitter/tree-sitter-ocaml";
-    hash = "sha256-fRC7sd/INCESwYCiRsuOJkOnqWnNUpjwrNoEzlaOscA=";
+    hash = "sha256-l2MTyECFscDh79fcCrz7WrJFok9WrXI2LgL+1Sc/pwk=";
     meta = {
       license = lib.licenses.mit;
     };
@@ -2056,9 +2056,9 @@
 
   ocaml-interface = {
     language = "ocaml_interface";
-    version = "0.24.2";
+    version = "0.26.0";
     url = "github:tree-sitter/tree-sitter-ocaml";
-    hash = "sha256-fRC7sd/INCESwYCiRsuOJkOnqWnNUpjwrNoEzlaOscA=";
+    hash = "sha256-l2MTyECFscDh79fcCrz7WrJFok9WrXI2LgL+1Sc/pwk=";
     meta = {
       license = lib.licenses.mit;
     };
