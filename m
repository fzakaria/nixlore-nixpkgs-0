From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pnpm_10: 10.34.7 -> 10.34.9
Date: Sun, 01 Nov 2026 12:22:08 +0000
Message-ID: <581730.patch.bdcbe5c3b9fe@nixpkgs.nixlore.dev>
In-Reply-To: <581730@nixpkgs.nixlore.dev>
References: <581730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581730/commits/bdcbe5c3b9fe2c82e274bdf66cb436a5eec7fd3b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/pnpm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/pnpm/default.nix b/pkgs/development/tools/pnpm/default.nix
index 5333cbe69310..3cfcfa10e7f9 100644
--- a/pkgs/development/tools/pnpm/default.nix
+++ b/pkgs/development/tools/pnpm/default.nix
@@ -45,8 +45,8 @@ let
       ];
     };
     "10" = {
-      version = "10.34.7";
-      hash = "sha256-xyn2U44AXSNIiZEEZv0cTESv+wso6obZP8+IqhrvppQ=";
+      version = "10.34.9";
+      hash = "sha256-foqUYQjnuqsRnlHSfCTWF4tGVFQiZD28keNOLx7jLg8=";
     };
     "11" = {
       version = "11.27.0";
