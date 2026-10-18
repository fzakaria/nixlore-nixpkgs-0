From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] numix-gtk-theme: 0-unstable-2021-06-08 -> 2.6.7-unstable-2021-06-08
Date: Sun, 18 Oct 2026 19:42:17 +0000
Message-ID: <575728.patch.361682507cae@nixpkgs.nixlore.dev>
In-Reply-To: <575728@nixpkgs.nixlore.dev>
References: <575728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575728/commits/361682507cae7a71b585e69d9aa43a6182d0fd3e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/numix-gtk-theme/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/nu/numix-gtk-theme/package.nix b/pkgs/by-name/nu/numix-gtk-theme/package.nix
index fbe91939b275..10e3d59ddabd 100644
--- a/pkgs/by-name/nu/numix-gtk-theme/package.nix
+++ b/pkgs/by-name/nu/numix-gtk-theme/package.nix
@@ -11,7 +11,7 @@
 
 stdenvNoCC.mkDerivation {
   pname = "numix-gtk-theme";
-  version = "0-unstable-2021-06-08";
+  version = "2.6.7-unstable-2021-06-08";
 
   src = fetchFromGitHub {
     owner = "numixproject";
