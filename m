From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-hyprlang: 3.0.0 -> 3.1.0
Date: Wed, 17 Dec 2025 19:05:46 +0000
Message-ID: <471762.patch.946103709bc2@nixpkgs.nixlore.dev>
In-Reply-To: <471762@nixpkgs.nixlore.dev>
References: <471762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471762/commits/946103709bc2cd83ad403cc9fe484247cc25f891
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/parsing/tree-sitter/grammars/grammar-sources.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
index 2fa19af65f72..ca91f555bfe0 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
@@ -289,9 +289,9 @@
   };
 
   hyprlang = {
-    version = "3.0.0";
+    version = "3.1.0";
     url = "github:tree-sitter-grammars/tree-sitter-hyprlang";
-    hash = "sha256-1HGA4VUWM/iR1XBNmrsdj1PRGo7qPYMw5vmcVQO1BH0=";
+    hash = "sha256-pNAN5TF01Bnqfcsoa0IllchCCBph9/SowzIoMyQcN5w=";
   };
 
   janet-simple = {
