From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pnpm: 11.17.0 -> 11.18.0
Date: Wed, 29 Jul 2026 23:47:33 +0000
Message-ID: <547247.patch.db0cbeeb0904@nixpkgs.nixlore.dev>
In-Reply-To: <547247@nixpkgs.nixlore.dev>
References: <547247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547247/commits/db0cbeeb0904610c214a109cd1acc1e3a6219c84
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pnpm/pnpm/releases/tag/v11.18.0

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
(cherry picked from commit ea36ce2caf709000ed26b18342c92cf055fde1a8)
---
 pkgs/development/tools/pnpm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/pnpm/default.nix b/pkgs/development/tools/pnpm/default.nix
index c3b1e5d2d58a..e544c720f016 100644
--- a/pkgs/development/tools/pnpm/default.nix
+++ b/pkgs/development/tools/pnpm/default.nix
@@ -53,8 +53,8 @@ let
       hash = "sha256-WOFDJYhx31FYm2UcBiBdq+xIdmpdu6PCWZm2m1C+WY4=";
     };
     "11" = {
-      version = "11.17.0";
-      hash = "sha256-ZE61B5ZU6H2uWaB+YtfwmBYrnOWPBgdzKLXd78ochUE=";
+      version = "11.18.0";
+      hash = "sha256-KcNcqNKih5iP3uPg824H2bk3g/VntXm3/Vt5ikVj3YE=";
     };
   };
 
