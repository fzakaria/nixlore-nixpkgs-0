From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pnpm: 10.13.1 -> 10.14.0-0
Date: Thu, 24 Jul 2025 16:45:13 +0000
Message-ID: <428108.patch.93f582c90737@nixpkgs.nixlore.dev>
In-Reply-To: <428108@nixpkgs.nixlore.dev>
References: <428108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428108/commits/93f582c90737d79606c5510bb42f4d0d98c00de6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/pnpm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/pnpm/default.nix b/pkgs/development/tools/pnpm/default.nix
index 8f10f6065a66..3204cb30e230 100644
--- a/pkgs/development/tools/pnpm/default.nix
+++ b/pkgs/development/tools/pnpm/default.nix
@@ -16,8 +16,8 @@ let
       hash = "sha256-z4anrXZEBjldQoam0J1zBxFyCsxtk+nc6ax6xNxKKKc=";
     };
     "10" = {
-      version = "10.13.1";
-      hash = "sha256-D57UjYCJlq4AeDX7XEZBz5owDe8u3cnpV9m75HaMXyg=";
+      version = "10.14.0-0";
+      hash = "sha256-BYRcGfepDD0GQO6h5R4B4qj5WWwAnAS/33gXtMPzbcU=";
     };
   };
 
