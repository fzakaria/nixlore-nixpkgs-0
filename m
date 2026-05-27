From: "Louis Bailleau" <louis13.bailleau@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] microsoft-edge: remove maintainer bricklou
Date: Wed, 27 May 2026 12:57:41 +0000
Message-ID: <524834.patch.43804dbc648c@nixpkgs.nixlore.dev>
In-Reply-To: <524834@nixpkgs.nixlore.dev>
References: <524834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524834/commits/43804dbc648c5c51662446aa43080a7e34a0769f
X-GitHub-Login: Bricklou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/microsoft-edge/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/mi/microsoft-edge/package.nix b/pkgs/by-name/mi/microsoft-edge/package.nix
index 09875f0d22ff..955504805ff7 100644
--- a/pkgs/by-name/mi/microsoft-edge/package.nix
+++ b/pkgs/by-name/mi/microsoft-edge/package.nix
@@ -292,7 +292,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       ulrikstrid
       maeve-oake
       leleuvilela
-      bricklou
       jonhermansen
       iedame
     ];
