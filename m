From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-pkl: 0.21.0-unstable-2026-10-01 -> 0.22.0-unstable-2026-11-05
Date: Wed, 11 Nov 2026 15:09:07 +0000
Message-ID: <586762.patch.4dea8c736775@nixpkgs.nixlore.dev>
In-Reply-To: <586762@nixpkgs.nixlore.dev>
References: <586762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586762/commits/4dea8c736775c7c148bcdb8c0f2619f8a8196ffb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 599fde11b531..cc274b34f58c 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -2313,10 +2313,10 @@
   };
 
   pkl = {
-    version = "0.21.0-unstable-2026-10-01";
+    version = "0.22.0-unstable-2026-11-05";
     url = "github:apple/tree-sitter-pkl";
-    rev = "c837eff683d62f3cb5e6309b44c257640f202d4b";
-    hash = "sha256-wV0UzT1GB/sWlDTGK7Sij/eIBYIu4vM7O5zKf/Qde8g=";
+    rev = "438dc0ddd3785ffa4d173a91fa956e193957d022";
+    hash = "sha256-2quZj51vgNbqxWxEdwkqasPXUvz1+AXJOQI+byUU9q0=";
     meta = {
       license = lib.licenses.asl20;
       maintainers = with lib.maintainers; [
