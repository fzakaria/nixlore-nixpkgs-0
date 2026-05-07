From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coc-flutter: 1.9.3-unstable-2023-03-22 -> 0-unstable-2023-03-22
Date: Thu, 07 May 2026 22:15:33 +0000
Message-ID: <517826.patch.836963772651@nixpkgs.nixlore.dev>
In-Reply-To: <517826@nixpkgs.nixlore.dev>
References: <517826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517826/commits/836963772651351642275521092bef3b895062b1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coc-flutter/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/coc-flutter/package.nix b/pkgs/by-name/co/coc-flutter/package.nix
index 829d05dfb469..5bdf1cff4298 100644
--- a/pkgs/by-name/co/coc-flutter/package.nix
+++ b/pkgs/by-name/co/coc-flutter/package.nix
@@ -37,7 +37,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "coc-flutter";
-  version = "1.9.3-unstable-2023-03-22";
+  version = "0-unstable-2023-03-22";
 
   src = fetchFromGitHub {
     owner = "iamcco";
