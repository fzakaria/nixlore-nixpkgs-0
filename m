From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/22] tree-sitter-grammars.tree-sitter-janet-simple: 0.0.7-unstable-2025-05-19 -> 0.0.7-unstable-2026-02-10
Date: Wed, 24 Jun 2026 18:23:22 +0000
Message-ID: <535038.patch.e178cccfd96f@nixpkgs.nixlore.dev>
In-Reply-To: <535038@nixpkgs.nixlore.dev>
References: <535038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535038/commits/e178cccfd96f2b79df6a5782ed2bb3284575e26f
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index b4a8975525c1..c1654856f0b4 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -1262,10 +1262,10 @@
   };
 
   janet-simple = {
-    version = "0.0.7-unstable-2025-05-19";
+    version = "0.0.7-unstable-2026-02-10";
     url = "github:sogaiu/tree-sitter-janet-simple";
-    rev = "7e28cbf1ca061887ea43591a2898001f4245fddf";
-    hash = "sha256-qWsUPZfQkuEUiuCSsqs92MIMEvdD+q2bwKir3oE5thc=";
+    rev = "d183186995204314700be3e9e0a48053ea16b350";
+    hash = "sha256-zETOH+HpHyiCdOiggRy7VVjOv/WVRDb4qQ+kN9r2Frc=";
     meta = {
       license = lib.licenses.cc0;
     };
