From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocinferno: 0.6.2-unstable-2026-08-03 -> 0.7.0
Date: Wed, 02 Sep 2026 17:20:20 +0000
Message-ID: <559214.patch.525827dbac56@nixpkgs.nixlore.dev>
In-Reply-To: <559214@nixpkgs.nixlore.dev>
References: <559214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559214/commits/525827dbac56f8f5cfba483086c70ee797ec6d81
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/ocinferno/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/oc/ocinferno/package.nix b/pkgs/by-name/oc/ocinferno/package.nix
index beaa2da565cf..a0aa5f2a0d09 100644
--- a/pkgs/by-name/oc/ocinferno/package.nix
+++ b/pkgs/by-name/oc/ocinferno/package.nix
@@ -7,7 +7,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "ocinferno";
-  version = "0.6.2-unstable-2026-08-03";
+  version = "0.7.0";
   pyproject = true;
 
   __structuredAttrs = true;
