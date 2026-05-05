From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] leanify: 0.4.3-unstable-2025-12-12 -> 0-unstable-2025-12-12
Date: Tue, 05 May 2026 14:56:58 +0000
Message-ID: <516897.patch.54878768cd72@nixpkgs.nixlore.dev>
In-Reply-To: <516897@nixpkgs.nixlore.dev>
References: <516897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516897/commits/54878768cd727bcac91d383d1e53c204c55ab64b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/leanify/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/le/leanify/package.nix b/pkgs/by-name/le/leanify/package.nix
index 9e7bed6792ec..e1e18a2b6a41 100644
--- a/pkgs/by-name/le/leanify/package.nix
+++ b/pkgs/by-name/le/leanify/package.nix
@@ -8,7 +8,7 @@
 
 stdenv.mkDerivation {
   pname = "leanify";
-  version = "0.4.3-unstable-2025-12-12";
+  version = "0-unstable-2025-12-12";
 
   src = fetchFromGitHub {
     owner = "JayXon";
