From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zigimports: 0.1.0-unstable-2026-07-25 -> 0.1.0
Date: Fri, 28 Aug 2026 08:45:58 +0000
Message-ID: <557310.patch.88a0bdb7ca45@nixpkgs.nixlore.dev>
In-Reply-To: <557310@nixpkgs.nixlore.dev>
References: <557310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557310/commits/88a0bdb7ca4542f00153082551a451b8ed352cbb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zi/zigimports/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/zi/zigimports/package.nix b/pkgs/by-name/zi/zigimports/package.nix
index d543c5da279d..4704b72f6a33 100644
--- a/pkgs/by-name/zi/zigimports/package.nix
+++ b/pkgs/by-name/zi/zigimports/package.nix
@@ -8,7 +8,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "zigimports";
-  version = "0.1.0-unstable-2026-07-25";
+  version = "0.1.0";
 
   src = fetchFromGitHub {
     owner = "tusharsadhwani";
