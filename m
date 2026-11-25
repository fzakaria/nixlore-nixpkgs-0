From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] raiderio-client: 6.0.4 -> 6.0.6
Date: Wed, 25 Nov 2026 17:58:51 +0000
Message-ID: <593196.patch.7499488b3bf5@nixpkgs.nixlore.dev>
In-Reply-To: <593196@nixpkgs.nixlore.dev>
References: <593196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593196/commits/7499488b3bf5d6ff7066d575cca6eb2fe5ed96ef
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/raiderio-client/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ra/raiderio-client/package.nix b/pkgs/by-name/ra/raiderio-client/package.nix
index 82d8f2271bb4..4e3449aac9bd 100644
--- a/pkgs/by-name/ra/raiderio-client/package.nix
+++ b/pkgs/by-name/ra/raiderio-client/package.nix
@@ -8,12 +8,12 @@
 
 let
   pname = "raiderio-client";
-  version = "6.0.4";
+  version = "6.0.6";
 
   sources = {
     x86_64-linux = {
       arch = "x86_64";
-      hash = "sha256-gWTkiuexMe79AwJ2aQSMzo5C89ONmhsstKEOVm2Z0o8=";
+      hash = "sha256-v5fub2YNql3kiL7nNdhXyS3OuYftgUKIcIM8Q2voJ/s=";
     };
     aarch64-linux = {
       arch = "arm64";
