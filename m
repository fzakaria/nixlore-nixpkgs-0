From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] itk: 5.4.7 -> 5.4.8
Date: Sun, 22 Nov 2026 00:57:39 +0000
Message-ID: <591540.patch.454591c27db0@nixpkgs.nixlore.dev>
In-Reply-To: <591540@nixpkgs.nixlore.dev>
References: <591540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591540/commits/454591c27db0d91031d3db03bc994bcdb31a7b49
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/itk/5.x.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/itk/5.x.nix b/pkgs/development/libraries/itk/5.x.nix
index 5d3ed809f563..a9cb4f1ce13c 100644
--- a/pkgs/development/libraries/itk/5.x.nix
+++ b/pkgs/development/libraries/itk/5.x.nix
@@ -1,5 +1,5 @@
 import ./generic.nix rec {
-  version = "5.4.7";
+  version = "5.4.8";
   tag = "v${version}";
-  sourceSha256 = "sha256-/6z0zI2mMw7NEEcPknU7fDq8OwZ6dZtzRK7jToFZl6s=";
+  sourceSha256 = "sha256-fFbSLUuVra00Qfw7AIUV9k+TmCJFvq4+FXXOxiEcoTc=";
 }
