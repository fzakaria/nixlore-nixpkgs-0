From: "Jordan Bravo" <jordan@bravo.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add maintainer jordan-bravo
Date: Mon, 21 Jul 2025 15:13:57 +0000
Message-ID: <427175.patch.aed06256f144@nixpkgs.nixlore.dev>
In-Reply-To: <427175@nixpkgs.nixlore.dev>
References: <427175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427175/commits/aed06256f14453037b367aa5d9e33d6532a4d909
X-GitHub-Login: jordan-bravo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index fa5b10b36fe4..26be85fdac61 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -12413,6 +12413,13 @@
     githubId = 34899572;
     name = "jopejoe1";
   };
+  jordan-bravo = {
+    name = "Jordan Bravo";
+    email = "jordan@bravo.cc";
+    github = "jordan-bravo";
+    githubId = 62706808;
+    keys = [ { fingerprint = "9C7B 45CD CF53 B483 9BB8  000E C6E3 AECE B5E1 0B1E"; } ];
+  };
   jordanisaacs = {
     name = "Jordan Isaacs";
     email = "nix@jdisaacs.com";
