From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] innoextract: 1.9-unstable-2025-02-06 -> 1.9
Date: Mon, 24 Aug 2026 09:15:12 +0000
Message-ID: <555993.patch.14a7977234b6@nixpkgs.nixlore.dev>
In-Reply-To: <555993@nixpkgs.nixlore.dev>
References: <555993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555993/commits/14a7977234b6280042bac642dbda595d35e7690f
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/innoextract/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/in/innoextract/package.nix b/pkgs/by-name/in/innoextract/package.nix
index 365a1745966a..7ce71f9dec64 100644
--- a/pkgs/by-name/in/innoextract/package.nix
+++ b/pkgs/by-name/in/innoextract/package.nix
@@ -14,7 +14,7 @@
 
 stdenv.mkDerivation {
   pname = "innoextract";
-  version = "1.9-unstable-2025-02-06";
+  version = "1.9";
 
   src = fetchFromGitHub {
     owner = "dscharrer";
