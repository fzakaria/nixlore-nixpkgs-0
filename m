From: "tenebris" <nomadapiercing@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] opencode: add ten-garcia as maintainer
Date: Thu, 26 Nov 2026 08:40:53 +0000
Message-ID: <593494.patch.d4cc749410f1@nixpkgs.nixlore.dev>
In-Reply-To: <593494@nixpkgs.nixlore.dev>
References: <593494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593494/commits/d4cc749410f1a138c08381291c817b04a089cae8
X-GitHub-Login: ten-garcia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opencode/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
index a400da3d8fa4..c4d68d26a2c7 100644
--- a/pkgs/by-name/op/opencode/package.nix
+++ b/pkgs/by-name/op/opencode/package.nix
@@ -230,6 +230,7 @@ stdenv.mkDerivation (finalAttrs: {
       delafthi
       DuskyElf
       graham33
+      ten-garcia
       xiaoxiangmoe
     ];
     sourceProvenance = with lib.sourceTypes; [ fromSource ];
