From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-plank: 0.1.0 -> 0.1.1
Date: Wed, 13 May 2026 03:11:12 +0000
Message-ID: <519629.patch.9d825ea55aea@nixpkgs.nixlore.dev>
In-Reply-To: <519629@nixpkgs.nixlore.dev>
References: <519629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519629/commits/9d825ea55aea23d0fbd8c4f21f25d3ea0f36a852
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 42f674918f5c..89c2c8736af6 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -2001,9 +2001,9 @@
   };
 
   plank = {
-    version = "0.1.0";
+    version = "0.1.1";
     url = "github:plankevm/plank-monorepo";
-    hash = "sha256-B2UmV5i2ELlmzyrR8iFIOQcSpHeRQl4I6lxakMskolg=";
+    hash = "sha256-4r/hYPlVIKzq1/50mivs6CJjObAS5Iq1inwRe1bFlzE=";
     location = "plank-tree-sitter";
     meta = {
       license = lib.licenses.mit;
