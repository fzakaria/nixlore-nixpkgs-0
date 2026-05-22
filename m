From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aacgain: 2.0.0-unstable-2022-07-12 -> 2.0.0-unstable-2022-07-13
Date: Fri, 22 May 2026 17:57:57 +0000
Message-ID: <523098.patch.b84677272c87@nixpkgs.nixlore.dev>
In-Reply-To: <523098@nixpkgs.nixlore.dev>
References: <523098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523098/commits/b84677272c87ec32a35dd3f0adfe0f41e98cee25
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aa/aacgain/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/aa/aacgain/package.nix b/pkgs/by-name/aa/aacgain/package.nix
index 8ecde4be226e..9b855b9982fd 100644
--- a/pkgs/by-name/aa/aacgain/package.nix
+++ b/pkgs/by-name/aa/aacgain/package.nix
@@ -11,7 +11,7 @@
 
 stdenv.mkDerivation {
   pname = "aacgain";
-  version = "2.0.0-unstable-2022-07-12";
+  version = "2.0.0-unstable-2022-07-13";
 
   src = fetchFromGitHub {
     owner = "dgilman";
