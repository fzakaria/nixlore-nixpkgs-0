From: "Freya Murphy" <freya@freyacat.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add kenshineto
Date: Fri, 26 Sep 2025 01:38:54 +0000
Message-ID: <446210.patch.bc15aafd5e6f@nixpkgs.nixlore.dev>
In-Reply-To: <446210@nixpkgs.nixlore.dev>
References: <446210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446210/commits/bc15aafd5e6f9194e77f14987369d0e90fbee69f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1d72033564847153e394e8a394ffe87d6d9d845a)
---
 maintainers/maintainer-list.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b7a3eb462be1..8e1d033cb468 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -12825,6 +12825,14 @@
     matrix = "@kenran_:matrix.org";
     name = "Johannes Maier";
   };
+  kenshineto = {
+    name = "Freya Murphy";
+    email = "contact@freyacat.org";
+    matrix = "@freya:freya.cat";
+    github = "kenshineto";
+    githubId = 28487599;
+    keys = [ { fingerprint = "D9AF 0A42 09B7 C2DE 11A8  84BF ACBC 5536 60D9 993D"; } ];
+  };
   kentjames = {
     email = "jameschristopherkent@gmail.com";
     github = "KentJames";
