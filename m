From: "Niklas Arndt" <git@niklasarndt.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nextcloud32.packages.apps.recognize: 10.0.4 -> 10.0.5
Date: Fri, 07 Nov 2025 17:59:26 +0000
Message-ID: <459525.patch.da6793520866@nixpkgs.nixlore.dev>
In-Reply-To: <459525@nixpkgs.nixlore.dev>
References: <459525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459525/commits/da67935208667a4e9b881cefd56de0b5f19ccaad
X-GitHub-Login: niklas2810
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nextcloud/packages/apps/recognize.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/nextcloud/packages/apps/recognize.nix b/pkgs/servers/nextcloud/packages/apps/recognize.nix
index 7a6a001967fd..5ea38c7e0c15 100644
--- a/pkgs/servers/nextcloud/packages/apps/recognize.nix
+++ b/pkgs/servers/nextcloud/packages/apps/recognize.nix
@@ -22,9 +22,9 @@ let
       modelHash = "sha256-h3tYtnQUcuFbWAuiKsN2wiFSbbRy/7eNO992MtGrzkc=";
     };
     "32" = {
-      version = "10.0.4";
-      appHash = "sha256-/RHnnvGJMcxe4EuceYc20xh3qkYy1ZzGsyvp0h03eLk=";
-      modelHash = "sha256-AJzVVdZrQs1US1JokW5VokL/uTsK7WiKmuZhw7WeRnU=";
+      version = "10.0.5";
+      appHash = "sha256-wlXF42HpjSf2xwzu4yTKlBcQn8GgKFb44v9vz3NBpgg=";
+      modelHash = "sha256-sLcAiEV30O+oRupE+DtBPxUvDioK+7AEWFSPLKAsIH0=";
     };
   };
   currentVersionInfo =
