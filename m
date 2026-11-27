From: "Stefan Haan" <stefan@kikeriki.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] prosody: add haansn08 to maintainers
Date: Fri, 27 Nov 2026 05:54:30 +0000
Message-ID: <593979.patch.6a1cc38203b6@nixpkgs.nixlore.dev>
In-Reply-To: <593979@nixpkgs.nixlore.dev>
References: <593979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593979/commits/6a1cc38203b6277e8afe3648ef61119558c01ec4
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prosody/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pr/prosody/package.nix b/pkgs/by-name/pr/prosody/package.nix
index 4492fe17148a..bd2d580b7120 100644
--- a/pkgs/by-name/pr/prosody/package.nix
+++ b/pkgs/by-name/pr/prosody/package.nix
@@ -109,6 +109,7 @@ stdenv.mkDerivation (finalAttrs: {
       toastal
       mirror230469
       SuperSandro2000
+      haansn08
     ];
   };
 })
