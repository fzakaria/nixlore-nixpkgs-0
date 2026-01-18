From: "Bart Nagel" <bart@tremby.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add tremby
Date: Sun, 18 Jan 2026 07:59:15 +0000
Message-ID: <481255.patch.ab8a906c0f1b@nixpkgs.nixlore.dev>
In-Reply-To: <481255@nixpkgs.nixlore.dev>
References: <481255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481255/commits/ab8a906c0f1b04d153c3bd911368e1a0b1726a43
X-GitHub-Login: tremby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index ef50ebc387ae..1c922c5dc383 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -26981,6 +26981,12 @@
     githubId = 207457;
     name = "Matthieu Chevrier";
   };
+  tremby = {
+    email = "bart@tremby.net";
+    github = "tremby";
+    githubId = 199635;
+    name = "Bart Nagel";
+  };
   trepetti = {
     email = "trepetti@cs.columbia.edu";
     github = "trepetti";
