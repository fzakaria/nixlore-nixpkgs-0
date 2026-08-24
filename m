From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ropebwt2: 0-unstable-2021-02-01 -> rle6-final
Date: Mon, 24 Aug 2026 19:15:39 +0000
Message-ID: <556167.patch.7347f21eb0a5@nixpkgs.nixlore.dev>
In-Reply-To: <556167@nixpkgs.nixlore.dev>
References: <556167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556167/commits/7347f21eb0a56bc2e74310fac261e8049d34a0dd
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/ropebwt2/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ro/ropebwt2/package.nix b/pkgs/by-name/ro/ropebwt2/package.nix
index 085a2c92374f..55a6d6d4b50b 100644
--- a/pkgs/by-name/ro/ropebwt2/package.nix
+++ b/pkgs/by-name/ro/ropebwt2/package.nix
@@ -6,7 +6,7 @@
 }:
 stdenv.mkDerivation {
   pname = "ropebwt2";
-  version = "0-unstable-2021-02-01";
+  version = "rle6-final";
   src = fetchFromGitHub {
     owner = "lh3";
     repo = "ropebwt2";
