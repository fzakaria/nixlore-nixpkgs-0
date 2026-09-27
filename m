From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pnpm_11: 11.27.0 -> 11.29.0
Date: Sun, 27 Sep 2026 20:24:14 +0000
Message-ID: <567627.patch.feb119db616b@nixpkgs.nixlore.dev>
In-Reply-To: <567627@nixpkgs.nixlore.dev>
References: <567627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567627/commits/feb119db616be67bb75300e3960766ee15453386
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/pnpm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/pnpm/default.nix b/pkgs/development/tools/pnpm/default.nix
index 5333cbe69310..b2d6839078f3 100644
--- a/pkgs/development/tools/pnpm/default.nix
+++ b/pkgs/development/tools/pnpm/default.nix
@@ -49,8 +49,8 @@ let
       hash = "sha256-xyn2U44AXSNIiZEEZv0cTESv+wso6obZP8+IqhrvppQ=";
     };
     "11" = {
-      version = "11.27.0";
-      hash = "sha256-QKMlFaJVB/jyJt+74lOA4vBTlEwuzGTAwcuYtBy7ke8=";
+      version = "11.29.0";
+      hash = "sha256-KRC2QNZQT2gqEbSzvKlmj/gS1B3XojzRWWlExEIU23E=";
     };
     "12" = {
       version = "12.9.0";
