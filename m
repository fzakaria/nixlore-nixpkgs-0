From: "wiyba" <account@wiyba.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add wiyba
Date: Sat, 31 Jan 2026 23:06:38 +0000
Message-ID: <485766.patch.d1858c5b2d60@nixpkgs.nixlore.dev>
In-Reply-To: <485766@nixpkgs.nixlore.dev>
References: <485766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485766/commits/d1858c5b2d607d7ce15352b26b0ab98fa49924ec
X-GitHub-Login: wiyba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index fd46bd25461c..5a5b106c824f 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -30257,6 +30257,12 @@
     githubId = 36118348;
     keys = [ { fingerprint = "69C9 876B 5797 1B2E 11C5  7C39 80A1 F76F C9F9 54AE"; } ];
   };
+  wiyba = {
+    name = "Dmitry Shmakov";
+    email = "contact@wiyba.org";
+    github = "wiyba";
+    githubId = 81859776;
+  };
   wizardlink = {
     name = "wizardlink";
     email = "contact@thewizard.link";
