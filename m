From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xdg-ninja: 0-unstable-2026-05-10 -> 0.2.0.2-unstable-2026-05-10
Date: Sun, 31 May 2026 17:04:22 +0000
Message-ID: <526420.patch.a5cee6f57efb@nixpkgs.nixlore.dev>
In-Reply-To: <526420@nixpkgs.nixlore.dev>
References: <526420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526420/commits/a5cee6f57efb790fc958c3d02eb64804b011337b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xd/xdg-ninja/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/xd/xdg-ninja/package.nix b/pkgs/by-name/xd/xdg-ninja/package.nix
index acf142e49e6d..66c24ea6486b 100644
--- a/pkgs/by-name/xd/xdg-ninja/package.nix
+++ b/pkgs/by-name/xd/xdg-ninja/package.nix
@@ -10,7 +10,7 @@
 
 stdenvNoCC.mkDerivation {
   pname = "xdg-ninja";
-  version = "0-unstable-2026-05-10";
+  version = "0.2.0.2-unstable-2026-05-10";
 
   src = fetchFromGitHub {
     owner = "b3nj5m1n";
