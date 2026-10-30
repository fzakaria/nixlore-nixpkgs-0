From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-vhdl: 2.0.3-unstable-2026-09-14 -> 2.0.3-unstable-2026-10-24
Date: Fri, 30 Oct 2026 23:44:57 +0000
Message-ID: <581192.patch.f1d61e413502@nixpkgs.nixlore.dev>
In-Reply-To: <581192@nixpkgs.nixlore.dev>
References: <581192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581192/commits/f1d61e41350272f8a9ade38058e6bf448f0f5fd8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 13eed4ef6a4e..d187de7188bd 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -3409,10 +3409,10 @@
   };
 
   vhdl = {
-    version = "2.0.3-unstable-2026-09-14";
+    version = "2.0.3-unstable-2026-10-24";
     url = "github:jpt13653903/tree-sitter-vhdl";
-    rev = "9be8e45c3ae7e7a4373a943a5c81ff92ce3656f8";
-    hash = "sha256-TU1dnMty8+OD24993bb7PB2M0RuzvKElWk4IkTCwGeg=";
+    rev = "0d5d60b269c7f9861c2bada7cef58fe62e6e7879";
+    hash = "sha256-wBmJlUFjK1E2nDdz3S+lm3QzVIStRfV2/LIXPiqsGFY=";
     meta = {
       license = lib.licenses.mit;
       maintainers = with lib.maintainers; [
