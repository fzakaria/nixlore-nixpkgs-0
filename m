From: "Fred Drake" <fred.drake@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add fred-drake
Date: Sat, 06 Jun 2026 22:27:13 +0000
Message-ID: <528966.patch.9af7ebc4a03e@nixpkgs.nixlore.dev>
In-Reply-To: <528966@nixpkgs.nixlore.dev>
References: <528966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528966/commits/9af7ebc4a03e28cd305b03956cb8c10a910647c3
X-GitHub-Login: fred-drake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 06725dcec750..e0f8231d5539 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9400,6 +9400,13 @@
     github = "frectonz";
     githubId = 53809656;
   };
+  fred-drake = {
+    name = "Fred Drake";
+    email = "fred.drake@gmail.com";
+    github = "fred-drake";
+    githubId = 1041653;
+    keys = [ { fingerprint = "09F4 6F1B 2CE0 2DDC 3DB9  F2B0 88D2 0443 CB00 F7D4"; } ];
+  };
   fred441a = {
     email = "frederik@altofte.dk";
     github = "fred441a";
