From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arc-theme: 20221218-unstable-2025-10-18 -> 20221218
Date: Mon, 24 Aug 2026 09:21:34 +0000
Message-ID: <555995.patch.191880d05e49@nixpkgs.nixlore.dev>
In-Reply-To: <555995@nixpkgs.nixlore.dev>
References: <555995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555995/commits/191880d05e492d26aba2dabd3dd0dc33e8230377
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arc-theme/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ar/arc-theme/package.nix b/pkgs/by-name/ar/arc-theme/package.nix
index dbed2b3cfb4b..cbf0b1d53f90 100644
--- a/pkgs/by-name/ar/arc-theme/package.nix
+++ b/pkgs/by-name/ar/arc-theme/package.nix
@@ -16,7 +16,7 @@
 
 stdenv.mkDerivation {
   pname = "arc-theme";
-  version = "20221218-unstable-2025-10-18";
+  version = "20221218";
 
   src = fetchFromGitHub {
     owner = "jnsh";
