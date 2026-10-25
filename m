From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hifile: 0.9.16.0 -> 0.9.18.0
Date: Sun, 25 Oct 2026 17:16:20 +0000
Message-ID: <578906.patch.2ed5f6831c4f@nixpkgs.nixlore.dev>
In-Reply-To: <578906@nixpkgs.nixlore.dev>
References: <578906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578906/commits/2ed5f6831c4fc53e050f45ea9504567306855e22
X-GitHub-Login: r-ryantm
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
