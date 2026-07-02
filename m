From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jack-passthrough: 0-unstable-2021-9-25 -> 0-unstable-2021-09-25
Date: Thu, 02 Jul 2026 01:11:29 +0000
Message-ID: <537629.patch.236dd2aca172@nixpkgs.nixlore.dev>
In-Reply-To: <537629@nixpkgs.nixlore.dev>
References: <537629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537629/commits/236dd2aca172678828395452a9ae8e960b9fe8e0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jack-passthrough/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ja/jack-passthrough/package.nix b/pkgs/by-name/ja/jack-passthrough/package.nix
index 22c88835c545..7d2eb2b30b0d 100644
--- a/pkgs/by-name/ja/jack-passthrough/package.nix
+++ b/pkgs/by-name/ja/jack-passthrough/package.nix
@@ -12,7 +12,7 @@
 
 stdenv.mkDerivation {
   pname = "jack-passthrough";
-  version = "0-unstable-2021-9-25";
+  version = "0-unstable-2021-09-25";
 
   # https://github.com/guysherman/jack-passthrough
   src = fetchFromGitHub {
