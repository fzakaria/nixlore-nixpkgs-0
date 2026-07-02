From: "kaynetik" <aleksandar@nesovic.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] croc: add kaynetik as maintainer
Date: Thu, 02 Jul 2026 09:44:56 +0000
Message-ID: <537754.patch.8d89e598786c@nixpkgs.nixlore.dev>
In-Reply-To: <537754@nixpkgs.nixlore.dev>
References: <537754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537754/commits/8d89e598786ce722016861b919505cfab4a235e7
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: kaynetik <aleksandar@nesovic.dev>
---
 pkgs/by-name/cr/croc/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/cr/croc/package.nix b/pkgs/by-name/cr/croc/package.nix
index bf7b88f1ede5..7e7564eacc0a 100644
--- a/pkgs/by-name/cr/croc/package.nix
+++ b/pkgs/by-name/cr/croc/package.nix
@@ -72,6 +72,7 @@ buildGoModule (finalAttrs: {
       equirosa
       SuperSandro2000
       ryan4yin
+      kaynetik
     ];
     mainProgram = "croc";
   };
