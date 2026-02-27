From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nh-unwrapped: add faukah to maintainers
Date: Fri, 27 Feb 2026 18:15:13 +0000
Message-ID: <494893.patch.5c4ad8949520@nixpkgs.nixlore.dev>
In-Reply-To: <494893@nixpkgs.nixlore.dev>
References: <494893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494893/commits/5c4ad89495209e8ffef459ce2fc23827bb3df412
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nh/nh-unwrapped/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/nh/nh-unwrapped/package.nix b/pkgs/by-name/nh/nh-unwrapped/package.nix
index 40f3ded9d81a..4ad83883df25 100644
--- a/pkgs/by-name/nh/nh-unwrapped/package.nix
+++ b/pkgs/by-name/nh/nh-unwrapped/package.nix
@@ -110,6 +110,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       mdaniels5757
       viperML
       midischwarz12
+      faukah
     ];
   };
 })
