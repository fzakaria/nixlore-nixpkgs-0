From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-rescript: 6.0.0-unstable-2026-09-25 -> 6.0.0-unstable-2026-11-04
Date: Fri, 13 Nov 2026 23:33:05 +0000
Message-ID: <587891.patch.ad58a19f979e@nixpkgs.nixlore.dev>
In-Reply-To: <587891@nixpkgs.nixlore.dev>
References: <587891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587891/commits/ad58a19f979ebff5ce2aab9de8891f2f29cbab7c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 52587707ae4d..009a89d60c08 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -2613,10 +2613,10 @@
   };
 
   rescript = {
-    version = "6.0.0-unstable-2026-09-25";
+    version = "6.0.0-unstable-2026-11-04";
     url = "github:rescript-lang/tree-sitter-rescript";
-    rev = "90643a6302057b969c51e1bf235b8ecf1da49232";
-    hash = "sha256-k510+GOLhputcgoo3l8JyoaI9IAtDw+aEKoPjMjRyWI=";
+    rev = "cc6a15ee6297d493089134cb661a54fc7a13e376";
+    hash = "sha256-4ncL7Wogzd542A0o6ll67R334pCn1rhAjM7fjKR9BGc=";
     meta = {
       license = lib.licenses.mit;
       maintainers = with lib.maintainers; [
