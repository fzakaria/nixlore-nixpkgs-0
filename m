From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-beancount: 2.4.1 -> 2.4.2
Date: Wed, 31 Dec 2025 16:49:20 +0000
Message-ID: <475667.patch.f97642482fd4@nixpkgs.nixlore.dev>
In-Reply-To: <475667@nixpkgs.nixlore.dev>
References: <475667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475667/commits/f97642482fd47c120d1df8360f8107d9578d6d2d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/parsing/tree-sitter/grammars/grammar-sources.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
index ac45ac728c40..04e179d1fafc 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
@@ -8,9 +8,9 @@
   };
 
   beancount = {
-    version = "2.4.1";
+    version = "2.4.2";
     url = "github:polarmutex/tree-sitter-beancount";
-    hash = "sha256-i/Dgen2qF1Qmpi0nm2hDGNUe0tSw03llY4tPTiygWGQ=";
+    hash = "sha256-YMIFnx4N9EtdzCxrzQv3xQbLHfDMnbXN+OP5KkMT7+s=";
   };
 
   bibtex = {
