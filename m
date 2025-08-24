From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tuatara: 1631040452-unstable-2025-04-29 -> 1631040452
Date: Sun, 24 Aug 2025 12:56:40 +0000
Message-ID: <436465.patch.03e916ad600c@nixpkgs.nixlore.dev>
In-Reply-To: <436465@nixpkgs.nixlore.dev>
References: <436465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436465/commits/03e916ad600cd1765f7b6fb5700e2b17b6990750
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/tuatara/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tu/tuatara/package.nix b/pkgs/by-name/tu/tuatara/package.nix
index 56fd5d90cf67..5dd082ee5d23 100644
--- a/pkgs/by-name/tu/tuatara/package.nix
+++ b/pkgs/by-name/tu/tuatara/package.nix
@@ -8,7 +8,7 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "tuatara";
-  version = "1631040452-unstable-2025-04-29";
+  version = "1631040452";
 
   src = fetchFromGitHub {
     owner = "q60";
