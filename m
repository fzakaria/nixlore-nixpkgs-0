From: "Shahar \"Dawn\" Or" <mightyiampresence@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] eva: update github username NerdyPepper -> oppiliappan
Date: Sun, 31 Aug 2025 14:29:08 +0000
Message-ID: <438928.patch.a348c2ef773d@nixpkgs.nixlore.dev>
In-Reply-To: <438928@nixpkgs.nixlore.dev>
References: <438928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438928/commits/a348c2ef773d2401700249019adb0e8184e0794e
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ev/eva/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ev/eva/package.nix b/pkgs/by-name/ev/eva/package.nix
index 9b27694a59f7..0a83892b1cb7 100644
--- a/pkgs/by-name/ev/eva/package.nix
+++ b/pkgs/by-name/ev/eva/package.nix
@@ -17,7 +17,7 @@ rustPlatform.buildRustPackage rec {
 
   meta = with lib; {
     description = "Calculator REPL, similar to bc";
-    homepage = "https://github.com/NerdyPepper/eva";
+    homepage = "https://github.com/oppiliappan/eva";
     license = licenses.mit;
     maintainers = with maintainers; [
       ma27
