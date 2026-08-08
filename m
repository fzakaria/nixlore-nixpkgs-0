From: "Karolis Stasaitis" <contact@carlossless.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] yosys: add carlossless as maintainer
Date: Sat, 08 Aug 2026 07:01:49 +0000
Message-ID: <550409.patch.6870b7143b53@nixpkgs.nixlore.dev>
In-Reply-To: <550409@nixpkgs.nixlore.dev>
References: <550409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550409/commits/6870b7143b5337b7f29f005d2e292cd745445ed4
X-GitHub-Login: karstx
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
