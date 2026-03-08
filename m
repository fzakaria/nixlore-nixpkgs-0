From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-t32: 7.2.2 -> 7.2.5
Date: Sun, 08 Mar 2026 04:40:59 +0000
Message-ID: <497815.patch.c4ee1481db05@nixpkgs.nixlore.dev>
In-Reply-To: <497815@nixpkgs.nixlore.dev>
References: <497815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497815/commits/c4ee1481db053477c7dafbf52e8e5c8b4e736c7d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/parsing/tree-sitter/grammars/grammar-sources.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
index 87b94bfa0e78..d3dc2d7673a5 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
@@ -2496,9 +2496,9 @@
   };
 
   t32 = {
-    version = "7.2.2";
+    version = "7.2.5";
     url = "github:xasc/tree-sitter-t32";
-    hash = "sha256-BUao6oveuWWPn2jDUWAjzoi9YMsDEA5B+hKJHvCUtD0=";
+    hash = "sha256-ysdKgzF5VFV0BeeXlV8gZ5pW7WzYJtYnyBE+MaxG3Jo=";
     meta = {
       maintainers = with lib.maintainers; [
         aciceri
