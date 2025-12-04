From: "Dmitry Shachnev" <mitya57@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] maintainers: add mitya57
Date: Thu, 04 Dec 2025 16:43:33 +0000
Message-ID: <467868.patch.cd1b50be3b10@nixpkgs.nixlore.dev>
In-Reply-To: <467868@nixpkgs.nixlore.dev>
References: <467868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467868/commits/cd1b50be3b10e50b10f659261fcb96c157190833
X-GitHub-Login: mitya57
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index cb9598a0b4de..74333cf2c739 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -19871,6 +19871,14 @@
     githubId = 24192522;
     name = "MithicSpirit";
   };
+  mitya57 = {
+    name = "Dmitry Shachnev";
+    email = "mitya57@gmail.com";
+    github = "mitya57";
+    githubId = 1381584;
+    matrix = "@mitya57:ubuntu.com";
+    keys = [ { fingerprint = "F242 99FF 1BBC 9018 B906  A4CB 6026 936D 2F1C 8AE0"; } ];
+  };
   miyu = {
     email = "miyu@allthingslinux.org";
     github = "fndov";
