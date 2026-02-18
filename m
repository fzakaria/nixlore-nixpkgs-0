From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-vhdl: 0-unstable-2025-12-18 -> 1.3.1-unstable-2026-01-12
Date: Wed, 18 Feb 2026 04:26:17 +0000
Message-ID: <491617.patch.c7cc2692496d@nixpkgs.nixlore.dev>
In-Reply-To: <491617@nixpkgs.nixlore.dev>
References: <491617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491617/commits/c7cc2692496def0e884c2e0c09ddf05f4a041af9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/parsing/tree-sitter/grammars/grammar-sources.nix  | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
index d17653b7d2b8..171cccbc6cf3 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
@@ -2687,9 +2687,9 @@
   };
 
   vhdl = {
-    version = "0-unstable-2025-12-18";
-    url = "github:jpt13653903/tree-sitter-vhdl/7ae08deb5d1641aa57111342218ca1e1b3a5d539";
-    hash = "sha256-IJ6Gqq+3YJlL4n4cjtCLUCZKpLVJQa81nQrLsJBCccs=";
+    version = "1.3.1-unstable-2026-01-12";
+    url = "github:jpt13653903/tree-sitter-vhdl/674ed9fe6c13c79c0e7407daaf4518d053e6f0f4";
+    hash = "sha256-7j5eU9nIRTMs1U7mbXgtUqag9UV0JLUsTxHbW/hhn74=";
     meta = {
       license = lib.licenses.mit;
       maintainers = with lib.maintainers; [
