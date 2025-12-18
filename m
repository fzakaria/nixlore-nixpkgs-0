From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-fortran: 0.4.0 -> 0.5.1
Date: Thu, 18 Dec 2025 15:26:21 +0000
Message-ID: <472081.patch.8d3d3ea2b8e1@nixpkgs.nixlore.dev>
In-Reply-To: <472081@nixpkgs.nixlore.dev>
References: <472081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472081/commits/8d3d3ea2b8e15f5fb90cf2d776b79ce9b416cd04
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/parsing/tree-sitter/grammars/grammar-sources.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
index 5adf5f2b26a4..953d94c780bf 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
@@ -180,9 +180,9 @@
   };
 
   fortran = {
-    version = "0.4.0";
+    version = "0.5.1";
     url = "github:stadelmanma/tree-sitter-fortran";
-    hash = "sha256-STRbEv7kBtkrokXgaN9g1JNwWmSV+7gkyklhYKJszNY=";
+    hash = "sha256-6l+cfLVbs8geKIYhnfuZDac8uzmNHOZf2rFANdl4tDs=";
   };
 
   gdscript = {
