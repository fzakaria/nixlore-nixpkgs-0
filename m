From: "Haris" <67912527+HarisDotParis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] maintainers: add HarisDotParis
Date: Sat, 02 Aug 2025 15:15:06 +0000
Message-ID: <430402.patch.20f9eb409360@nixpkgs.nixlore.dev>
In-Reply-To: <430402@nixpkgs.nixlore.dev>
References: <430402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430402/commits/20f9eb409360566defe10ad684097c49f34be0e0
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 633cee49773ed67f60b366e63d72ae590424129a)
---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 2b2ebc50894f..58afcf1184c1 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9630,6 +9630,13 @@
     name = "Martin Hardselius";
     keys = [ { fingerprint = "3F35 E4CA CBF4 2DE1 2E90  53E5 03A6 E6F7 8693 6619"; } ];
   };
+  HarisDotParis = {
+    name = "Haris";
+    email = "nix.dev@haris.paris";
+    matrix = "@haris:haris.paris";
+    github = "HarisDotParis";
+    githubId = 67912527;
+  };
   harryposner = {
     email = "nixpkgs@harryposner.com";
     github = "harryposner";
