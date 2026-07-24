From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pnpm: 11.15.0 -> 11.16.0
Date: Fri, 24 Jul 2026 16:46:41 +0000
Message-ID: <545294.patch.d8150d4d669c@nixpkgs.nixlore.dev>
In-Reply-To: <545294@nixpkgs.nixlore.dev>
References: <545294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545294/commits/d8150d4d669c882643d888c1b7d457801756ca6c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pnpm/pnpm/releases/tag/v11.15.1
https://github.com/pnpm/pnpm/releases/tag/v11.16.0

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
(cherry picked from commit d5f13bd4cd23ef2b1d345372e65c98ccd60233e1)
---
 pkgs/development/tools/pnpm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/pnpm/default.nix b/pkgs/development/tools/pnpm/default.nix
index 1f286dd62ab8..b4daea71aa9d 100644
--- a/pkgs/development/tools/pnpm/default.nix
+++ b/pkgs/development/tools/pnpm/default.nix
@@ -53,8 +53,8 @@ let
       hash = "sha256-WOFDJYhx31FYm2UcBiBdq+xIdmpdu6PCWZm2m1C+WY4=";
     };
     "11" = {
-      version = "11.15.0";
-      hash = "sha256-dy+OAPcZr7viJQJxfPl0V4gEYw0C51frPeu8CKD4+Do=";
+      version = "11.16.0";
+      hash = "sha256-PyqEhUX4L85pZvPsqot9h7VWP5AaFw4r1XOwIpazgvo=";
     };
   };
 
