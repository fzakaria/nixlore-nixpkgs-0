From: "Winter Hille" <bunbun@bunbun.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add bunbun
Date: Fri, 06 Mar 2026 02:10:47 +0000
Message-ID: <497052.patch.195ca5999466@nixpkgs.nixlore.dev>
In-Reply-To: <497052@nixpkgs.nixlore.dev>
References: <497052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497052/commits/195ca59994660d5c25cc90323d7c2cbe2830085e
X-GitHub-Login: brainlessbitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3fb6c89bf258..9f01a1436884 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4070,6 +4070,12 @@
     name = "Builditluc";
     keys = [ { fingerprint = "FF16E475723B8C1E57A6B2569374074AE2D6F20E"; } ];
   };
+  bunbun = {
+    email = "bunbun@bunbun.dev";
+    github = "brainlessbitch";
+    githubId = 102400503;
+    name = "Winter Hille";
+  };
   burdzwastaken = {
     email = "burdz@burdz.net";
     github = "burdzwastaken";
