From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-llvm: 0-unstable-2024-10-07 -> 1.1.0-unstable-2025-08-22
Date: Thu, 18 Dec 2025 15:41:25 +0000
Message-ID: <472082.patch.75a396762ae1@nixpkgs.nixlore.dev>
In-Reply-To: <472082@nixpkgs.nixlore.dev>
References: <472082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472082/commits/75a396762ae105205b037d44923930acda90ced7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/parsing/tree-sitter/grammars/grammar-sources.nix  | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
index 5adf5f2b26a4..9355a5da406e 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
@@ -380,9 +380,9 @@
   };
 
   llvm = {
-    version = "0-unstable-2024-10-07";
-    url = "github:benwilliamgraham/tree-sitter-llvm/c14cb839003348692158b845db9edda201374548";
-    hash = "sha256-L3XwPhvwIR/mUbugMbaHS9dXyhO7bApv/gdlxQ+2Bbo=";
+    version = "1.1.0-unstable-2025-08-22";
+    url = "github:benwilliamgraham/tree-sitter-llvm/2914786ae6774d4c4e25a230f4afe16aa68fe1c1";
+    hash = "sha256-jBSotMFsBUcgQrWH5p8EiywG00+v9QqePcUTI6ZqAkw=";
   };
 
   lua = {
