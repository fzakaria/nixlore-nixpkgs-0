From: "Makuru" <Makuru@Makuru.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kicad: 10.0.2 -> 10.0.3
Date: Mon, 18 May 2026 21:09:40 +0000
Message-ID: <521721.patch.237872d4e4b3@nixpkgs.nixlore.dev>
In-Reply-To: <521721@nixpkgs.nixlore.dev>
References: <521721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521721/commits/237872d4e4b351b7eb4521dbed0039075683a94c
X-GitHub-Login: makuru-org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kicad/versions.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ki/kicad/versions.nix b/pkgs/by-name/ki/kicad/versions.nix
index d937edc0a41e..3d915d93dd07 100644
--- a/pkgs/by-name/ki/kicad/versions.nix
+++ b/pkgs/by-name/ki/kicad/versions.nix
@@ -3,14 +3,14 @@
 {
   "kicad" = {
     kicadVersion = {
-      version = "10.0.2";
+      version = "10.0.3";
       src = {
         rev = "94c02dfc4a778a094cd8ad7b1d2348a96f024123";
         sha256 = "0bk86javsfm1mwlksnv8p7pws5ii3zag6aah13gn5zlc31z295yh";
       };
     };
     libVersion = {
-      version = "10.0.2";
+      version = "10.0.3";
       libSources = {
         symbols.rev = "f31042c9759771f10754f02e54344dee750692b1";
         symbols.sha256 = "05h8dbygch2kp4s5ikspxngwv999j7jwsiwm4pzwwcrir7dqzdfl";
