From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amrwb: update homepage
Date: Thu, 12 Nov 2026 11:40:56 +0000
Message-ID: <587150.patch.fdb46d5a568c@nixpkgs.nixlore.dev>
In-Reply-To: <587150@nixpkgs.nixlore.dev>
References: <587150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587150/commits/fdb46d5a568cb85e7d6df72608dff5b2f7bd1fff
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amrwb/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/am/amrwb/package.nix b/pkgs/by-name/am/amrwb/package.nix
index e2f28927c88f..6d7354f5a57d 100644
--- a/pkgs/by-name/am/amrwb/package.nix
+++ b/pkgs/by-name/am/amrwb/package.nix
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   meta = {
-    homepage = "http://www.penguin.cz/~utx/amr";
+    homepage = "https://www.3gpp.org/";
     description = "AMR Wide-Band Codec";
     # The wrapper code is free, but not the libraries from 3gpp.
     # It's a source code reference implementation with patents and licenses on
