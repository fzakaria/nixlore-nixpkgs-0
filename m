From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-php-only: 0.25.1-unstable-2026-10-06 -> 0.25.2-unstable-2026-11-19
Date: Mon, 23 Nov 2026 22:37:43 +0000
Message-ID: <592307.patch.8ab506787c33@nixpkgs.nixlore.dev>
In-Reply-To: <592307@nixpkgs.nixlore.dev>
References: <592307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592307/commits/8ab506787c33e9a47eba6475f64633e6028f2ab7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 526026eaf0c9..d0e4aa300dab 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -2283,10 +2283,10 @@
   };
 
   php-only = {
-    version = "0.25.1-unstable-2026-10-06";
+    version = "0.25.2-unstable-2026-11-19";
     url = "github:tree-sitter/tree-sitter-php";
-    rev = "58d5643086ae60e93a3746cca648363ee97c8761";
-    hash = "sha256-L8c2OkkwryR5wpqYS++Zn8ZJ85wr//dvH2oe1PJcE8o=";
+    rev = "c1e13490bd656b8869cd47e6f74997ed46750a08";
+    hash = "sha256-gHEWu+kN6gGJSl15R04NBo4XFaBplIPytmL06YyPRh0=";
     meta = {
       license = lib.licenses.mit;
       maintainers = with lib.maintainers; [
