From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arftracksat: 1.0-unstable-2026-02-19 -> release
Date: Mon, 24 Aug 2026 09:27:21 +0000
Message-ID: <556000.patch.97f7b1e9744e@nixpkgs.nixlore.dev>
In-Reply-To: <556000@nixpkgs.nixlore.dev>
References: <556000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556000/commits/97f7b1e9744e6cde6b3dbaa78ae51253042f2076
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arftracksat/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ar/arftracksat/package.nix b/pkgs/by-name/ar/arftracksat/package.nix
index dfcd43bfab62..b903cd8ad282 100644
--- a/pkgs/by-name/ar/arftracksat/package.nix
+++ b/pkgs/by-name/ar/arftracksat/package.nix
@@ -14,7 +14,7 @@
 
 stdenv.mkDerivation {
   pname = "arftracksat";
-  version = "1.0-unstable-2026-02-19";
+  version = "release";
 
   src = fetchFromGitHub {
     owner = "arf20";
