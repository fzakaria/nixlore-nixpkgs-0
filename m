From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cgtcalc: 0.2.0-unstable-2026-08-07 -> 0.1.0-unstable-2026-08-07
Date: Sun, 04 Oct 2026 17:03:47 +0000
Message-ID: <570219.patch.54c100912754@nixpkgs.nixlore.dev>
In-Reply-To: <570219@nixpkgs.nixlore.dev>
References: <570219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570219/commits/54c100912754d3247517567d294406756ddde77c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cg/cgtcalc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cg/cgtcalc/package.nix b/pkgs/by-name/cg/cgtcalc/package.nix
index b7153d690a62..1afa1715a64e 100644
--- a/pkgs/by-name/cg/cgtcalc/package.nix
+++ b/pkgs/by-name/cg/cgtcalc/package.nix
@@ -9,7 +9,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "cgtcalc";
-  version = "0.2.0-unstable-2026-08-07";
+  version = "0.1.0-unstable-2026-08-07";
 
   src = fetchFromGitHub {
     owner = "mattjgalloway";
