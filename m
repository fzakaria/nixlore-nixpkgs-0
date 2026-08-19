From: "Karolis Stasaitis" <contact@carlossless.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] yosys: add carlossless as maintainer
Date: Wed, 19 Aug 2026 10:14:35 +0000
Message-ID: <554240.patch.c6e81cc1cb96@nixpkgs.nixlore.dev>
In-Reply-To: <554240@nixpkgs.nixlore.dev>
References: <554240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554240/commits/c6e81cc1cb9614959387b92a5e8acaaa5f130c79
X-GitHub-Login: MaxwellDupre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yo/yosys/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/yo/yosys/package.nix b/pkgs/by-name/yo/yosys/package.nix
index 13da8c1ffdbf..022bf7b7b574 100644
--- a/pkgs/by-name/yo/yosys/package.nix
+++ b/pkgs/by-name/yo/yosys/package.nix
@@ -161,6 +161,7 @@ stdenv.mkDerivation (finalAttrs: {
       thoughtpolice
       Luflosi
       gonsolo
+      carlossless
     ];
   };
 })
