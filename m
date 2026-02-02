From: "Joseph Fox-Rabinovitz" <joseph.fox-rabinovitz@saronic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add jfr
Date: Mon, 02 Feb 2026 01:36:25 +0000
Message-ID: <486120.patch.deae8944a4d8@nixpkgs.nixlore.dev>
In-Reply-To: <486120@nixpkgs.nixlore.dev>
References: <486120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486120/commits/deae8944a4d8082b15297d4f3d2a9670f429b128
X-GitHub-Login: joe-saronic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 17ec4577d6e7..41007014b7aa 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -12562,6 +12562,11 @@
     githubId = 277474;
     keys = [ { fingerprint = "F1F1 3395 8E8E 9CC4 D9FC  9647 1931 9CD8 416A 642B"; } ];
   };
+  jfr = {
+    name = "Joseph Fox-Rabinovitz";
+    github = " joe-saronic";
+    githubId = 156837150;
+  };
   jfroche = {
     name = "Jean-François Roche";
     email = "jfroche@pyxel.be";
