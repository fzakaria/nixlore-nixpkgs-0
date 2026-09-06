From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] devin-desktop: fix name
Date: Sun, 06 Sep 2026 12:17:08 +0000
Message-ID: <560516.patch.80f0fff78df7@nixpkgs.nixlore.dev>
In-Reply-To: <560516@nixpkgs.nixlore.dev>
References: <560516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560516/commits/80f0fff78df719c1de9fe8eddc633242bb035ad5
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/devin-desktop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/de/devin-desktop/package.nix b/pkgs/by-name/de/devin-desktop/package.nix
index debdffb8c53d..4e6e289966d6 100644
--- a/pkgs/by-name/de/devin-desktop/package.nix
+++ b/pkgs/by-name/de/devin-desktop/package.nix
@@ -21,8 +21,8 @@ in
   pname = "devin-desktop";
 
   executableName = "devin-desktop";
-  longName = "devin-desktop";
-  shortName = "devin-desktop";
+  longName = "Devin Desktop";
+  shortName = "Devin Desktop";
   libraryName = "devin-desktop";
   iconName = "devin-desktop";
 
