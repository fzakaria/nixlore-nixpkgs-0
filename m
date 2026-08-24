From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] canon-capt: 0.1.4.2-GxB -> 0.1.3
Date: Mon, 24 Aug 2026 20:47:07 +0000
Message-ID: <556204.patch.2bef0f6ab9e8@nixpkgs.nixlore.dev>
In-Reply-To: <556204@nixpkgs.nixlore.dev>
References: <556204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556204/commits/2bef0f6ab9e86b3240b4af99bdaf0465ebdb93f5
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/canon-capt/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/canon-capt/package.nix b/pkgs/by-name/ca/canon-capt/package.nix
index 52219a33e7f8..49c94a621bd9 100644
--- a/pkgs/by-name/ca/canon-capt/package.nix
+++ b/pkgs/by-name/ca/canon-capt/package.nix
@@ -8,7 +8,7 @@
 }:
 
 let
-  version = "0.1.4.2-GxB";
+  version = "0.1.3";
 in
 stdenv.mkDerivation {
   pname = "canon-capt";
