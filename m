From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_nixfmt:_1.0.0_=E2=86=92_1.0.1?=
Date: Tue, 16 Sep 2025 22:04:52 +0000
Message-ID: <443584.patch.c486053b0074@nixpkgs.nixlore.dev>
In-Reply-To: <443584@nixpkgs.nixlore.dev>
References: <443584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443584/commits/c486053b0074df8fa281ac453240e1f388e84847
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixfmt/releases/tag/v1.0.1
(cherry picked from commit a7502898db67000a9d5c7fe1f0359ee5fd6dbe65)
---
 pkgs/by-name/ni/nixfmt-rfc-style/generated-package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/nixfmt-rfc-style/generated-package.nix b/pkgs/by-name/ni/nixfmt-rfc-style/generated-package.nix
index 03e7998038e4..df4a00eb9cf1 100644
--- a/pkgs/by-name/ni/nixfmt-rfc-style/generated-package.nix
+++ b/pkgs/by-name/ni/nixfmt-rfc-style/generated-package.nix
@@ -23,10 +23,10 @@
 }:
 mkDerivation {
   pname = "nixfmt";
-  version = "1.0.0";
+  version = "1.0.1";
   src = fetchzip {
-    url = "https://github.com/nixos/nixfmt/archive/v1.0.0.tar.gz";
-    sha256 = "0iy2p893b2b5y4mvhy0d62675a7nd8fc6jm9mr32v9h2baj9ii3p";
+    url = "https://github.com/nixos/nixfmt/archive/v1.0.1.tar.gz";
+    sha256 = "00ra92pq3926vr96wjzn9109zljbv1qy64nv9p2vgabnwwhx5nll";
   };
   isLibrary = true;
   isExecutable = true;
