From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-tql: 1.2.1 -> 1.5.2
Date: Wed, 25 Nov 2026 03:06:31 +0000
Message-ID: <592801.patch.fe05c1852d16@nixpkgs.nixlore.dev>
In-Reply-To: <592801@nixpkgs.nixlore.dev>
References: <592801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592801/commits/fe05c1852d16d06b748e5d92290ca74fa820b660
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 190bc35aa113..432efe297126 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -3238,9 +3238,9 @@
   };
 
   tql = {
-    version = "1.2.1";
+    version = "1.5.2";
     url = "github:tenzir/tree-sitter-tql";
-    hash = "sha256-88P6PVKh011Nf1ht9L29cSPRCanlXwHP9r4JE+///Ck=";
+    hash = "sha256-IFvW+tSkHiE3jppB3n66FmwY4LhbHbpCigdWO1brcKI=";
     meta.license = lib.licenses.mit;
   };
 
