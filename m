From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/22] tree-sitter-grammars.tree-sitter-templ: 1.0.0-unstable-2025-12-03 -> 1.0.0-unstable-2025-12-31
Date: Wed, 24 Jun 2026 18:23:32 +0000
Message-ID: <535038.patch.2c15b1a0f606@nixpkgs.nixlore.dev>
In-Reply-To: <535038@nixpkgs.nixlore.dev>
References: <535038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535038/commits/2c15b1a0f606dd73f718061c3284a05818ceb6c1
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #475672
---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index d756ec1000a2..b668e303bf83 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -2705,10 +2705,10 @@
   };
 
   templ = {
-    version = "1.0.0-unstable-2025-12-03";
+    version = "1.0.0-unstable-2025-12-31";
     url = "github:vrischmann/tree-sitter-templ";
-    rev = "3057cd485f7f23a8ad24107c6adc604f8c5ce3db";
-    hash = "sha256-iv5Egh0CcBEsD86IGESI5Bn0NcGji3wruD8UR1JNlk0=";
+    rev = "1c6db04effbcd7773c826bded9783cbc3061bd55";
+    hash = "sha256-n+TJLNB6AoFOjkqpb8vkxXsXno/vE8M8yRzVflRUVd0=";
     meta = {
       license = lib.licenses.mit;
     };
