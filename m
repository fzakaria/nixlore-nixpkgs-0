From: "J.P. Graf" <42947828+caldetas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update hash for pnpDeps in frontend.nix
Date: Tue, 27 Oct 2026 10:29:45 +0000
Message-ID: <579617.patch.1afe134e9924@nixpkgs.nixlore.dev>
In-Reply-To: <579617@nixpkgs.nixlore.dev>
References: <579617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579617/commits/1afe134e99247a13e47b132ad45390d7e9bab747
X-GitHub-Login: caldetas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/gradient/frontend.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gr/gradient/frontend.nix b/pkgs/by-name/gr/gradient/frontend.nix
index cb384ffc72da..2d1c49e1e262 100644
--- a/pkgs/by-name/gr/gradient/frontend.nix
+++ b/pkgs/by-name/gr/gradient/frontend.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
 
     fetcherVersion = 4;
-    hash = "sha256-DGMN9LXsEmPoZzw5PsIG+YTkDzlHu76f4bfm4SGeTAw=";
+    hash = "sha256-7LhcfB/O0p2KipGNe3ixEBe9bYhKRFVdzP8chKwBd3I=";
   };
 
   nativeBuildInputs = [
