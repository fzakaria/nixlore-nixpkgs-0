From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-ssh-client-config: 2026.8.20 -> 2026.11.26
Date: Sat, 05 Sep 2026 10:52:59 +0000
Message-ID: <560158.patch.c8460e308e30@nixpkgs.nixlore.dev>
In-Reply-To: <560158@nixpkgs.nixlore.dev>
References: <560158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560158/commits/c8460e308e302dac3fc1832719975e07c71102af
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 190bc35aa113..e2a95e8a3607 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -2947,9 +2947,9 @@
   };
 
   ssh-client-config = rec {
-    version = "2026.8.20";
+    version = "2026.11.26";
     url = "github:metio/tree-sitter-ssh-client-config?ref=${version}";
-    hash = "sha256-uwiDL2Rc2kW7TiRqtjmAocceLJOFT/9yDtR4c1IU7PI=";
+    hash = "sha256-+YrsA8yQ6WdiDdxSAVKN7jbiuVFo+YWZobr8aI4qyBY=";
     meta.license = lib.licenses.cc0;
   };
 
