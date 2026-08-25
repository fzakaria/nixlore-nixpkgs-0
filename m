From: =?utf-8?q?He=CC=84sperus?= <hesprs@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add hesprs
Date: Tue, 25 Aug 2026 02:17:30 +0000
Message-ID: <556285.patch.739d030a31b5@nixpkgs.nixlore.dev>
In-Reply-To: <556285@nixpkgs.nixlore.dev>
References: <556285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556285/commits/739d030a31b545501a687ae431edf1aa0d431216
X-GitHub-Login: hesprs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds hesprs to the maintainers list.
---
 maintainers/maintainer-list.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 28211810b4aa..b71b21541685 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -11306,6 +11306,14 @@
     githubId = 69494718;
     name = "Herschenglime";
   };
+  hesprs = {
+    email = "hesprs@outlook.com";
+    github = "hesprs";
+    githubId = 190185753;
+    name = "Hēsperus";
+    matrix = "@hesprs:matrix.org";
+    keys = [ { fingerprint = "D06E 2C53 BE99 C650 21C9  0A59 008F 467B 48E4 F85E"; } ];
+  };
   hexa = {
     email = "hexa@darmstadt.ccc.de";
     matrix = "@hexa:lossy.network";
