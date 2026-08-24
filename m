From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aritim-dark: 0.7-unstable-2021-12-29 -> 0.7
Date: Mon, 24 Aug 2026 09:54:59 +0000
Message-ID: <556020.patch.99d9a64abc14@nixpkgs.nixlore.dev>
In-Reply-To: <556020@nixpkgs.nixlore.dev>
References: <556020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556020/commits/99d9a64abc149f826d84381c712c39e2faa757f2
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/aritim-dark/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ar/aritim-dark/package.nix b/pkgs/by-name/ar/aritim-dark/package.nix
index eef426f95c26..51c0d10a3b72 100644
--- a/pkgs/by-name/ar/aritim-dark/package.nix
+++ b/pkgs/by-name/ar/aritim-dark/package.nix
@@ -6,7 +6,7 @@
 
 stdenvNoCC.mkDerivation {
   pname = "aritim-dark";
-  version = "0.7-unstable-2021-12-29";
+  version = "0.7";
 
   src = fetchFromGitHub {
     owner = "Mrcuve0";
