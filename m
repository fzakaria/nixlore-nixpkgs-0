From: "tdback" <tyler@tdback.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add tdback
Date: Sun, 19 Jul 2026 14:45:24 +0000
Message-ID: <543521.patch.88f646de5a2d@nixpkgs.nixlore.dev>
In-Reply-To: <543521@nixpkgs.nixlore.dev>
References: <543521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543521/commits/88f646de5a2dcbaad719116ee7804af7de402c39
X-GitHub-Login: tdback
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index d1aca3abb14c..5c6cb3d6e787 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -27695,6 +27695,12 @@
     githubId = 2389333;
     name = "Andy Tockman";
   };
+  tdback = {
+    name = "Tyler Dunneback";
+    github = "tdback";
+    githubId = 98326106;
+    email = "tyler@tdback.net";
+  };
   teatwig = {
     email = "nix@teatwig.net";
     name = "tea";
