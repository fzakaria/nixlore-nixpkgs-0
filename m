From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-systemverilog: 0.3.1 -> 0.4.0
Date: Wed, 26 Aug 2026 06:41:09 +0000
Message-ID: <556641.patch.c043b3ba3823@nixpkgs.nixlore.dev>
In-Reply-To: <556641@nixpkgs.nixlore.dev>
References: <556641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556641/commits/c043b3ba3823f6925e7e7d21b058768d6fd3ebd1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index f3e28bf47d1a..55ebf0d1e18a 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -3006,9 +3006,9 @@
   };
 
   systemverilog = {
-    version = "0.3.1";
+    version = "0.4.0";
     url = "github:gmlarumbe/tree-sitter-systemverilog";
-    hash = "sha256-wzsjHDn6ZdGfOlufARurxCTwT8HqMvyfsnIIpXzRUYs=";
+    hash = "sha256-ig4mpzN/bvnD5e5MN11a7YkONDeJ3R8kz/AbS0GDreI=";
     meta.license = lib.licenses.mit;
   };
 
