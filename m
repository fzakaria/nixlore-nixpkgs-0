From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.iso4217parse: 0.6.2-unstable-2026-09-08 -> 0.6.2
Date: Sat, 07 Nov 2026 00:47:23 +0000
Message-ID: <584220.patch.034f4854993d@nixpkgs.nixlore.dev>
In-Reply-To: <584220@nixpkgs.nixlore.dev>
References: <584220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584220/commits/034f4854993d7df67f9c5d6b605eb75cb6e12d8b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/iso4217parse/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/iso4217parse/default.nix b/pkgs/development/python-modules/iso4217parse/default.nix
index 25e6d1f28dcd..e4c762df04c0 100644
--- a/pkgs/development/python-modules/iso4217parse/default.nix
+++ b/pkgs/development/python-modules/iso4217parse/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iso4217parse";
-  version = "0.6.2-unstable-2026-09-08";
+  version = "0.6.2";
   pyproject = true;
   __structuredAttrs = true;
 
