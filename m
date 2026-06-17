From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pnpm_10: 10.34.0 -> 10.34.3
Date: Wed, 17 Jun 2026 07:58:28 +0000
Message-ID: <532571.patch.f0536a572c2a@nixpkgs.nixlore.dev>
In-Reply-To: <532571@nixpkgs.nixlore.dev>
References: <532571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532571/commits/f0536a572c2aa64554ec718042096967f42bc957
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/pnpm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/pnpm/default.nix b/pkgs/development/tools/pnpm/default.nix
index bf61aef988c7..3c1ff816d71e 100644
--- a/pkgs/development/tools/pnpm/default.nix
+++ b/pkgs/development/tools/pnpm/default.nix
@@ -22,8 +22,8 @@ let
       hash = "sha256-hAL2daH0zJ1PJ7v6s1wtSi4dfrATHfA9rQlhnoZnTQw=";
     };
     "10" = {
-      version = "10.34.0";
-      hash = "sha256-WOFDJYhx31FYm2UcBiBdq+xIdmpdu6PCWZm2m1C+WY4=";
+      version = "10.34.3";
+      hash = "sha256-HEBUQCCi5jMGjtQ6mOtcD+19ZKHG1vI4LkPfkUGdrWI=";
     };
     "11" = {
       version = "11.6.0";
