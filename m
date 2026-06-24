From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/22] tree-sitter-grammars.tree-sitter-fennel: 1.1.0-unstable-2025-09-07 -> 1.1.0-unstable-2026-01-21
Date: Wed, 24 Jun 2026 18:23:18 +0000
Message-ID: <535038.patch.8b6c2f197b59@nixpkgs.nixlore.dev>
In-Reply-To: <535038@nixpkgs.nixlore.dev>
References: <535038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535038/commits/8b6c2f197b5917432f040683d8b2358fab54eb1c
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Migrated to active alexmozaidze fork.
---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 9f41eb5d1931..c3105c46345e 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -665,10 +665,10 @@
   };
 
   fennel = {
-    version = "1.1.0-unstable-2025-09-07";
-    url = "github:travonted/tree-sitter-fennel";
-    rev = "36eb796a84b4f57bdf159d0a99267260d4960c89";
-    hash = "sha256-aFcTPgWkd/o1qu8d/hulmVDyFlTHJgb35iea4Jc1510=";
+    version = "1.1.0-unstable-2026-01-21";
+    url = "github:alexmozaidze/tree-sitter-fennel";
+    rev = "3f0f6b24d599e92460b969aabc4f4c5a914d15a0";
+    hash = "sha256-jk9Misdfdso/h/lK/o9FTorK6DbNJPrZs/aw+3r/H1M=";
     meta = {
       license = lib.licenses.mit;
     };
