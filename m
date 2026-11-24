From: "Giacomo Di Clerico" <giacomodiclerico@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] opencode: add MishowHD as maintainer
Date: Tue, 24 Nov 2026 16:52:48 +0000
Message-ID: <592640.patch.c0a6053170e1@nixpkgs.nixlore.dev>
In-Reply-To: <592640@nixpkgs.nixlore.dev>
References: <592640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592640/commits/c0a6053170e1b5a16771dd8f8333449aa66d4527
X-GitHub-Login: MishowHD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opencode/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
index 9e65497b68aa..442785ede38b 100644
--- a/pkgs/by-name/op/opencode/package.nix
+++ b/pkgs/by-name/op/opencode/package.nix
@@ -230,6 +230,7 @@ stdenv.mkDerivation (finalAttrs: {
       delafthi
       DuskyElf
       graham33
+      MishowHD
       xiaoxiangmoe
     ];
     sourceProvenance = with lib.sourceTypes; [ fromSource ];
