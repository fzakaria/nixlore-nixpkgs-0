From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wt4: 4.12.0 -> 4.12.4
Date: Tue, 03 Mar 2026 00:40:23 +0000
Message-ID: <496032.patch.3ba1ff4c4486@nixpkgs.nixlore.dev>
In-Reply-To: <496032@nixpkgs.nixlore.dev>
References: <496032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496032/commits/3ba1ff4c44869a47867af8207adcdd0fae0f9813
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/wt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/wt/default.nix b/pkgs/development/libraries/wt/default.nix
index 165a36622948..93942ab6fdf4 100644
--- a/pkgs/development/libraries/wt/default.nix
+++ b/pkgs/development/libraries/wt/default.nix
@@ -77,7 +77,7 @@ let
 in
 {
   wt4 = generic {
-    version = "4.12.0";
-    sha256 = "sha256-/SM/iTp/TQU8nq647UAHexFb3S5n6pk3lDkra3AEjis=";
+    version = "4.12.4";
+    sha256 = "sha256-DbCBKxyK0j1+3tmsYp0FFqpP+xnmt5xRyvnqcbxej4w=";
   };
 }
