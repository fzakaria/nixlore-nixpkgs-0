From: =?utf-8?q?Federico_Dami=C3=A1n_Schonborn?= <federicoschonborn@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] hugo: remove federicoschonborn from maintainers
Date: Sun, 07 Sep 2025 19:35:33 +0000
Message-ID: <441021.patch.3db90216b7d4@nixpkgs.nixlore.dev>
In-Reply-To: <441021@nixpkgs.nixlore.dev>
References: <441021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441021/commits/3db90216b7d4e99d91646a7c3e0a7bee9dedc88b
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Federico Damián Schonborn <federicoschonborn@disroot.org>
(cherry picked from commit 3b62ff91df83af5f5cb6b2184ecc89dd3b999c76)
---
 pkgs/by-name/hu/hugo/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/hu/hugo/package.nix b/pkgs/by-name/hu/hugo/package.nix
index 58f0562e701a..7f916b836b41 100644
--- a/pkgs/by-name/hu/hugo/package.nix
+++ b/pkgs/by-name/hu/hugo/package.nix
@@ -84,7 +84,6 @@ buildGoModule (finalAttrs: {
       schneefux
       Br1ght0ne
       Frostman
-      federicoschonborn
     ];
   };
 })
