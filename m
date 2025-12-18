From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-turtle: 0-unstable-2024-07-02 -> 0.1.0-unstable-2024-07-02
Date: Thu, 18 Dec 2025 14:09:45 +0000
Message-ID: <472035.patch.1c8c52e47bb7@nixpkgs.nixlore.dev>
In-Reply-To: <472035@nixpkgs.nixlore.dev>
References: <472035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472035/commits/1c8c52e47bb79bcfd1f8dd4c21c1bd86d283e625
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/parsing/tree-sitter/grammars/grammar-sources.nix      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
index 706ab7544351..eb0dfd430f97 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
@@ -1092,7 +1092,7 @@
   };
 
   turtle = {
-    version = "0-unstable-2024-07-02";
+    version = "0.1.0-unstable-2024-07-02";
     url = "github:GordianDziwis/tree-sitter-turtle/7f789ea7ef765080f71a298fc96b7c957fa24422";
     hash = "sha256-z6f73euFAG9du5owz7V9WLbWK81Jg0DwxN1metKPbTA=";
     meta = {
