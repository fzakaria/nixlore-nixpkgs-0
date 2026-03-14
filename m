From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nh: add faukah to maintainers
Date: Sat, 14 Mar 2026 00:22:24 +0000
Message-ID: <499714.patch.5ad90afe3f6e@nixpkgs.nixlore.dev>
In-Reply-To: <499714@nixpkgs.nixlore.dev>
References: <499714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499714/commits/5ad90afe3f6e57032e4a96216616d412c3b8147c
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5c4ad89495209e8ffef459ce2fc23827bb3df412)
---
 pkgs/by-name/nh/nh/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/nh/nh/package.nix b/pkgs/by-name/nh/nh/package.nix
index 0b3a91c8c67e..0240268e32f4 100644
--- a/pkgs/by-name/nh/nh/package.nix
+++ b/pkgs/by-name/nh/nh/package.nix
@@ -124,6 +124,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       mdaniels5757
       midischwarz12
       viperML
+      faukah
     ];
   };
 })
