From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/22] tree-sitter-grammars.tree-sitter-proto: 0-unstable-2021-06-12 -> 0-unstable-2026-03-15
Date: Wed, 24 Jun 2026 18:23:30 +0000
Message-ID: <535038.patch.9565a65e3ab7@nixpkgs.nixlore.dev>
In-Reply-To: <535038@nixpkgs.nixlore.dev>
References: <535038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535038/commits/9565a65e3ab7919a3ba49c22edc4c89febdb71c9
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Migrated to active coder3101 fork.
---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 3d647fe81242..016e8d3a5b7f 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -2132,10 +2132,10 @@
   };
 
   proto = {
-    version = "0-unstable-2021-06-12";
-    url = "github:mitchellh/tree-sitter-proto";
-    rev = "42d82fa18f8afe59b5fc0b16c207ee4f84cb185f";
-    hash = "sha256-cX+0YARIa9i8UymPPviyoj+Wh37AFYl9fsoNZMQXPgA=";
+    version = "0-unstable-2026-03-15";
+    url = "github:coder3101/tree-sitter-proto";
+    rev = "d65a18ce7c2242801f702770114ad08056c7f8c9";
+    hash = "sha256-bgrL4IK9sUB5tGoIBdNLGudbFf2OhQYdw0Ub1gM0NL0=";
     meta = {
       license = lib.licenses.mit;
     };
