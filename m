From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.merlin: 5.8-505 -> 5.9.1-505
Date: Sat, 11 Apr 2026 06:35:22 +0000
Message-ID: <508856.patch.0026f2e4e4ce@nixpkgs.nixlore.dev>
In-Reply-To: <508856@nixpkgs.nixlore.dev>
References: <508856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508856/commits/0026f2e4e4ceb87a3a8a2dd53bf5e01064bdeb5f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ocaml/merlin/4.x.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/ocaml/merlin/4.x.nix b/pkgs/development/tools/ocaml/merlin/4.x.nix
index b8b250bcb330..43f4118bcccf 100644
--- a/pkgs/development/tools/ocaml/merlin/4.x.nix
+++ b/pkgs/development/tools/ocaml/merlin/4.x.nix
@@ -34,8 +34,8 @@
       "5.3.0" = "5.6-503";
       "5.4.0" = "5.7.1-504";
       "5.4.1" = "5.7.1-504";
-      "5.5.0" = "5.8-505";
-      "5.5.1" = "5.8-505";
+      "5.5.0" = "5.9.1-505";
+      "5.5.1" = "5.9.1-505";
     }
     ."${ocaml.version}",
 }:
@@ -56,7 +56,7 @@ let
     "5.6-503" = "sha256-sNytCSqq96I/ZauaCJ6HYb1mXMcjV5CeCsbCGC9PwtQ=";
     "5.6-504" = "sha256-gtZIpBgNbVqjoIMhjii/GX9OnxR4hN6TArtoEa2Yt38=";
     "5.7.1-504" = "sha256-E5sHPPkUs4tyXFT3W4tkL2VMNJjQpLqM+oMf8CqJcNU=";
-    "5.8-505" = "sha256-VkLN6EhqhKrZj6XFkLcOjcxgdNf72zubjEayxbQvZTs=";
+    "5.9.1-505" = "sha256-z5LKc1QMHU3SZaCq2/SlD27iTVHIXMvdy2HoEda/REA=";
   };
 
 in
