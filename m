From: =?utf-8?q?Dyego_Aur=C3=A9lio?= <dyegoaurelio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_nixfmt:_1.3.1_=E2=86=92_1.4.0?=
Date: Tue, 07 Jul 2026 23:05:54 +0000
Message-ID: <539405.patch.ad4e00fbd1d1@nixpkgs.nixlore.dev>
In-Reply-To: <539405@nixpkgs.nixlore.dev>
References: <539405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539405/commits/ad4e00fbd1d13ebadf91c429d753aa7fcc5044a5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixfmt/releases/tag/v1.4.0
(cherry picked from commit 651e11fb0a63d58e6496791c00477dcfe467052b)
---
 pkgs/by-name/ni/nixfmt/generated-package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/nixfmt/generated-package.nix b/pkgs/by-name/ni/nixfmt/generated-package.nix
index e1c3e1c67fd1..2e5bfcdbd0f2 100644
--- a/pkgs/by-name/ni/nixfmt/generated-package.nix
+++ b/pkgs/by-name/ni/nixfmt/generated-package.nix
@@ -24,10 +24,10 @@
 }:
 mkDerivation {
   pname = "nixfmt";
-  version = "1.3.1";
+  version = "1.4.0";
   src = fetchzip {
-    url = "https://github.com/nixos/nixfmt/archive/v1.3.1.tar.gz";
-    sha256 = "1c0iz6hrzafld8vkldcmall7fvby6xgzzqgap8c3bxwhaxhq86hm";
+    url = "https://github.com/nixos/nixfmt/archive/v1.4.0.tar.gz";
+    sha256 = "123mc70ly0glvm8nm4a52fz4xa1619gf1g5k2m45cazb1d6di6z7";
   };
   isLibrary = true;
   isExecutable = true;
