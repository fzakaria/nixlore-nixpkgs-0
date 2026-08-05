From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.emsutil: 0.8.3-unstable-2026-08-03 -> 0.8.3
Date: Wed, 05 Aug 2026 01:18:15 +0000
Message-ID: <549360.patch.123f05e05a04@nixpkgs.nixlore.dev>
In-Reply-To: <549360@nixpkgs.nixlore.dev>
References: <549360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549360/commits/123f05e05a04941a2609f13d0d7611f40c381c68
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/emsutil/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/emsutil/default.nix b/pkgs/development/python-modules/emsutil/default.nix
index c33ac5646c7b..91727fbe4bc6 100644
--- a/pkgs/development/python-modules/emsutil/default.nix
+++ b/pkgs/development/python-modules/emsutil/default.nix
@@ -18,7 +18,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "emsutil";
-  version = "0.8.3-unstable-2026-08-03";
+  version = "0.8.3";
   pyproject = true;
   __structuredAttrs = true;
 
