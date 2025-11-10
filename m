From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] fish: Add lonerOrz to the maintainer list
Date: Mon, 10 Nov 2025 12:19:02 +0000
Message-ID: <460330.patch.454d683fcaa7@nixpkgs.nixlore.dev>
In-Reply-To: <460330@nixpkgs.nixlore.dev>
References: <460330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460330/commits/454d683fcaa7da575d43f1a4cf843adbe9830d0f
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fish/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fi/fish/package.nix b/pkgs/by-name/fi/fish/package.nix
index 62d97dd94026..30973f400d7d 100644
--- a/pkgs/by-name/fi/fish/package.nix
+++ b/pkgs/by-name/fi/fish/package.nix
@@ -383,6 +383,7 @@ stdenv.mkDerivation (finalAttrs: {
       winter
       sigmasquadron
       rvdp
+      lonerOrz
     ];
     mainProgram = "fish";
   };
