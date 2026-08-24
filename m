From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] etlegacy-assets: 2.83.2 -> 2.85.0
Date: Mon, 24 Aug 2026 10:11:19 +0000
Message-ID: <556027.patch.0ca7b7fa28ec@nixpkgs.nixlore.dev>
In-Reply-To: <556027@nixpkgs.nixlore.dev>
References: <556027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556027/commits/0ca7b7fa28ecbb9fd2a32f729a48e6610971c61e
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/et/etlegacy-assets/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/et/etlegacy-assets/package.nix b/pkgs/by-name/et/etlegacy-assets/package.nix
index d0259a237b2d..67b16e00ca79 100644
--- a/pkgs/by-name/et/etlegacy-assets/package.nix
+++ b/pkgs/by-name/et/etlegacy-assets/package.nix
@@ -6,7 +6,7 @@
 
 stdenv.mkDerivation {
   pname = "etlegacy-assets";
-  version = "2.83.2";
+  version = "2.85.0";
 
   srcs =
     let
