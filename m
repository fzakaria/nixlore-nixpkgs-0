From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-rust: 0.24.0 -> 0.24.2
Date: Thu, 19 Mar 2026 19:09:36 +0000
Message-ID: <501390.patch.1dea2bb8fd89@nixpkgs.nixlore.dev>
In-Reply-To: <501390@nixpkgs.nixlore.dev>
References: <501390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501390/commits/1dea2bb8fd89cbf40b1cfb9356345b6a504c400a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/parsing/tree-sitter/grammars/grammar-sources.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
index 882525f8aa03..27a8ce70ee32 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
@@ -2257,9 +2257,9 @@
   };
 
   rust = {
-    version = "0.24.0";
+    version = "0.24.2";
     url = "github:tree-sitter/tree-sitter-rust";
-    hash = "sha256-y3sJURlSTM7LRRN5WGIAeslsdRZU522Tfcu6dnXH/XQ=";
+    hash = "sha256-Ls6tB6IxXDQDWwx0BJ7RgbheelC4MH8z97E7wwhkDcY=";
     meta = {
       license = lib.licenses.mit;
     };
