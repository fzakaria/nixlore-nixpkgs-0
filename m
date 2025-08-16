From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sointu: 0.4.1-unstable-2025-08-13 -> 0.4.1
Date: Sat, 16 Aug 2025 13:34:21 +0000
Message-ID: <434235.patch.9be91c50c827@nixpkgs.nixlore.dev>
In-Reply-To: <434235@nixpkgs.nixlore.dev>
References: <434235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434235/commits/9be91c50c827fac8114a3c270e8b50daa3952b36
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sointu/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/so/sointu/package.nix b/pkgs/by-name/so/sointu/package.nix
index cf4a2cdf190f..0cf9f7fbe0e3 100644
--- a/pkgs/by-name/so/sointu/package.nix
+++ b/pkgs/by-name/so/sointu/package.nix
@@ -14,7 +14,7 @@
 
 buildGo123Module {
   pname = "sointu";
-  version = "0.4.1-unstable-2025-08-13";
+  version = "0.4.1";
 
   src = fetchFromGitHub {
     owner = "vsariola";
