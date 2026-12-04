From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove leleuvilela
Date: Fri, 04 Dec 2026 17:30:20 +0000
Message-ID: <597581.patch.e5bd94a27d7f@nixpkgs.nixlore.dev>
In-Reply-To: <597581@nixpkgs.nixlore.dev>
References: <597581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597581/commits/e5bd94a27d7fd8b07e350a4eea3b7876921a9af3
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not an org member, and apparently inactive.
---
 maintainers/maintainer-list.nix            | 6 ------
 pkgs/by-name/mi/microsoft-edge/package.nix | 1 -
 2 files changed, 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 08ab82e12bda..eb1aeda535a8 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -16801,12 +16801,6 @@
     githubId = 567634;
     name = "Daniel Kuehn";
   };
-  leleuvilela = {
-    email = "viniciusvilela19@gmail.com";
-    github = "leleuvilela";
-    githubId = 19839085;
-    name = "Vinicius Vilela";
-  };
   lelgenio = {
     email = "lelgenio@lelgenio.com";
     github = "lelgenio";
diff --git a/pkgs/by-name/mi/microsoft-edge/package.nix b/pkgs/by-name/mi/microsoft-edge/package.nix
index 607033e5259d..ba76fcf1613a 100644
--- a/pkgs/by-name/mi/microsoft-edge/package.nix
+++ b/pkgs/by-name/mi/microsoft-edge/package.nix
@@ -350,7 +350,6 @@ let
       cholli
       ulrikstrid
       maeve-oake
-      leleuvilela
       jonhermansen
       iedame
     ];
