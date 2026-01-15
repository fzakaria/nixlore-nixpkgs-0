From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kicad-testing-small: 9.0-2026-02-08 -> 9.0-2026-02-10
Date: Thu, 15 Jan 2026 03:36:33 +0000
Message-ID: <480244.patch.023c3b57cf6d@nixpkgs.nixlore.dev>
In-Reply-To: <480244@nixpkgs.nixlore.dev>
References: <480244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480244/commits/023c3b57cf6d478fe23b68f036e08ce66d65bb39
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kicad/versions.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ki/kicad/versions.nix b/pkgs/by-name/ki/kicad/versions.nix
index 7e46e4e184ea..570cad05fe9b 100644
--- a/pkgs/by-name/ki/kicad/versions.nix
+++ b/pkgs/by-name/ki/kicad/versions.nix
@@ -25,14 +25,14 @@
   };
   "kicad-testing" = {
     kicadVersion = {
-      version = "9.0-2026-02-08";
+      version = "9.0-2026-02-10";
       src = {
-        rev = "05004b802679b8cca354ff36618be3aece49fbd6";
-        sha256 = "1w6pm243plbql1ylyjb2x8hvkcbbs7ijdh4r8ivlc2dhhr9pihb9";
+        rev = "d5305adde19adcdfba32c3a8a3f6099dcf5b3a31";
+        sha256 = "06kvx0qg0fn5fhkr5yqvqd2g44r8fxfdwcv4a9x8xywjdrk54jqc";
       };
     };
     libVersion = {
-      version = "9.0-2026-02-08";
+      version = "9.0-2026-02-10";
       libSources = {
         symbols.rev = "65d897cc92950ff2af888eb67e527ba7a2b99fe8";
         symbols.sha256 = "08qb4rqxsyhrcvj1k200m2c06jjy7jwjmf9n1qkcm0biqqc5dba4";
