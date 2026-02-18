From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-capnp: 0-unstable-2024-04-20 -> 1.5.0-unstable-2024-04-20
Date: Wed, 18 Feb 2026 02:52:15 +0000
Message-ID: <491584.patch.2c092f86d6cd@nixpkgs.nixlore.dev>
In-Reply-To: <491584@nixpkgs.nixlore.dev>
References: <491584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491584/commits/2c092f86d6cdbeb780fe05b4e4cbfac8834bb540
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/parsing/tree-sitter/grammars/grammar-sources.nix      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
index d17653b7d2b8..dc813ea0cfe9 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
@@ -212,7 +212,7 @@
   };
 
   capnp = {
-    version = "0-unstable-2024-04-20";
+    version = "1.5.0-unstable-2024-04-20";
     url = "github:amaanq/tree-sitter-capnp/7b0883c03e5edd34ef7bcf703194204299d7099f";
     hash = "sha256-WKrZuOMxmdGlvUI9y8JgwCNMdJ8MULucMhkmW8JCiXM=";
     meta = {
