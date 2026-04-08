From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cinemagoer: 2025.12.31 -> 2026.11.29
Date: Wed, 08 Apr 2026 18:38:14 +0000
Message-ID: <508030.patch.25ec7c3ea4d1@nixpkgs.nixlore.dev>
In-Reply-To: <508030@nixpkgs.nixlore.dev>
References: <508030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508030/commits/25ec7c3ea4d1ef72bdee25da509c631d86692795
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cinemagoer/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/cinemagoer/default.nix b/pkgs/development/python-modules/cinemagoer/default.nix
index aac2f2f3b6fa..632a4f71ac4c 100644
--- a/pkgs/development/python-modules/cinemagoer/default.nix
+++ b/pkgs/development/python-modules/cinemagoer/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage {
   pname = "cinemagoer";
-  version = "2025.12.31";
+  version = "2026.11.29";
   pyproject = true;
 
   src = fetchFromGitHub {
