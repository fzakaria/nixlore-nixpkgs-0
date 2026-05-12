From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-matlab: 1.3.0-unstable-2026-03-04 -> 1.3.1-unstable-2026-08-26
Date: Tue, 12 May 2026 04:21:59 +0000
Message-ID: <519245.patch.126573584664@nixpkgs.nixlore.dev>
In-Reply-To: <519245@nixpkgs.nixlore.dev>
References: <519245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519245/commits/126573584664205eaeb8a545c29c6ed4df32056e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 9872efd70681..eb6605a7db55 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -1865,10 +1865,10 @@
   };
 
   matlab = {
-    version = "1.3.0-unstable-2026-03-04";
+    version = "1.3.1-unstable-2026-08-26";
     url = "github:acristoffers/tree-sitter-matlab";
-    rev = "c2390a59016f74e7d5f75ef09510768b4f30217e";
-    hash = "sha256-WgyWvItbysSqeD/LdBr233NYlKF1HaxIDtHIr6BQOjw=";
+    rev = "f03d0347acd8bb05d4edd8c845ac1718729e1fad";
+    hash = "sha256-WfBh8/wWfpUFjH/VdGuVqWDGrvmvmFRW7lTbMCjWJ6U=";
     meta = {
       license = lib.licenses.mit;
       maintainers = with lib.maintainers; [
