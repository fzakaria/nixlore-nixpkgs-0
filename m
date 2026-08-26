From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-tql: 1.1.0 -> 1.2.0
Date: Wed, 26 Aug 2026 06:41:09 +0000
Message-ID: <556639.patch.3b91729befbf@nixpkgs.nixlore.dev>
In-Reply-To: <556639@nixpkgs.nixlore.dev>
References: <556639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556639/commits/3b91729befbf65caf5e181240d4cc11cd8053017
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index f3e28bf47d1a..70170ea4fb71 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -3200,9 +3200,9 @@
   };
 
   tql = {
-    version = "1.1.0";
+    version = "1.2.0";
     url = "github:tenzir/tree-sitter-tql";
-    hash = "sha256-2XbSwUKSNcODT2GIQ/k4w+4DSbV8dH689DrYBnWhPfU=";
+    hash = "sha256-lfrEKZSHFA4JYjDQ98bVTORPlgSV2veGcGwYbspaYaA=";
     meta.license = lib.licenses.mit;
   };
 
