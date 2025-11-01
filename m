From: "Trent Baldwin" <trent.baldwin@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] maintainers: add tbaldwin
Date: Sat, 01 Nov 2025 17:04:12 +0000
Message-ID: <457580.patch.f7e045509b76@nixpkgs.nixlore.dev>
In-Reply-To: <457580@nixpkgs.nixlore.dev>
References: <457580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457580/commits/f7e045509b76b3f0e85e355819cb29d4ea4cee4d
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 904f08d5e4a518968429c15d81a7c310367b9ef7)
---
 maintainers/maintainer-list.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index e751150256dc..1215ed444089 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -24187,6 +24187,14 @@
     githubId = 1552853;
     name = "Vincent Ambo";
   };
+  tbaldwin = {
+    email = "trent.baldwin@proton.me";
+    matrix = "@tbaldwin:matrix.org";
+    github = "tbaldwin-dev";
+    githubId = 220447215;
+    name = "Trent Baldwin";
+    keys = [ { fingerprint = "930C 3A61 F911 1296 7DA5  56D1 665A 9E2A FCDD 68AA"; } ];
+  };
   tbenst = {
     email = "nix@tylerbenster.com";
     github = "tbenst";
