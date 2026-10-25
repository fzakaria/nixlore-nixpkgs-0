From: "ymstnt" <ymstnt@ymstnt.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hifile: 0.9.16.0 -> 0.9.18.0
Date: Sun, 25 Oct 2026 19:34:51 +0000
Message-ID: <578956.patch.4c8b8c72e7c9@nixpkgs.nixlore.dev>
In-Reply-To: <578956@nixpkgs.nixlore.dev>
References: <578956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578956/commits/4c8b8c72e7c9a969ab98841c4a7f5fc1fc252011
X-GitHub-Login: ymstnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/hifile/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hi/hifile/package.nix b/pkgs/by-name/hi/hifile/package.nix
index 1f07591def2c..544e32ef8242 100644
--- a/pkgs/by-name/hi/hifile/package.nix
+++ b/pkgs/by-name/hi/hifile/package.nix
@@ -2,8 +2,8 @@
   lib,
   appimageTools,
   fetchurl,
-  version ? "0.9.16.0",
-  hash ? "sha256-2DV+glvSDw6ZY1gJ0BKs0SLpIwx1bgPlloc7RQWTVKs=",
+  version ? "0.9.18.0",
+  hash ? "sha256-sbFo/X0Em7fsdObSWUvopuUtTKvopwK56hUo1rKPbkI=",
 }:
 
 let
