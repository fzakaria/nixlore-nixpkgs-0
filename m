From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] yquake2-the-reckoning: 2.08 -> 2.17
Date: Thu, 19 Nov 2026 16:26:05 +0000
Message-ID: <590514.patch.a97ad986e386@nixpkgs.nixlore.dev>
In-Reply-To: <590514@nixpkgs.nixlore.dev>
References: <590514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590514/commits/a97ad986e38645aa08325665a174afd082f9a115
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/yq/yquake2/games.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/yq/yquake2/games.nix b/pkgs/by-name/yq/yquake2/games.nix
index f405c4d6af6b..8b9ef9f7a2e3 100644
--- a/pkgs/by-name/yq/yquake2/games.nix
+++ b/pkgs/by-name/yq/yquake2/games.nix
@@ -22,9 +22,9 @@ let
 
     the-reckoning = {
       id = "xatrix";
-      version = "2.08";
+      version = "2.17";
       description = "'The Reckoning' for Yamagi Quake II";
-      sha256 = "1wp9fg1q8nly2r9hh4394r1h4dxyni3lvdy7g419cz5s8hhn5msr";
+      sha256 = "sha256-sva8sAX5NP5zekutAVjM1pMBJcgUXcDOMjXEBQ4BCwQ=";
     };
   };
 
