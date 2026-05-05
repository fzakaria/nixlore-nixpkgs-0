From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-rescript: 6.0.0-unstable-2026-04-26 -> 0-unstable-2026-05-02
Date: Tue, 05 May 2026 07:20:31 +0000
Message-ID: <516764.patch.7ae45d077c45@nixpkgs.nixlore.dev>
In-Reply-To: <516764@nixpkgs.nixlore.dev>
References: <516764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516764/commits/7ae45d077c4531793b8bf76b509b4c077bf5a894
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 8e671861f574..42f674918f5c 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -2256,10 +2256,10 @@
   };
 
   rescript = {
-    version = "6.0.0-unstable-2026-04-26";
+    version = "0-unstable-2026-05-02";
     url = "github:rescript-lang/tree-sitter-rescript";
-    rev = "5b90cd4e4138b1231a67977303bda47eb608480a";
-    hash = "sha256-f5/z566/Ez8+jzQSXoWkEK3LJGYjWupQw+BFPDyOxsE=";
+    rev = "5c71bebe716dc89ca84b816f9646456dd85666cc";
+    hash = "sha256-45wPsR0ipBrd6R6SbL65EpIadAG0alQHzIXZhKJ9BkA=";
     meta = {
       license = lib.licenses.mit;
       maintainers = with lib.maintainers; [
