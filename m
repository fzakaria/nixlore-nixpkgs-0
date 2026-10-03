From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] pnpm_11: 11.27.0 -> 11.29.0
Date: Sat, 03 Oct 2026 21:21:41 +0000
Message-ID: <569968.patch.796ea7932dcd@nixpkgs.nixlore.dev>
In-Reply-To: <569968@nixpkgs.nixlore.dev>
References: <569968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569968/commits/796ea7932dcd3c751a205ad77188c8186010154d
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pnpm/pnpm/releases/tag/v11.27.1
https://github.com/pnpm/pnpm/releases/tag/v11.28.0
https://github.com/pnpm/pnpm/releases/tag/v11.28.1
https://github.com/pnpm/pnpm/releases/tag/v11.28.2
https://github.com/pnpm/pnpm/releases/tag/v11.28.3
https://github.com/pnpm/pnpm/releases/tag/v11.28.4
https://github.com/pnpm/pnpm/releases/tag/v11.28.5
https://github.com/pnpm/pnpm/releases/tag/v11.28.6
https://github.com/pnpm/pnpm/releases/tag/v11.28.7
https://github.com/pnpm/pnpm/releases/tag/v11.28.8
https://github.com/pnpm/pnpm/releases/tag/v11.28.9
https://github.com/pnpm/pnpm/releases/tag/v11.28.10
https://github.com/pnpm/pnpm/releases/tag/v11.28.11
https://github.com/pnpm/pnpm/releases/tag/v11.28.12
https://github.com/pnpm/pnpm/releases/tag/v11.28.13

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/development/tools/pnpm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/pnpm/default.nix b/pkgs/development/tools/pnpm/default.nix
index 3cfcfa10e7f9..81a68c128aa4 100644
--- a/pkgs/development/tools/pnpm/default.nix
+++ b/pkgs/development/tools/pnpm/default.nix
@@ -49,8 +49,8 @@ let
       hash = "sha256-foqUYQjnuqsRnlHSfCTWF4tGVFQiZD28keNOLx7jLg8=";
     };
     "11" = {
-      version = "11.27.0";
-      hash = "sha256-QKMlFaJVB/jyJt+74lOA4vBTlEwuzGTAwcuYtBy7ke8=";
+      version = "11.29.0";
+      hash = "sha256-KRC2QNZQT2gqEbSzvKlmj/gS1B3XojzRWWlExEIU23E=";
     };
     "12" = {
       version = "12.9.0";
