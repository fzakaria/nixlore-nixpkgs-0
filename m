From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xalanc: 1.12.0 -> GSoC-2012_start
Date: Wed, 19 Aug 2026 11:44:12 +0000
Message-ID: <554260.patch.96bc15d6cd68@nixpkgs.nixlore.dev>
In-Reply-To: <554260@nixpkgs.nixlore.dev>
References: <554260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554260/commits/96bc15d6cd68502397d278150c153f4a207b8869
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xa/xalanc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/xa/xalanc/package.nix b/pkgs/by-name/xa/xalanc/package.nix
index 67b46d91cbc2..beac3b2c31d9 100644
--- a/pkgs/by-name/xa/xalanc/package.nix
+++ b/pkgs/by-name/xa/xalanc/package.nix
@@ -9,7 +9,7 @@
 
 stdenv.mkDerivation {
   pname = "xalan-c";
-  version = "1.12.0";
+  version = "GSoC-2012_start";
 
   src = fetchFromGitHub {
     owner = "apache";
