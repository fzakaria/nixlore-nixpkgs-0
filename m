From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] isrcsubmit: 2.1.0-unstable-2023-08-10 -> 0-unstable-2023-08-10
Date: Wed, 06 May 2026 04:48:40 +0000
Message-ID: <517134.patch.44401aa16d26@nixpkgs.nixlore.dev>
In-Reply-To: <517134@nixpkgs.nixlore.dev>
References: <517134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517134/commits/44401aa16d26bf75029d9f7e9f6f8202cf020796
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isrcsubmit/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/is/isrcsubmit/package.nix b/pkgs/by-name/is/isrcsubmit/package.nix
index d157d9aafc7c..e6b90fd02f19 100644
--- a/pkgs/by-name/is/isrcsubmit/package.nix
+++ b/pkgs/by-name/is/isrcsubmit/package.nix
@@ -8,7 +8,7 @@
 
 python3Packages.buildPythonApplication {
   pname = "isrcsubmit";
-  version = "2.1.0-unstable-2023-08-10";
+  version = "0-unstable-2023-08-10";
   pyproject = true;
 
   src = fetchFromGitHub {
