From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xmlformat: 1.9-unstable-2026-02-12 -> 1.9
Date: Wed, 19 Aug 2026 11:52:43 +0000
Message-ID: <554266.patch.d7d316d806cf@nixpkgs.nixlore.dev>
In-Reply-To: <554266@nixpkgs.nixlore.dev>
References: <554266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554266/commits/d7d316d806cf0ed2b663505ee26b0b7dad4ee953
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xm/xmlformat/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/xm/xmlformat/package.nix b/pkgs/by-name/xm/xmlformat/package.nix
index df0c292cc1aa..8a918e199c87 100644
--- a/pkgs/by-name/xm/xmlformat/package.nix
+++ b/pkgs/by-name/xm/xmlformat/package.nix
@@ -8,7 +8,7 @@
 
 stdenv.mkDerivation {
   pname = "xmlformat";
-  version = "1.9-unstable-2026-02-12";
+  version = "1.9";
 
   src = fetchFromGitHub {
     owner = "someth2say";
