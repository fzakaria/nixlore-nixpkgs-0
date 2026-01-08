From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] aqbanking: 6.6.1 -> 6.8.2
Date: Thu, 08 Jan 2026 14:54:01 +0000
Message-ID: <478093.patch.9ed13ef76eb5@nixpkgs.nixlore.dev>
In-Reply-To: <478093@nixpkgs.nixlore.dev>
References: <478093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478093/commits/9ed13ef76eb5e203fc2ec282bd108a2abc1deae8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4b088ec06671f17d115db589ac0d6ddaa8f8e4f1)
---
 pkgs/development/libraries/aqbanking/sources.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/aqbanking/sources.nix b/pkgs/development/libraries/aqbanking/sources.nix
index 52123d11584f..3fbb44169a09 100644
--- a/pkgs/development/libraries/aqbanking/sources.nix
+++ b/pkgs/development/libraries/aqbanking/sources.nix
@@ -15,8 +15,8 @@
 
   # https://www.aquamaniac.de/rdm/projects/aqbanking/files
   aqbanking = {
-    version = "6.6.1";
-    hash = "sha256-MlD6bYk/gW0pwZrzX+X8y3TAgOIXU/2eUleaeS3UhWc=";
-    releaseId = "535";
+    version = "6.8.2";
+    hash = "sha256-ELFMktdv8TZS4AtcSWABYB8NlGXFrLGxtoLUUQIkBuw=";
+    releaseId = "634";
   };
 }
