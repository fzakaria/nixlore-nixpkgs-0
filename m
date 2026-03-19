From: "Matthew Wilding" <mbwilding@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] typescript-go: Updated hash
Date: Thu, 19 Mar 2026 07:17:48 +0000
Message-ID: <501241.patch.99c9f129c9ce@nixpkgs.nixlore.dev>
In-Reply-To: <501241@nixpkgs.nixlore.dev>
References: <501241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501241/commits/99c9f129c9ced8d8862ff708e7ea1f41018311e4
X-GitHub-Login: mbwilding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/typescript-go/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ty/typescript-go/package.nix b/pkgs/by-name/ty/typescript-go/package.nix
index 1ff3fe8790d4..ad2bbf27faa9 100644
--- a/pkgs/by-name/ty/typescript-go/package.nix
+++ b/pkgs/by-name/ty/typescript-go/package.nix
@@ -16,7 +16,7 @@ buildGoModule {
     owner = "microsoft";
     repo = "typescript-go";
     rev = "737e16fee4eedc201b8c70109bef965b4c73c23c";
-    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
+    hash = "sha256-YSg/stB9my8KAEOkS2hvlVJ56EFmHSpC492+AY5YmOE=";
     fetchSubmodules = false;
   };
 
