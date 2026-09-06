From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-t32: 9.0.1 -> 9.0.2
Date: Sun, 06 Sep 2026 18:53:32 +0000
Message-ID: <560641.patch.a3af078d5e9e@nixpkgs.nixlore.dev>
In-Reply-To: <560641@nixpkgs.nixlore.dev>
References: <560641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560641/commits/a3af078d5e9ef3a2f4fa042cd63a790d5d96035c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 238644870d58..6c0d13d5c3a0 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -3025,9 +3025,9 @@
   };
 
   t32 = {
-    version = "9.0.1";
+    version = "9.0.2";
     url = "github:xasc/tree-sitter-t32";
-    hash = "sha256-7qWKy5ZcAB2VptlVHIGf3qTPmDI7mRdvB8weRvH9mi0=";
+    hash = "sha256-hs0JHC4SOC4LvBQTMv/kKDQnW590p6waPHuO58CUaUw=";
     meta = {
       maintainers = with lib.maintainers; [
         aciceri
