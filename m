From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_nixfmt:_1.4.0_=E2=86=92_1.5.0?=
Date: Fri, 11 Sep 2026 01:23:14 +0000
Message-ID: <562068.patch.cb8f3e38f795@nixpkgs.nixlore.dev>
In-Reply-To: <562068@nixpkgs.nixlore.dev>
References: <562068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562068/commits/cb8f3e38f795528d970b2a3f86baaa517c6475d7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixfmt/releases/tag/v1.5.0
(cherry picked from commit c8c4fb38b048668b7a4bca48715f5c4f502beeaf)
---
 pkgs/by-name/ni/nixfmt/generated-package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/nixfmt/generated-package.nix b/pkgs/by-name/ni/nixfmt/generated-package.nix
index 2e5bfcdbd0f2..b02ef99fecd1 100644
--- a/pkgs/by-name/ni/nixfmt/generated-package.nix
+++ b/pkgs/by-name/ni/nixfmt/generated-package.nix
@@ -24,10 +24,10 @@
 }:
 mkDerivation {
   pname = "nixfmt";
-  version = "1.4.0";
+  version = "1.5.0";
   src = fetchzip {
-    url = "https://github.com/nixos/nixfmt/archive/v1.4.0.tar.gz";
-    sha256 = "123mc70ly0glvm8nm4a52fz4xa1619gf1g5k2m45cazb1d6di6z7";
+    url = "https://github.com/nixos/nixfmt/archive/v1.5.0.tar.gz";
+    sha256 = "0y8kwlfs03c79nxn76ill9zx52vhxpdnibz88lpaq0dzfd2sd2v0";
   };
   isLibrary = true;
   isExecutable = true;
