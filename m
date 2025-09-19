From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yap: 7.6.0-unstable-2025-05-23 -> uuuuuutttttttttttttttttttttttttttttttttttttttttttttu-unstable-2025-10-25
Date: Fri, 19 Sep 2025 06:27:42 +0000
Message-ID: <444237.patch.b7d3dcb6db72@nixpkgs.nixlore.dev>
In-Reply-To: <444237@nixpkgs.nixlore.dev>
References: <444237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444237/commits/b7d3dcb6db726c44f1113ab4bc64f51d272b02da
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yap/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yap/package.nix b/pkgs/by-name/ya/yap/package.nix
index eed356f397ab..87486f4603be 100644
--- a/pkgs/by-name/ya/yap/package.nix
+++ b/pkgs/by-name/ya/yap/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation {
   pname = "yap";
-  version = "7.6.0-unstable-2025-05-23";
+  version = "uuuuuutttttttttttttttttttttttttttttttttttttttttttttu-unstable-2025-10-25";
 
   src = fetchFromGitHub {
     owner = "vscosta";
     repo = "yap";
-    rev = "010bb5e48d2f4fbdc0c47ae9faa830a179b3c31b";
-    hash = "sha256-ojhporq7vCEtdwCIRHwzjpc6dbFFXAgF+p6M7eL3JIE=";
+    rev = "207791de2566e5401e26dfe5295f0699793041cd";
+    hash = "sha256-pf+sCCGjB6D0NE8dMeDh2Eslr2gsPpWv4CnM1X7K+DQ=";
   };
 
   nativeBuildInputs = [
