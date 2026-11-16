From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wordwarvi: 1.0.4-unstable-2025-09-25 -> 1.0.4-unstable-2025-08-25
Date: Mon, 16 Nov 2026 01:22:52 +0000
Message-ID: <588835.patch.d47d4e4c3eec@nixpkgs.nixlore.dev>
In-Reply-To: <588835@nixpkgs.nixlore.dev>
References: <588835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588835/commits/d47d4e4c3eecf2e5c3acb4699434fa50bf1be274
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/wordwarvi/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wo/wordwarvi/package.nix b/pkgs/by-name/wo/wordwarvi/package.nix
index 812c51ab6f20..760299f0343c 100644
--- a/pkgs/by-name/wo/wordwarvi/package.nix
+++ b/pkgs/by-name/wo/wordwarvi/package.nix
@@ -12,7 +12,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wordwarvi";
-  version = "1.0.4-unstable-2025-09-25";
+  version = "1.0.4-unstable-2025-08-25";
 
   src = fetchFromGitHub {
     owner = "smcameron";
