From: "ItzEmoji" <no-reply@itzemoji.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add itzemoji
Date: Sun, 19 Jul 2026 17:22:52 +0000
Message-ID: <543558.patch.4673ecbb6cb8@nixpkgs.nixlore.dev>
In-Reply-To: <543558@nixpkgs.nixlore.dev>
References: <543558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543558/commits/4673ecbb6cb8c1b4cbbf500e37784352820cc42b
X-GitHub-Login: ItzEmoji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index d1aca3abb14c..e9a56b481ff0 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -12075,6 +12075,14 @@
     githubId = 17727163;
     keys = [ { fingerprint = "FBAA B86A 101B 4C5F D4F1  25D2 E93D DAC1 7E5D 6CA1"; } ];
   };
+  itzemoji = {
+    name = "Cyril";
+    email = "no-reply@itzemoji.com";
+    github = "itzemoji";
+    matrix = "@itzemoji:matrix.org";
+    githubId = 157407989;
+    keys = [ { fingerpint = "0BBF 82C7 DD69 E57B 5BF6  88DB 2B69 366C C04B 4ED3"; } ];
+  };
   ius = {
     email = "j.de.gram@gmail.com";
     name = "Joerie de Gram";
