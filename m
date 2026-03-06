From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dejavu_fonts: match description to actual font names
Date: Fri, 06 Mar 2026 22:37:41 +0000
Message-ID: <497383.patch.8e34c54e06ba@nixpkgs.nixlore.dev>
In-Reply-To: <497383@nixpkgs.nixlore.dev>
References: <497383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497383/commits/8e34c54e06ba585d39d2a2eaae6c733b96a4e24d
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/dejavu-fonts/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/data/fonts/dejavu-fonts/default.nix b/pkgs/data/fonts/dejavu-fonts/default.nix
index e7998696db04..12d35f592a18 100644
--- a/pkgs/data/fonts/dejavu-fonts/default.nix
+++ b/pkgs/data/fonts/dejavu-fonts/default.nix
@@ -17,7 +17,7 @@ let
       providing more styles and with greater coverage of Unicode.
 
       This package includes DejaVu Sans, DejaVu Serif, DejaVu Sans Mono, and
-      the TeX Gyre DejaVu Math font.
+      the DejaVu Math TeX Gyre font.
     '';
     homepage = "https://dejavu-fonts.github.io/";
 
