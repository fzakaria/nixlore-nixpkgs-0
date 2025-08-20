From: "Daniel J. Rollins" <me@deej.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add deej-io
Date: Wed, 20 Aug 2025 14:33:24 +0000
Message-ID: <435281.patch.c1a32c8cba38@nixpkgs.nixlore.dev>
In-Reply-To: <435281@nixpkgs.nixlore.dev>
References: <435281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435281/commits/c1a32c8cba382f66fcf58bcffbf1c9f945e9fa41
X-GitHub-Login: deej-io
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b1cae7ea481a..47c1a01b163a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6038,6 +6038,14 @@
     name = "Dee Engan";
     keys = [ { fingerprint = "9C24 79F5 F0CE 48F4 00EE  4A5B B8ED 46EB 468B F72D"; } ];
   };
+  deej-io = {
+    email = "me@deej.io";
+    github = "deej-io";
+    githubId = 7419862;
+    name = "Daniel Rollins";
+    matrix = "@deej-io:matrix.org";
+    keys = [ { fingerprint = "A0BE BED3 A3A0 7127 1411 6234 6830 B0AE 30DD 38DB"; } ];
+  };
   deejayem = {
     email = "nixpkgs.bu5hq@simplelogin.com";
     github = "deejayem";
