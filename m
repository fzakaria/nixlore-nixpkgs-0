From: "Dvd-Znf" <email@dvdznf.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blahaj: update meta homepage url
Date: Sun, 16 Nov 2025 17:54:20 +0000
Message-ID: <462310.patch.510aabbe5b41@nixpkgs.nixlore.dev>
In-Reply-To: <462310@nixpkgs.nixlore.dev>
References: <462310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462310/commits/510aabbe5b41fd64ff86394af15c07c2c758855b
X-GitHub-Login: Dvd-Znf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blahaj/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bl/blahaj/package.nix b/pkgs/by-name/bl/blahaj/package.nix
index b834d213e8fe..c4237eb424bc 100644
--- a/pkgs/by-name/bl/blahaj/package.nix
+++ b/pkgs/by-name/bl/blahaj/package.nix
@@ -26,7 +26,7 @@ crystal.buildCrystalPackage rec {
 
   meta = with lib; {
     description = "Gay sharks at your local terminal - lolcat-like CLI tool";
-    homepage = "https://blahaj.queer.software";
+    homepage = "https://blahaj.geopjr.dev";
     license = licenses.bsd2;
     maintainers = with maintainers; [
       aleksana
