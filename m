From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.onnxconverter-common: 0.16.0 -> 1.16.0
Date: Wed, 17 Dec 2025 00:30:40 +0000
Message-ID: <471502.patch.87a990048ba8@nixpkgs.nixlore.dev>
In-Reply-To: <471502@nixpkgs.nixlore.dev>
References: <471502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471502/commits/87a990048ba86d8bf13606b6e65522f5a003868c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/onnxconverter-common/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/onnxconverter-common/default.nix b/pkgs/development/python-modules/onnxconverter-common/default.nix
index 69856d6e2fe8..35ca2b806d60 100644
--- a/pkgs/development/python-modules/onnxconverter-common/default.nix
+++ b/pkgs/development/python-modules/onnxconverter-common/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "onnxconverter-common";
-  version = "0.16.0";
+  version = "1.16.0";
 
   pyproject = true;
 
