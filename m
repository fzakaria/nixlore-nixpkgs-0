From: "Giacomo Di Clerico" <giacomodiclerico@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] k9s: add MishowHD as maintainer
Date: Sun, 06 Dec 2026 18:32:27 +0000
Message-ID: <598410.patch.24d65bdcf913@nixpkgs.nixlore.dev>
In-Reply-To: <598410@nixpkgs.nixlore.dev>
References: <598410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598410/commits/24d65bdcf913d1721581c7e0e8aa7c38c33c16fd
X-GitHub-Login: MishowHD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/k9/k9s/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/k9/k9s/package.nix b/pkgs/by-name/k9/k9s/package.nix
index 54c9432587fb..416bbbe6b3df 100644
--- a/pkgs/by-name/k9/k9s/package.nix
+++ b/pkgs/by-name/k9/k9s/package.nix
@@ -89,6 +89,7 @@ buildGoModule (finalAttrs: {
       qjoly
       devusb
       ryan4yin
+      MishowHD
     ];
   };
 })
