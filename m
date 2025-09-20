From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zeyple: unstable-2021-04-10 -> 3.0.0
Date: Sat, 20 Sep 2025 06:11:17 +0000
Message-ID: <444541.patch.a29f66b6578e@nixpkgs.nixlore.dev>
In-Reply-To: <444541@nixpkgs.nixlore.dev>
References: <444541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444541/commits/a29f66b6578e7b0d5b5550c18a94649cad7cf7b9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zeyple/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ze/zeyple/package.nix b/pkgs/by-name/ze/zeyple/package.nix
index 3b9dd290e361..1cf502a866f1 100644
--- a/pkgs/by-name/ze/zeyple/package.nix
+++ b/pkgs/by-name/ze/zeyple/package.nix
@@ -6,7 +6,7 @@
 
 python3Packages.buildPythonApplication {
   pname = "zeyple";
-  version = "unstable-2021-04-10";
+  version = "3.0.0";
 
   pyproject = false;
 
