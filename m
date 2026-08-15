From: "luytan" <luytan@khora.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] asusctl: add luytan as maintainer
Date: Sat, 15 Aug 2026 19:42:47 +0000
Message-ID: <553081.patch.908a31e97617@nixpkgs.nixlore.dev>
In-Reply-To: <553081@nixpkgs.nixlore.dev>
References: <553081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553081/commits/908a31e976177e0c0c539f0501a02de0ea12e30f
X-GitHub-Login: luytan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asusctl/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/as/asusctl/package.nix b/pkgs/by-name/as/asusctl/package.nix
index 8237e2a24c48..6f881371c4b7 100644
--- a/pkgs/by-name/as/asusctl/package.nix
+++ b/pkgs/by-name/as/asusctl/package.nix
@@ -109,6 +109,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       k900
       aacebedo
       yuannan
+      luytan
     ];
   };
 })
