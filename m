From: "Tristin Stagg" <tristinstagg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] starsector: add twstagg as a maintainer
Date: Thu, 12 Nov 2026 19:52:43 +0000
Message-ID: <587337.patch.0b93cffc20e1@nixpkgs.nixlore.dev>
In-Reply-To: <587337@nixpkgs.nixlore.dev>
References: <587337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587337/commits/0b93cffc20e1dee0000bc5f75893f7d9e7f6ea7c
X-GitHub-Login: twstagg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use this package and want the review requests for it.

Assisted-by: pi:Qwen3.8-Flash-Yamz
---
 pkgs/by-name/st/starsector/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/st/starsector/package.nix b/pkgs/by-name/st/starsector/package.nix
index 65a573439534..7ec12e145902 100644
--- a/pkgs/by-name/st/starsector/package.nix
+++ b/pkgs/by-name/st/starsector/package.nix
@@ -108,6 +108,7 @@ stdenv.mkDerivation rec {
       bbigras
       rafaelrc
       sigmasquadron
+      twstagg
     ];
   };
 }
