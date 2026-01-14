From: "Brooklyn Zelenka" <hello@brooklynzelenka.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: add expede
Date: Wed, 14 Jan 2026 23:28:24 +0000
Message-ID: <480198.patch.93d31ee1ce0b@nixpkgs.nixlore.dev>
In-Reply-To: <480198@nixpkgs.nixlore.dev>
References: <480198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480198/commits/93d31ee1ce0b421325336b333afe2862e1760132
X-GitHub-Login: expede
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c45267afc888..4c58adf78e1f 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -8298,6 +8298,17 @@
     githubId = 873530;
     name = "Alexey Levan";
   };
+  expede = {
+    name = "Brooklyn Zelenka";
+    github = "expede";
+    githubId = 1052016;
+    email = "hello@brooklynzelenka.com";
+    keys = [
+      {
+        fingerprint = "/4gXhDZ5t/1xfr07WJ4jJ+5k1zlESOlDO/+oCoJ1LgA";
+      }
+    ];
+  };
   exploitoverload = {
     email = "nix@exploitoverload.com";
     github = "exploitoverload";
