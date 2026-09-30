From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-dbml: 0.1.0 -> 1.0.0
Date: Wed, 30 Sep 2026 18:36:29 +0000
Message-ID: <568753.patch.7d1b761f07c5@nixpkgs.nixlore.dev>
In-Reply-To: <568753@nixpkgs.nixlore.dev>
References: <568753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568753/commits/7d1b761f07c5b8d40657fbb6bf55a2f801a48b16
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index a4636c939505..d01a509df5e1 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -469,9 +469,9 @@
   };
 
   dbml = {
-    version = "0.1.0";
+    version = "1.0.0";
     url = "github:dynamotn/tree-sitter-dbml";
-    hash = "sha256-IxxUW6YYxP1hkwA9NEojEEE3c8pwvAI6juX8aF7NfMw=";
+    hash = "sha256-18pAc8tOdUDBvZiFwikwrG0mMXnHCludZM56IJXZTDw=";
     meta = {
       license = lib.licenses.mit;
       maintainers = with lib.maintainers; [
