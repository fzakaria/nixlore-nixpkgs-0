From: =?utf-8?q?Johannes_M=C3=BCller?= <straightshoota@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] Update pkgs/by-name/in/invidious/package.nix
Date: Sat, 18 Oct 2025 12:24:00 +0000
Message-ID: <453209.patch.78021c7da86d@nixpkgs.nixlore.dev>
In-Reply-To: <453209@nixpkgs.nixlore.dev>
References: <453209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453209/commits/78021c7da86d183b3ed85bda08c57e04151bc4c6
X-GitHub-Login: straight-shoota
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Kenichi Kamiya <kachick1@gmail.com>
---
 pkgs/by-name/in/invidious/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/in/invidious/package.nix b/pkgs/by-name/in/invidious/package.nix
index 71c4b3d2aea9..d01f5bf3406a 100644
--- a/pkgs/by-name/in/invidious/package.nix
+++ b/pkgs/by-name/in/invidious/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   callPackage,
-  crystal_1_17,
+  crystal_1_16,
   fetchFromGitHub,
   librsvg,
   pkg-config,
