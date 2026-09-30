From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-haskell: 0.23.1 -> 0.24.1
Date: Wed, 30 Sep 2026 18:35:35 +0000
Message-ID: <568752.patch.601dfd666a50@nixpkgs.nixlore.dev>
In-Reply-To: <568752@nixpkgs.nixlore.dev>
References: <568752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568752/commits/601dfd666a509e7b0dbd56de9b41b861518f546d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index a4636c939505..2b626ef3801e 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -1205,9 +1205,9 @@
   };
 
   haskell = {
-    version = "0.23.1";
+    version = "0.24.1";
     url = "github:tree-sitter/tree-sitter-haskell";
-    hash = "sha256-bggXKbV4vTWapQAbERPUszxpQtpC1RTujNhwgbjY7T4=";
+    hash = "sha256-R4KAAaBoDUGuQtR2U+0xdB9iLclWBrm+/blqsCX5ZjQ=";
     meta = {
       license = lib.licenses.mit;
     };
