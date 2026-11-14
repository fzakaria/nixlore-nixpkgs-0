From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] wlroots_0_20: 0.20.1 -> 0.20.2
Date: Sat, 14 Nov 2026 11:35:16 +0000
Message-ID: <588094.patch.26f0d97e54b4@nixpkgs.nixlore.dev>
In-Reply-To: <588094@nixpkgs.nixlore.dev>
References: <588094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588094/commits/26f0d97e54b4ee89919643f73f6460c71b8e9108
X-GitHub-Login: Klipar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://gitlab.freedesktop.org/wlroots/wlroots/-/tags/0.20.2
(cherry picked from commit e1e21c69501314478cf573c8b8b12cf70a3537e5)
---
 pkgs/development/libraries/wlroots/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/wlroots/default.nix b/pkgs/development/libraries/wlroots/default.nix
index c6090a770a7a..7d30d6bff813 100644
--- a/pkgs/development/libraries/wlroots/default.nix
+++ b/pkgs/development/libraries/wlroots/default.nix
@@ -168,7 +168,7 @@ in
   };
 
   wlroots_0_20 = generic {
-    version = "0.20.1";
-    hash = "sha256-uuc1dn13FXvFSBvE3+QOi35rLJZmWIUst64oaXGdPFk=";
+    version = "0.20.2";
+    hash = "sha256-VdYymvzYp6/R255AK20j4xTd+JbCZgNiRfgeRJD+UZY=";
   };
 }
