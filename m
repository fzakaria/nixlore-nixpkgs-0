From: "ymstnt" <ymstnt@ymstnt.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hifile: 0.9.20.0 -> 0.9.21.1
Date: Fri, 13 Nov 2026 17:35:37 +0000
Message-ID: <587772.patch.9b0f31467318@nixpkgs.nixlore.dev>
In-Reply-To: <587772@nixpkgs.nixlore.dev>
References: <587772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587772/commits/9b0f314673184cac343eda7e9f4a811a2b926ccc
X-GitHub-Login: ymstnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/hifile/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hi/hifile/package.nix b/pkgs/by-name/hi/hifile/package.nix
index 9eb5c5f75d55..07c694afd496 100644
--- a/pkgs/by-name/hi/hifile/package.nix
+++ b/pkgs/by-name/hi/hifile/package.nix
@@ -2,8 +2,8 @@
   lib,
   appimageTools,
   fetchurl,
-  version ? "0.9.20.0",
-  hash ? "sha256-dHs4yxID6Vo92BZPHYRCUMFJ1MKfhX5qSG5KJT59Zbk=",
+  version ? "0.9.21.1",
+  hash ? "sha256-aaQ/cmeXNZra9Qhq0rotX6nv9vDQ6xtgP3w95Ln6uxs=",
 }:
 
 let
