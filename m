From: "Sergey" <merdedok@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: add Merded
Date: Sat, 04 Jul 2026 14:02:31 +0000
Message-ID: <538384.patch.a65e01270f66@nixpkgs.nixlore.dev>
In-Reply-To: <538384@nixpkgs.nixlore.dev>
References: <538384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538384/commits/a65e01270f665847ea0154693b8432fc714cfdcc
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 14f2417297a4..6bcc2a34d102 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -17920,6 +17920,14 @@
     github = "Mephistophiles";
     githubId = 4850908;
   };
+  Merded = {
+    name = "Sergey";
+    github = "Merded";
+    githubId = 41290484;
+    email = "merdedok@gmail.com";
+    matrix = "@merededdo:matrix.org";
+    keys = [ { fingerprint = "86F3 EBA7 B264 E805 9E42  8B52 8C44 1853 4EC1 2580"; } ];
+  };
   Merikei = {
     name = "Merikei";
     github = "Merikei";
