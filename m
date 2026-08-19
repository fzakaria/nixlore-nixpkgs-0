From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aacgain: 2.0.0-unstable-2022-07-12 -> 2.0.0-unstable-2022-07-13
Date: Wed, 19 Aug 2026 22:44:35 +0000
Message-ID: <554504.patch.c5878634f0a6@nixpkgs.nixlore.dev>
In-Reply-To: <554504@nixpkgs.nixlore.dev>
References: <554504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554504/commits/c5878634f0a6777ec1e4711f614bafe22cff09cf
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
