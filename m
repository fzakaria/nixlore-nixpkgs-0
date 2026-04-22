From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-opam: 0-unstable-2026-04-05 -> 0.1.1-unstable-2026-11-11
Date: Wed, 22 Apr 2026 08:49:57 +0000
Message-ID: <512301.patch.9d470094bd0a@nixpkgs.nixlore.dev>
In-Reply-To: <512301@nixpkgs.nixlore.dev>
References: <512301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512301/commits/9d470094bd0ae1379def1203d673f522523d0479
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 526026eaf0c9..1e49f91c96de 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -2126,10 +2126,10 @@
   };
 
   opam = {
-    version = "0-unstable-2026-04-05";
+    version = "0.1.1-unstable-2026-11-11";
     url = "github:tmcgilchrist/tree-sitter-opam";
-    rev = "8869773f9cef795cc02da3b98cfafcaf9febc6b0";
-    hash = "sha256-q/BLM4d3H+dw93CbFLtynCJ1K4I4hJ9XBM4yaG2Z5Rk=";
+    rev = "274979e341a7d6495dfeb212b98b35486391fd5a";
+    hash = "sha256-buAs0tL6NS0C8BNjHTjWL124aZusgn1tTQ81RblVJrg=";
     meta = {
       license = lib.licenses.mit;
     };
