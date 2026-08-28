From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-sshclientconfig: 2026.8.13 -> 2026.8.27
Date: Fri, 28 Aug 2026 04:47:53 +0000
Message-ID: <557248.patch.54e63fc10560@nixpkgs.nixlore.dev>
In-Reply-To: <557248@nixpkgs.nixlore.dev>
References: <557248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557248/commits/54e63fc10560d8703530fbf81c27e08c095a0924
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 9872efd70681..885af301ebfa 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -2898,9 +2898,9 @@
   };
 
   sshclientconfig = rec {
-    version = "2026.8.13";
+    version = "2026.8.27";
     url = "github:metio/tree-sitter-ssh-client-config?ref=${version}";
-    hash = "sha256-a4tkU01oJ7x9rfVJRB3F9y8O3gmCVy0gLV6RieTrLLc=";
+    hash = "sha256-yTdEinKdEmWPiw6+fBq15tXe8GsoC7PFk2pVaDSFCYA=";
     meta = {
       license = lib.licenses.cc0;
       maintainers = with lib.maintainers; [
