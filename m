From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hifile: 0.9.18.0 -> 0.9.20.0
Date: Fri, 06 Nov 2026 13:53:24 +0000
Message-ID: <584026.patch.a588b8289e78@nixpkgs.nixlore.dev>
In-Reply-To: <584026@nixpkgs.nixlore.dev>
References: <584026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584026/commits/a588b8289e788b30f37dd6b1440177907abfe1dc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/hifile/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hi/hifile/package.nix b/pkgs/by-name/hi/hifile/package.nix
index 9218a11291af..9eb5c5f75d55 100644
--- a/pkgs/by-name/hi/hifile/package.nix
+++ b/pkgs/by-name/hi/hifile/package.nix
@@ -2,8 +2,8 @@
   lib,
   appimageTools,
   fetchurl,
-  version ? "0.9.18.0",
-  hash ? "sha256-sbFo/X0Em7fsdObSWUvopuUtTKvopwK56hUo1rKPbkI=",
+  version ? "0.9.20.0",
+  hash ? "sha256-dHs4yxID6Vo92BZPHYRCUMFJ1MKfhX5qSG5KJT59Zbk=",
 }:
 
 let
