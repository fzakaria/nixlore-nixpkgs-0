From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-proto: 0-unstable-2026-03-15 -> 0.6.1-unstable-2026-11-17
Date: Fri, 04 Sep 2026 19:55:09 +0000
Message-ID: <559988.patch.9b784336d927@nixpkgs.nixlore.dev>
In-Reply-To: <559988@nixpkgs.nixlore.dev>
References: <559988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559988/commits/9b784336d92714f67d8807235933ca5bfd478e02
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 526026eaf0c9..e7eea96410e3 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -2425,10 +2425,10 @@
   };
 
   proto = {
-    version = "0-unstable-2026-03-15";
+    version = "0.6.1-unstable-2026-11-17";
     url = "github:coder3101/tree-sitter-proto";
-    rev = "d65a18ce7c2242801f702770114ad08056c7f8c9";
-    hash = "sha256-bgrL4IK9sUB5tGoIBdNLGudbFf2OhQYdw0Ub1gM0NL0=";
+    rev = "68a898a1715f1b0fce0d21ae6d1f4e24c60fcb2c";
+    hash = "sha256-U0FGnWXEZ2scsPrnsUeZe5HhgkwHB92dv/7c9w9RRbM=";
     meta = {
       license = lib.licenses.mit;
     };
