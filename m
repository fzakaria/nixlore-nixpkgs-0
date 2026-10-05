From: "brudel" <brudel13742@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add brudel
Date: Mon, 05 Oct 2026 21:11:17 +0000
Message-ID: <570629.patch.eff5a5bb48e8@nixpkgs.nixlore.dev>
In-Reply-To: <570629@nixpkgs.nixlore.dev>
References: <570629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570629/commits/eff5a5bb48e89a168287b802acc6385f001cd202
X-GitHub-Login: brudel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 22f315496076..a3e367e9a050 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4421,6 +4421,14 @@
     matrix = "@brsvh:mozilla.org";
     name = "Burgess Chang";
   };
+  brudel = {
+    email = "me@brudel.dev";
+    github = "brudel";
+    githubId = 31035681;
+    keys = [ { fingerprint = "976E 7FCB 32ED FC6B FAF3  0B1C F82A 36B3 964A 485B"; } ];
+    matrix = "@brudel:beeper.com";
+    name = "Bruno Del Monde";
+  };
   brw = {
     email = "hi@bas.sh";
     github = "brw";
