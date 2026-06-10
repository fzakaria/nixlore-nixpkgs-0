From: "Marc Zweiler" <marc.zweiler@outlook.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add zweiler1
Date: Wed, 10 Jun 2026 19:35:41 +0000
Message-ID: <530494.patch.6c4df1d05181@nixpkgs.nixlore.dev>
In-Reply-To: <530494@nixpkgs.nixlore.dev>
References: <530494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530494/commits/6c4df1d051810d939ff6751e41e1b41ae2a286bb
X-GitHub-Login: zweiler1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 974b6277c138..7a58692032d5 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -33326,6 +33326,13 @@
     githubId = 41721295;
     matrix = "@michael_wzq:matrix.org";
   };
+  zweiler1 = {
+    name = "Marc Zweiler";
+    email = "marc.zweiler@outlook.at";
+    github = "zweiler1";
+    githubId = 131394789;
+    keys = [ { fingerprint = "5D51 A11D 0F30 FD88 D291  73AC 6D7C F0EA 0ABD 3370"; } ];
+  };
   zx2c4 = {
     email = "Jason@zx2c4.com";
     github = "zx2c4";
