From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wt: 4.14.2 -> 4.14.3
Date: Thu, 17 Sep 2026 03:23:21 +0000
Message-ID: <564088.patch.8c2c1a0f48e4@nixpkgs.nixlore.dev>
In-Reply-To: <564088@nixpkgs.nixlore.dev>
References: <564088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564088/commits/8c2c1a0f48e4a69bb9b9390efb1703334b3c0a9f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/wt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/wt/default.nix b/pkgs/development/libraries/wt/default.nix
index 67a607e3c73d..a3f317ea361f 100644
--- a/pkgs/development/libraries/wt/default.nix
+++ b/pkgs/development/libraries/wt/default.nix
@@ -87,7 +87,7 @@ let
 in
 {
   wt4 = generic {
-    version = "4.14.2";
-    hash = "sha256-No8Gk04g6Kcb18uMqZeLVfE47ri+k4ff0CB7j174G5I=";
+    version = "4.14.3";
+    hash = "sha256-fESauuMQIQIY/pl2D9KSoRHrijzZN6g6j+S9cHB++Ps=";
   };
 }
