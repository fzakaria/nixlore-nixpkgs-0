From: "Ch.-David Blot" <charles-david.blot@outscale.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add jobs62
Date: Mon, 07 Sep 2026 08:04:27 +0000
Message-ID: <560795.patch.636c5b3d0a8e@nixpkgs.nixlore.dev>
In-Reply-To: <560795@nixpkgs.nixlore.dev>
References: <560795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560795/commits/636c5b3d0a8e1f4aeeffcea9e2060f453deda8c9
X-GitHub-Login: jobs62
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 56d5213f45aa..751562ecc6fc 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -13892,6 +13892,13 @@
     githubId = 60272884;
     name = "Jonathan Jeppener-Haltenhoff";
   };
+  jobs62 = {
+    email = "charles-david.blot@outscale.com";
+    github = "jobs62";
+    githubId = 77263497;
+    name = "Ch.-David Blot";
+    keys = [ { fingerprint = "2734 2E8E E152 E071 F2A6  D894 0E69 3458 AFA2 6E99"; } ];
+  };
   jocelynthode = {
     email = "jocelyn.thode@gmail.com";
     github = "jocelynthode";
