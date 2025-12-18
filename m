From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-solidity: 1.2.3 -> 1.2.13
Date: Thu, 18 Dec 2025 15:43:28 +0000
Message-ID: <472084.patch.4fb2e8555368@nixpkgs.nixlore.dev>
In-Reply-To: <472084@nixpkgs.nixlore.dev>
References: <472084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472084/commits/4fb2e855536872bb46b5cd16d897c9204e6453e6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/parsing/tree-sitter/grammars/grammar-sources.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
index 5adf5f2b26a4..56023d8384f8 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
@@ -621,9 +621,9 @@
   };
 
   solidity = {
-    version = "1.2.3";
+    version = "1.2.13";
     url = "github:JoranHonig/tree-sitter-solidity";
-    hash = "sha256-BN3a/gEZxOgRWm/H3CEFk4eTKhoZrBAFlUnZiLs9RUE=";
+    hash = "sha256-b+DHy7BkkMg88kLhirtCzjF3dHlCFkXea65aGC18fW0=";
   };
 
   sparql = {
