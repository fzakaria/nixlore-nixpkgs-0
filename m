From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ttf-envy-code-r: update homepage
Date: Wed, 08 Jul 2026 21:28:27 +0000
Message-ID: <539721.patch.e058e6fc62f1@nixpkgs.nixlore.dev>
In-Reply-To: <539721@nixpkgs.nixlore.dev>
References: <539721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539721/commits/e058e6fc62f17cf671da60d33697cd3d50bcfeac
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tt/ttf-envy-code-r/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tt/ttf-envy-code-r/package.nix b/pkgs/by-name/tt/ttf-envy-code-r/package.nix
index 1088beb08f08..8ee93f27a3a0 100644
--- a/pkgs/by-name/tt/ttf-envy-code-r/package.nix
+++ b/pkgs/by-name/tt/ttf-envy-code-r/package.nix
@@ -26,7 +26,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   '';
 
   meta = {
-    homepage = "https://damieng.com/blog/tag/envy-code-r";
+    homepage = "https://damieng.com/typography/";
     description = "Free scalable coding font by DamienG";
     license = lib.licenses.unfree;
     maintainers = with lib.maintainers; [ pancaek ];
