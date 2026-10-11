From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nix-check-deps: change my github handle
Date: Sun, 11 Oct 2026 07:32:16 +0000
Message-ID: <572729.patch.1b12efb26887@nixpkgs.nixlore.dev>
In-Reply-To: <572729@nixpkgs.nixlore.dev>
References: <572729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572729/commits/1b12efb26887baa32cf2a06c53c199f00ea10121
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-check-deps/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nix-check-deps/package.nix b/pkgs/by-name/ni/nix-check-deps/package.nix
index 9dff89cdbe75..7b9831d97a99 100644
--- a/pkgs/by-name/ni/nix-check-deps/package.nix
+++ b/pkgs/by-name/ni/nix-check-deps/package.nix
@@ -10,7 +10,7 @@ rustPlatform.buildRustPackage {
   version = "0-unstable-2025-04-09";
 
   src = fetchFromGitHub {
-    owner = "LordGrimmauld";
+    owner = "GrimmTheShrimp";
     repo = "nix-check-deps";
     rev = "263701905ec40a19c52d23d0fdceb1126e20c99e";
     hash = "sha256-RaPk8Cd5ovskxFFvFd0+auIopCo1YHyH+6199qK+d18=";
