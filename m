From: "kaynetik" <aleksandar@nesovic.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/17] croc: add kaynetik as maintainer
Date: Sat, 31 Oct 2026 14:49:29 +0000
Message-ID: <581426.patch.cf97b2db5429@nixpkgs.nixlore.dev>
In-Reply-To: <581426@nixpkgs.nixlore.dev>
References: <581426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581426/commits/cf97b2db5429ae1e5afbf24e90259b057c05e169
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: kaynetik <aleksandar@nesovic.dev>
(cherry picked from commit 8d89e598786ce722016861b919505cfab4a235e7)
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
