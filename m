From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rose-pine-icon-theme: unstable-2022-09-01 -> 2.2.0
Date: Mon, 24 Aug 2026 20:19:25 +0000
Message-ID: <556192.patch.f8ae0de2fc68@nixpkgs.nixlore.dev>
In-Reply-To: <556192@nixpkgs.nixlore.dev>
References: <556192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556192/commits/f8ae0de2fc6854daa438fbfa007a875489a9dd36
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rose-pine-icon-theme/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ro/rose-pine-icon-theme/package.nix b/pkgs/by-name/ro/rose-pine-icon-theme/package.nix
index 1319ad938193..8cb970b9a7a1 100644
--- a/pkgs/by-name/ro/rose-pine-icon-theme/package.nix
+++ b/pkgs/by-name/ro/rose-pine-icon-theme/package.nix
@@ -7,7 +7,7 @@
 
 stdenvNoCC.mkDerivation {
   pname = "rose-pine-icon-theme";
-  version = "unstable-2022-09-01";
+  version = "2.2.0";
 
   src = fetchFromGitHub {
     owner = "rose-pine";
