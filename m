From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-vhdl: 1.3.1-unstable-2025-12-18 -> 1.3.1-unstable-2026-02-21
Date: Wed, 25 Feb 2026 10:02:57 +0000
Message-ID: <493972.patch.363aff04aa8e@nixpkgs.nixlore.dev>
In-Reply-To: <493972@nixpkgs.nixlore.dev>
References: <493972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493972/commits/363aff04aa8eabe9168f600c813908b504c5f73c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/parsing/tree-sitter/grammars/grammar-sources.nix  | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
index ddd1e0082771..2f7f24221db5 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
@@ -2831,10 +2831,10 @@
   };
 
   vhdl = {
-    version = "1.3.1-unstable-2025-12-18";
+    version = "1.3.1-unstable-2026-02-21";
     url = "github:jpt13653903/tree-sitter-vhdl";
-    rev = "7ae08deb5d1641aa57111342218ca1e1b3a5d539";
-    hash = "sha256-IJ6Gqq+3YJlL4n4cjtCLUCZKpLVJQa81nQrLsJBCccs=";
+    rev = "7e0d014691c1b8c25e8fe8f30cc3ac4649df3f57";
+    hash = "sha256-r3fMnexbbIniZA75ZIJ+ay39/JCCb3b3J5F6bYMK4YY=";
     meta = {
       license = lib.licenses.mit;
       maintainers = with lib.maintainers; [
