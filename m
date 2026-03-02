From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-elixir: 0.3.4 -> 0.3.5
Date: Mon, 02 Mar 2026 15:56:52 +0000
Message-ID: <495874.patch.8cd473775fae@nixpkgs.nixlore.dev>
In-Reply-To: <495874@nixpkgs.nixlore.dev>
References: <495874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495874/commits/8cd473775fae255de46c8d599e4b1efa95a304cd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/parsing/tree-sitter/grammars/grammar-sources.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
index 87b94bfa0e78..9dc0b16338da 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
@@ -575,9 +575,9 @@
   };
 
   elixir = {
-    version = "0.3.4";
+    version = "0.3.5";
     url = "github:elixir-lang/tree-sitter-elixir";
-    hash = "sha256-9M/DpqpGivDtgGt3ojU/kHR51sla59+KtZ/95hT6IIo=";
+    hash = "sha256-C5/+t49pcFh45GqLZRjRs/sH8Ej+dklR/brad+snsyQ=";
     meta = {
       license = lib.licenses.asl20;
     };
