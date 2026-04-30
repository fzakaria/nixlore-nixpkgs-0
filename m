From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-t32: 7.2.6 -> 9.0.0
Date: Thu, 30 Apr 2026 19:04:12 +0000
Message-ID: <515131.patch.9ea19bead526@nixpkgs.nixlore.dev>
In-Reply-To: <515131@nixpkgs.nixlore.dev>
References: <515131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515131/commits/9ea19bead5260abb5dceab67c6b737c631fae79d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 87688c78770a..ac828b09fd5e 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -2583,9 +2583,9 @@
   };
 
   t32 = {
-    version = "7.2.6";
+    version = "9.0.0";
     url = "github:xasc/tree-sitter-t32";
-    hash = "sha256-r89C29D8N8E+MJi+RUxTE0+Y/e4ykLzIDaw/AQHegLc=";
+    hash = "sha256-IL+wPbopaiX+pG/9yvkXx0VVPVCSgG05uObw/wsQGAw=";
     meta = {
       maintainers = with lib.maintainers; [
         aciceri
