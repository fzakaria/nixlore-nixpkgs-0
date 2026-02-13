From: "Matthew Toohey" <contact@mtoohey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-koka: 0-unstable-2025-07-26 -> 0-unstable-2026-02-13
Date: Fri, 13 Feb 2026 17:57:56 +0000
Message-ID: <490178.patch.1c7d3c16b4d8@nixpkgs.nixlore.dev>
In-Reply-To: <490178@nixpkgs.nixlore.dev>
References: <490178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490178/commits/1c7d3c16b4d8a888880595a6f6a184793b6fa9c8
X-GitHub-Login: mtoohey31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/parsing/tree-sitter/grammars/grammar-sources.nix  | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
index 876fd5d7fb3e..14ebf8e4af44 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
@@ -534,9 +534,9 @@
   };
 
   koka = {
-    version = "0-unstable-2025-07-26";
-    url = "github:mtoohey31/tree-sitter-koka/6dce132911ac375ac1a3591c868c47a2a84b30aa";
-    hash = "sha256-QXKfXg1qs3HNvjk1J8Kzm6uwR0frXXEONlJQPCqioNA=";
+    version = "0-unstable-2026-02-13";
+    url = "github:koka-community/tree-sitter-koka/33df0ee12208058a02acfa1843f087a63cec4441";
+    hash = "sha256-XnmusI32yWA4ki7xOnJOmxvG0kMVLETCyWMyVzsx7nE=";
     meta = {
       license = lib.licenses.mit;
     };
