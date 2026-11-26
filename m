From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-rescript: 6.0.0-unstable-2026-11-04 -> 6.0.0-unstable-2026-11-15
Date: Thu, 26 Nov 2026 00:41:47 +0000
Message-ID: <593366.patch.59d8110495f0@nixpkgs.nixlore.dev>
In-Reply-To: <593366@nixpkgs.nixlore.dev>
References: <593366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593366/commits/59d8110495f0ae6eca0853bd7e38090e03f154e4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 526026eaf0c9..b99d932a6043 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -2613,10 +2613,10 @@
   };
 
   rescript = {
-    version = "6.0.0-unstable-2026-11-04";
+    version = "6.0.0-unstable-2026-11-15";
     url = "github:rescript-lang/tree-sitter-rescript";
-    rev = "cc6a15ee6297d493089134cb661a54fc7a13e376";
-    hash = "sha256-4ncL7Wogzd542A0o6ll67R334pCn1rhAjM7fjKR9BGc=";
+    rev = "d93f5cb4187bc233e8d76d2b19f4a2fe3084bce7";
+    hash = "sha256-x6LJFhPOouSvGKHtq+UlXWHOnxOTgtYOwxoBfvpCPKE=";
     meta = {
       license = lib.licenses.mit;
       maintainers = with lib.maintainers; [
