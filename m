From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sif: 0-unstable-2026-01-11 -> automated-release-b36dfd7
Date: Tue, 10 Feb 2026 03:41:18 +0000
Message-ID: <488936.patch.0a1e52dcb043@nixpkgs.nixlore.dev>
In-Reply-To: <488936@nixpkgs.nixlore.dev>
References: <488936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488936/commits/0a1e52dcb0437b26b25383c5663fed50007309bc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sif/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/si/sif/package.nix b/pkgs/by-name/si/sif/package.nix
index 6d231958f6d2..da4d6ec33171 100644
--- a/pkgs/by-name/si/sif/package.nix
+++ b/pkgs/by-name/si/sif/package.nix
@@ -7,7 +7,7 @@
 
 buildGoModule {
   pname = "sif";
-  version = "0-unstable-2026-01-11";
+  version = "automated-release-b36dfd7";
 
   src = fetchFromGitHub {
     owner = "vmfunc";
