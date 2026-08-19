From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onesixtyone: 0.3.4-unstable-2025-08-30 -> 0.3.4
Date: Wed, 19 Aug 2026 20:28:47 +0000
Message-ID: <554455.patch.80d7d44cde6e@nixpkgs.nixlore.dev>
In-Reply-To: <554455@nixpkgs.nixlore.dev>
References: <554455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554455/commits/80d7d44cde6e7e32c07f1e512c2e500bdfd21a5a
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/onesixtyone/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/on/onesixtyone/package.nix b/pkgs/by-name/on/onesixtyone/package.nix
index 71c1d0c1de15..b60ea79374f6 100644
--- a/pkgs/by-name/on/onesixtyone/package.nix
+++ b/pkgs/by-name/on/onesixtyone/package.nix
@@ -7,7 +7,7 @@
 
 stdenv.mkDerivation {
   pname = "onesixtyone";
-  version = "0.3.4-unstable-2025-08-30";
+  version = "0.3.4";
 
   src = fetchFromGitHub {
     owner = "trailofbits";
