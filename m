From: "Ben" <38633150+Ben9986@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proggyfonts: update homepage URL
Date: Wed, 03 Sep 2025 16:09:18 +0000
Message-ID: <439896.patch.2a271fcec513@nixpkgs.nixlore.dev>
In-Reply-To: <439896@nixpkgs.nixlore.dev>
References: <439896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439896/commits/2a271fcec513ac9efd791bc64bbbec2186dfeb28
X-GitHub-Login: Ben9986
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proggyfonts/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/proggyfonts/package.nix b/pkgs/by-name/pr/proggyfonts/package.nix
index 046798a444aa..4f78c8f9cef7 100644
--- a/pkgs/by-name/pr/proggyfonts/package.nix
+++ b/pkgs/by-name/pr/proggyfonts/package.nix
@@ -40,7 +40,7 @@ stdenv.mkDerivation rec {
   '';
 
   meta = with lib; {
-    homepage = "https://www.upperbounds.net";
+    homepage = "https://github.com/bluescan/proggyfonts";
     description = "Set of fixed-width screen fonts that are designed for code listings";
     license = licenses.mit;
     platforms = platforms.all;
