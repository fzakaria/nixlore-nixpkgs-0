From: "ItzEmoji" <no-reply@itzemoji.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] maintainers: add itzemoji
Date: Sun, 19 Jul 2026 18:01:33 +0000
Message-ID: <543567.patch.00ab1e9969a9@nixpkgs.nixlore.dev>
In-Reply-To: <543567@nixpkgs.nixlore.dev>
References: <543567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543567/commits/00ab1e9969a9d4980ec2cc330607dcfc25bcf80d
X-GitHub-Login: ItzEmoji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index be893bb67a64..ec08509f4134 100644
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
+    keys = [ { fingerprint = "0BBF 82C7 DD69 E57B 5BF6  88DB 2B69 366C C04B 4ED3"; } ];
+  };
   ius = {
     email = "j.de.gram@gmail.com";
     name = "Joerie de Gram";
