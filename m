From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] leanify: 0-unstable-2025-12-12 -> 0.4.3-unstable-2025-12-12
Date: Sun, 31 May 2026 07:59:47 +0000
Message-ID: <526237.patch.9750fb9d1990@nixpkgs.nixlore.dev>
In-Reply-To: <526237@nixpkgs.nixlore.dev>
References: <526237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526237/commits/9750fb9d1990074b637a2f814183e4dd52959ebd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/leanify/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/le/leanify/package.nix b/pkgs/by-name/le/leanify/package.nix
index e1e18a2b6a41..9e7bed6792ec 100644
--- a/pkgs/by-name/le/leanify/package.nix
+++ b/pkgs/by-name/le/leanify/package.nix
@@ -8,7 +8,7 @@
 
 stdenv.mkDerivation {
   pname = "leanify";
-  version = "0-unstable-2025-12-12";
+  version = "0.4.3-unstable-2025-12-12";
 
   src = fetchFromGitHub {
     owner = "JayXon";
