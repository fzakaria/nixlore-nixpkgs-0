From: "bas" <github.plated100@passmail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] maintainers: add undefined-landmark
Date: Wed, 30 Jul 2025 15:21:48 +0000
Message-ID: <429630.patch.ff6b4e99e50c@nixpkgs.nixlore.dev>
In-Reply-To: <429630@nixpkgs.nixlore.dev>
References: <429630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429630/commits/ff6b4e99e50ce9a9ea936e370027c902691dfd5f
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6caef45a8fdfcdb6ab8d735dc44e4bf3a2f31877)
---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index fbe03d7f865c..2b2ebc50894f 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -25562,6 +25562,12 @@
     githubId = 799353;
     keys = [ { fingerprint = "EE59 5E29 BB5B F2B3 5ED2  3F1C D276 FF74 6700 7335"; } ];
   };
+  undefined-landmark = {
+    name = "bas";
+    email = "github.plated100@passmail.net";
+    github = "undefined-landmark";
+    githubId = 74454337;
+  };
   undefined-moe = {
     name = "undefined";
     email = "i@undefined.moe";
