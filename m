From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gerrit_3_13: 3.13.8 -> 3.13.10
Date: Thu, 24 Sep 2026 12:32:04 +0000
Message-ID: <566495.patch.622b4f87dbe7@nixpkgs.nixlore.dev>
In-Reply-To: <566495@nixpkgs.nixlore.dev>
References: <566495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566495/commits/622b4f87dbe7d21498b86cacba4ffb7988207ec3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gerrit/3_13.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/gerrit/3_13.nix b/pkgs/by-name/ge/gerrit/3_13.nix
index 05fc0e9f8b0d..5a45682916ca 100644
--- a/pkgs/by-name/ge/gerrit/3_13.nix
+++ b/pkgs/by-name/ge/gerrit/3_13.nix
@@ -1,6 +1,6 @@
 { callPackage }:
 
 callPackage ./generic.nix {
-  version = "3.13.8";
-  hash = "sha256-7/S+SuXItnBabW0e5h/n9tezhW5sV/Ix8CmEOdx9EYA=";
+  version = "3.13.10";
+  hash = "sha256-Pn06NU4HxaqQ0lp6OGOz32FVFfFor9r1z/A1ewZqkpc=";
 }
