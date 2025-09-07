From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-secp256k1-cardano: 0.2.3 -> 0.2.4
Date: Sun, 07 Sep 2025 03:35:50 +0000
Message-ID: <440813.patch.1fd8b699ec06@nixpkgs.nixlore.dev>
In-Reply-To: <440813@nixpkgs.nixlore.dev>
References: <440813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440813/commits/1fd8b699ec062f69a9dfcdeb0bdf69aa6cafa13d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-secp256k1-cardano/default.nix         | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/python-secp256k1-cardano/default.nix b/pkgs/development/python-modules/python-secp256k1-cardano/default.nix
index ce5b0ad023da..804bd8699689 100644
--- a/pkgs/development/python-modules/python-secp256k1-cardano/default.nix
+++ b/pkgs/development/python-modules/python-secp256k1-cardano/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage {
   pname = "python-secp256k1-cardano";
-  version = "0.2.3";
+  version = "0.2.4";
 
   format = "setuptools";
 
