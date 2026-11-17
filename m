From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.merlin: 5.8-505 -> 5.9.1-505
Date: Tue, 17 Nov 2026 05:31:33 +0000
Message-ID: <589334.patch.df9c0b6abd5b@nixpkgs.nixlore.dev>
In-Reply-To: <589334@nixpkgs.nixlore.dev>
References: <589334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589334/commits/df9c0b6abd5beff743834f1d1b5b41229c7f100a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ocaml/merlin/4.x.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/ocaml/merlin/4.x.nix b/pkgs/development/tools/ocaml/merlin/4.x.nix
index 4f62dbb80fd6..554b1bc2af71 100644
--- a/pkgs/development/tools/ocaml/merlin/4.x.nix
+++ b/pkgs/development/tools/ocaml/merlin/4.x.nix
@@ -35,9 +35,9 @@
       "5.3.0" = "5.6-503";
       "5.4.0" = "5.7.1-504";
       "5.4.1" = "5.7.1-504";
-      "5.5.0" = "5.8-505";
-      "5.5.1" = "5.8-505";
-      "5.5.2" = "5.8-505";
+      "5.5.0" = "5.9.1-505";
+      "5.5.1" = "5.9.1-505";
+      "5.5.2" = "5.9.1-505";
     }
     ."${ocaml.version}",
 }:
@@ -58,7 +58,7 @@ let
     "5.6-503" = "sha256-sNytCSqq96I/ZauaCJ6HYb1mXMcjV5CeCsbCGC9PwtQ=";
     "5.6-504" = "sha256-gtZIpBgNbVqjoIMhjii/GX9OnxR4hN6TArtoEa2Yt38=";
     "5.7.1-504" = "sha256-E5sHPPkUs4tyXFT3W4tkL2VMNJjQpLqM+oMf8CqJcNU=";
-    "5.8-505" = "sha256-VkLN6EhqhKrZj6XFkLcOjcxgdNf72zubjEayxbQvZTs=";
+    "5.9.1-505" = "sha256-z5LKc1QMHU3SZaCq2/SlD27iTVHIXMvdy2HoEda/REA=";
   };
 
 in
