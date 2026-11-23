From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-vhdl: 2.0.3-unstable-2026-10-24 -> 2.1.0-unstable-2026-11-15
Date: Mon, 23 Nov 2026 22:39:39 +0000
Message-ID: <592308.patch.3373d8604bde@nixpkgs.nixlore.dev>
In-Reply-To: <592308@nixpkgs.nixlore.dev>
References: <592308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592308/commits/3373d8604bde9569a17043d5f503b39921b1e083
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 526026eaf0c9..f3fc7c855ae6 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -3423,10 +3423,10 @@
   };
 
   vhdl = {
-    version = "2.0.3-unstable-2026-10-24";
+    version = "2.1.0-unstable-2026-11-15";
     url = "github:jpt13653903/tree-sitter-vhdl";
-    rev = "0d5d60b269c7f9861c2bada7cef58fe62e6e7879";
-    hash = "sha256-wBmJlUFjK1E2nDdz3S+lm3QzVIStRfV2/LIXPiqsGFY=";
+    rev = "9227191efb27264fd10544936126a26cb21522da";
+    hash = "sha256-MJUUqmLKzJxqeS2zIEUWli+ZJfmrkqEeTgIKSSQMiMk=";
     meta = {
       license = lib.licenses.mit;
       maintainers = with lib.maintainers; [
