From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intiface-central: 2.6.8-unstable-2025-09-14 -> 2.6.8
Date: Fri, 12 Dec 2025 19:15:43 +0000
Message-ID: <470221.patch.7a29ead92aaf@nixpkgs.nixlore.dev>
In-Reply-To: <470221@nixpkgs.nixlore.dev>
References: <470221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470221/commits/7a29ead92aaf049d2d4fa4c72af5e2780990b39b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/intiface-central/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/in/intiface-central/package.nix b/pkgs/by-name/in/intiface-central/package.nix
index 1b557af51573..7d8f8a02c6ef 100644
--- a/pkgs/by-name/in/intiface-central/package.nix
+++ b/pkgs/by-name/in/intiface-central/package.nix
@@ -23,7 +23,7 @@ let
 
   pname = "intiface-central";
 
-  version = "2.6.8-unstable-2025-09-14";
+  version = "2.6.8";
 
   src = fetchFromGitHub {
     owner = "intiface";
