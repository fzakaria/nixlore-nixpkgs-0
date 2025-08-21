From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] hyfetch: add defelo as maintainer
Date: Thu, 21 Aug 2025 18:30:25 +0000
Message-ID: <435632.patch.c09501bc4d5d@nixpkgs.nixlore.dev>
In-Reply-To: <435632@nixpkgs.nixlore.dev>
References: <435632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435632/commits/c09501bc4d5d1a84b60359fd25a98615613bcaf3
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyfetch/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/hy/hyfetch/package.nix b/pkgs/by-name/hy/hyfetch/package.nix
index 2b3d46dbb8c3..200449a34646 100644
--- a/pkgs/by-name/hy/hyfetch/package.nix
+++ b/pkgs/by-name/hy/hyfetch/package.nix
@@ -74,6 +74,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       yisuidenghua
       isabelroses
       nullcube
+      defelo
     ];
   };
 })
