From: "Benedikt Peetz" <benedikt.peetz@b-peetz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] maintainers: move `bpeetz` to `soispha`
Date: Thu, 05 Nov 2026 23:33:03 +0000
Message-ID: <583818.patch.75e395f19d83@nixpkgs.nixlore.dev>
In-Reply-To: <583818@nixpkgs.nixlore.dev>
References: <583818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583818/commits/75e395f19d83127f693eddb917a7682fc2c6d542
X-GitHub-Login: bpeetz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3cb094fad792..80eb4f3c1f7f 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4175,14 +4175,6 @@
     githubId = 115711;
     name = "bpaulin";
   };
-  bpeetz = {
-    name = "Benedikt Peetz";
-    email = "benedikt.peetz@b-peetz.de";
-    matrix = "@soispha:vhack.eu";
-    github = "bpeetz";
-    githubId = 140968250;
-    keys = [ { fingerprint = "8321 ED3A 8DB9 99A5 1F3B  F80F F268 2914 EA42 DE26"; } ];
-  };
   bpmct = {
     name = "Ben Potter";
     email = "ben@coder.com";
@@ -27765,6 +27757,13 @@
     githubId = 7116239;
     keys = [ { fingerprint = "E067 520F 5EF2 C175 3F60  50C0 BA46 725F 6A26 7442"; } ];
   };
+  soispha  = {
+    name = "Soispha Peetz";
+    email = "soispha@b-peetz.de";
+    matrix = "@soispha:vhack.eu";
+    github = "soispha";
+    githubId = 132207423;
+  };
   Soliprem = {
     email = "me@soliprem.eu";
     matrix = "@soliprem:soliprem.eu";
