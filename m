From: "Matthew Wilding" <mbwilding@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] typescript-go: Updated hash
Date: Thu, 19 Mar 2026 07:17:50 +0000
Message-ID: <501241.patch.bd18e99b12f2@nixpkgs.nixlore.dev>
In-Reply-To: <501241@nixpkgs.nixlore.dev>
References: <501241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501241/commits/bd18e99b12f2c091b463e32b85e1c14487e6e21b
X-GitHub-Login: mbwilding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/typescript-go/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ty/typescript-go/package.nix b/pkgs/by-name/ty/typescript-go/package.nix
index 673bbea46743..e02a858c4d6e 100644
--- a/pkgs/by-name/ty/typescript-go/package.nix
+++ b/pkgs/by-name/ty/typescript-go/package.nix
@@ -16,7 +16,7 @@ buildGoModule {
     owner = "microsoft";
     repo = "typescript-go";
     rev = "737e16fee4eedc201b8c70109bef965b4c73c23c";
-    hash = "sha256-YSg/stB9my8KAEOkS2hvlVJ56EFmHSpC492+AY5YmOE=";
+    hash = "sha256-Il2UgZ1DX0ijKZLlMNOdywOANBl9x5WSLiQbp3gogBQ=";
     fetchSubmodules = false;
   };
 
