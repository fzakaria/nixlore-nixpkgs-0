From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_nixfmt:_1.0.1_=E2=86=92_1.1.0?=
Date: Tue, 07 Oct 2025 18:16:07 +0000
Message-ID: <449591.patch.1f0784c97bbe@nixpkgs.nixlore.dev>
In-Reply-To: <449591@nixpkgs.nixlore.dev>
References: <449591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449591/commits/1f0784c97bbef6b6b1226fbcf70d5301b3434bfc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixfmt/releases/tag/v1.1.0
(cherry picked from commit da214b1f90dea865430785b85dea27ffc579ec12)
---
 pkgs/by-name/ni/nixfmt-rfc-style/generated-package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/nixfmt-rfc-style/generated-package.nix b/pkgs/by-name/ni/nixfmt-rfc-style/generated-package.nix
index df4a00eb9cf1..fc2566739ac9 100644
--- a/pkgs/by-name/ni/nixfmt-rfc-style/generated-package.nix
+++ b/pkgs/by-name/ni/nixfmt-rfc-style/generated-package.nix
@@ -23,10 +23,10 @@
 }:
 mkDerivation {
   pname = "nixfmt";
-  version = "1.0.1";
+  version = "1.1.0";
   src = fetchzip {
-    url = "https://github.com/nixos/nixfmt/archive/v1.0.1.tar.gz";
-    sha256 = "00ra92pq3926vr96wjzn9109zljbv1qy64nv9p2vgabnwwhx5nll";
+    url = "https://github.com/nixos/nixfmt/archive/v1.1.0.tar.gz";
+    sha256 = "19sydkdw1579qmvzx0zq06s23bm6m6l9wp1kvsfhxawk8pkz2pc2";
   };
   isLibrary = true;
   isExecutable = true;
