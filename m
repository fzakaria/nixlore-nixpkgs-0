From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-t32: 9.0.2 -> 9.0.3
Date: Wed, 14 Oct 2026 03:58:24 +0000
Message-ID: <573876.patch.3a3c74e56a33@nixpkgs.nixlore.dev>
In-Reply-To: <573876@nixpkgs.nixlore.dev>
References: <573876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573876/commits/3a3c74e56a3366ce595c8e708b6562d23b6bca90
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 6cff2008cada..31d259d0dd6f 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -3038,9 +3038,9 @@
   };
 
   t32 = {
-    version = "9.0.2";
+    version = "9.0.3";
     url = "github:xasc/tree-sitter-t32";
-    hash = "sha256-hs0JHC4SOC4LvBQTMv/kKDQnW590p6waPHuO58CUaUw=";
+    hash = "sha256-tM0xN+boHCJzK16jRZKQYk/KkwEBut7KGZxj8KDHMMg=";
     meta = {
       maintainers = with lib.maintainers; [
         aciceri
